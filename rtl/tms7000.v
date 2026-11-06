//============================================================================
// TMS7000 - microcontrolador de 8 bits de Texas Instruments (NMOS)
//
// Cubre los TMS7020/7040 (familia 70x0) y los TMS7041/7042 (familia 70x2)
// del Exelvision EXL 100 / Exeltel:
//
//   FAMILIA_X2 = 0   70x0: 128 bytes de RAM, puerto A solo entrada, puerto B
//                    solo salida, INT1/INT3 por flanco de bajada Y nivel.
//   FAMILIA_X2 = 1   70x2: 256 bytes de RAM, puerto A con direccion, IOCNT1,
//                    puerto serie con su timer 3 (INT4/INT5), INT1/INT3 solo
//                    por flanco de bajada.
//   ROM_BITS         11 = 2K (7020), 12 = 4K (7040/7041/7042)
//   LVDP_EXL = 1     variante Exelvision: el opcode D7 (SWAP Rn) es LVDP, que
//                    lee P40 y luego P36 (lectura de VRAM) y lo deja en A.
//
// La ROM interna se carga por rom_wr_* (desde data_io). La RAM interna
// (R0-R127/255, con la pila), el fichero de perifericos (P0-P11, P16-P23 en
// 0100-010B / 0110-0117) y la ROM se resuelven dentro; todo lo demas sale
// por el bus externo.
//
// Reloj: clk con habilitacion cen a la frecuencia del reloj de estado
// interno (cristal/2: 2,4576 MHz en el EXL 100). Cada cen es un ciclo de
// estado. Las instrucciones duran exactamente los ciclos de la tabla del
// "TMS7000 Family Data Manual" (NOP 5, MOV Rn,A 8, MPY 47...): la maquina
// de estados hace los accesos que necesita y espera hasta completar la
// cuenta. El tiempo de ejecucion es el del chip aunque la secuencia interna
// de bus no lo sea. A y B llevan una copia en biestables (en el chip son
// R0 y R1 de la RAM) para que las instrucciones de 5 ciclos salgan a tiempo.
//
// Bus externo: en el ciclo (cen) en que rd o wr valen 1, addr (y dout) son
// validos; la memoria tiene que devolver din en el siguiente cen. Con rdy=0
// la CPU se para (sin contar ciclos) hasta que rdy=1.
//
// Interrupciones (prioridad INT1 > INT2 > INT3 > INT4 > INT5):
//   INT1  pin int1_n    vector FFFC
//   INT2  timer 1       vector FFFA
//   INT3  pin int3_n    vector FFF8   (ademas captura el timer 1 en P3)
//   INT4  serie RX      vector FFF6   (solo 70x2)
//   INT5  timer 3       vector FFF4   (solo 70x2)
// Reset: SP=FF, ST=0, IOCNT0=0, puertos a FF y un TRAP 0 (vector FFFE): 17 ciclos.
//
// Referencias: TMS7000 Family Data Manual (TI, 1986); MAME
// src/devices/cpu/tms7000 (hap, Tim Lindner) para la tabla de ciclos y los
// detalles de flags (DAC/DSB, DECD, MPY).
//============================================================================
`default_nettype none

module tms7000 #(
    parameter FAMILIA_X2 = 0,
    parameter ROM_BITS   = 11,
    parameter LVDP_EXL   = 0,
    parameter PF_EXTERNO = 0,    // solo para pruebas: el fichero de perifericos sale al bus
    parameter ROM_INIT   = "",    // fichero .hex con la ROM interna (precarga al compilar)
    parameter ROM_BANCOS = 1      // 2: dos ROMs internas (EXL 100 / Exeltel), se elige con rom_banco
) (
    input  wire        clk,
    input  wire        cen,          // reloj de estado (cristal/2)
    input  wire        reset_n,

    // bus externo
    output wire [15:0] addr,
    input  wire [7:0]  din,
    output wire [7:0]  dout,
    output wire        rd,
    output wire        wr,
    input  wire        rdy,          // 0 = esperar

    // puertos
    input  wire [7:0]  pa_in,
    output wire [7:0]  pa_out,       // 70x2 (en el 70x0 el puerto A es solo entrada)
    output wire [7:0]  pa_ddr,
    output wire [7:0]  pb_out,
    input  wire [7:0]  pc_in,
    output wire [7:0]  pc_out,
    output wire [7:0]  pc_ddr,
    input  wire [7:0]  pd_in,
    output wire [7:0]  pd_out,
    output wire [7:0]  pd_ddr,

    input  wire        int1_n,
    input  wire        int3_n,

    // puerto serie (70x2), a nivel de byte
    output reg  [7:0]  ser_tx_data,
    output reg         ser_tx_stb,   // un clk: byte escrito en TXBUF
    input  wire        ser_tx_busy,  // el UART de fuera aun esta enviando (TX listo = 0)
    output wire [7:0]  ser_t3_data,  // configuracion del timer 3 (velocidad del serie)
    output wire [4:0]  ser_t3_pre,
    input  wire [7:0]  ser_rx_data,
    input  wire        ser_rx_stb,   // un clk: byte recibido (pone INT4)

    // carga de la ROM interna
    input  wire        rom_wr,
    input  wire [ROM_BITS:0] rom_wr_addr,   // el bit alto es el banco (con ROM_BANCOS=2)
    input  wire        rom_banco,           // banco de ROM interna en uso
    input  wire        rom_mitad,           // 1: solo la mitad alta es ROM interna (7020 dentro de un 7040)
    input  wire [7:0]  rom_wr_data,

    // para el banco de pruebas
    output reg         dbg_fin,      // un clk al terminar cada instruccion
    output wire [15:0] dbg_pc,
    output wire [7:0]  dbg_a,
    output wire [7:0]  dbg_b,
    output wire [7:0]  dbg_sp,
    output wire [7:0]  dbg_st,
    output wire [7:0]  dbg_op,
    output reg         idle
);

localparam RAM_BITS = FAMILIA_X2 ? 8 : 7;
localparam [15:0] ROM_BASE = 16'hFFFF - (16'd1 << ROM_BITS) + 16'd1;
localparam [15:0] ROM_BASE_MITAD = 16'hFFFF - (16'd1 << (ROM_BITS - 1)) + 16'd1;

//----------------------------------------------------------------------------
// Registros
//----------------------------------------------------------------------------
reg [15:0] pc;
reg [7:0]  sp;
reg [7:0]  st;          // C N Z I 0 0 0 0
reg [7:0]  acc, bcc;    // copia de R0 y R1
reg [7:0]  op;
reg [7:0]  b1, b2, b3;  // bytes de la instruccion tras el opcode
reg [7:0]  src_m, dst_m;// operandos leidos de memoria (Rn / Pn)
reg [15:0] ea;
reg [7:0]  tmp;
reg [7:0]  cyc, cyc_fin;
reg [5:0]  s;           // estado de la maquina
reg        en_int;      // se esta entrando en una interrupcion
reg [2:0]  int_num;

wire st_c = st[7], st_n = st[6], st_z = st[5], st_i = st[4];

assign dbg_pc = pc; assign dbg_a = acc; assign dbg_b = bcc;
assign dbg_sp = sp;  assign dbg_st = st; assign dbg_op = op;

//----------------------------------------------------------------------------
// Memoria: un acceso por ciclo de estado. La maquina de estados pide con
// m_rd/m_wr/m_addr/m_wdata; el dato leido esta en m_q en el siguiente cen,
// venga de la RAM, la ROM, el fichero de perifericos o el bus externo.
//----------------------------------------------------------------------------
reg [7:0]  ram [0:(1<<RAM_BITS)-1];
reg [7:0]  rom [0:(ROM_BANCOS << ROM_BITS)-1];
initial if (ROM_INIT != "") $readmemh(ROM_INIT, rom);
wire [ROM_BITS:0] rom_dir = {(ROM_BANCOS > 1) ? rom_banco : 1'b0, m_addr[ROM_BITS-1:0]};
reg [7:0]  ram_q, rom_q, pf_q;
reg        m_rd, m_wr;
reg [15:0] m_addr;
reg [7:0]  m_wdata;

wire es_ram = (m_addr[15:8] == 8'h00) && (FAMILIA_X2 ? 1'b1 : ~m_addr[7]);
wire es_pf  = (PF_EXTERNO == 0) && (m_addr[15:8] == 8'h01) &&
              ((m_addr[7:0] <= 8'h0B) || (FAMILIA_X2 != 0 && m_addr[7:4] == 4'h1 && m_addr[3:0] <= 4'h7));
wire es_rom = (m_addr >= (rom_mitad ? ROM_BASE_MITAD : ROM_BASE));
wire [7:0] m_q = es_ram ? ram_q : es_rom ? rom_q : es_pf ? pf_q : din;

// La RAM y la ROM se leen en cada clk con la direccion registrada, de modo
// que el dato esta listo antes del siguiente cen (cen no puede darse en dos
// clk seguidos). Las escrituras, una por ciclo de estado.
always @(posedge clk) begin
    if (rom_wr) rom[(ROM_BANCOS > 1) ? rom_wr_addr : {1'b0, rom_wr_addr[ROM_BITS-1:0]}] <= rom_wr_data;
    ram_q <= ram[m_addr[RAM_BITS-1:0]];
    rom_q <= rom[rom_dir];
    if (cen && rdy && m_wr && es_ram) ram[m_addr[RAM_BITS-1:0]] <= m_wdata;
end

assign addr = m_addr;
assign dout = m_wdata;
assign rd   = m_rd && !es_ram && !es_rom && !es_pf;
assign wr   = m_wr && !es_ram && !es_rom && !es_pf;

//----------------------------------------------------------------------------
// Fichero de perifericos
//----------------------------------------------------------------------------
reg [7:0] iocnt0;       // P0:  b0 EN1 b1 F1 b2 EN2 b3 F2 b4 EN3 b5 F3 b7-6 modo memoria
reg [7:0] iocnt1;       // P16: b0 EN4 b1 F4 b2 EN5 b3 F5 (70x2)
reg [7:0] t1_data, t1_dec, t1_ctl, t1_cap;
reg [4:0] t1_pre;
reg [2:0] t1_div;
reg       t1_int3_prev;
reg [7:0] pa_lat, pa_dir, pb_lat, pc_lat, pc_dir, pd_lat, pd_dir;
reg [7:0] smode, sctl0, sstat, t3_data, sctl1, rxbuf, txbuf, t3_dec;   // P17-P23 (70x2)
reg [4:0] t3_pre;
assign ser_t3_data = t3_data;
assign ser_t3_pre  = sctl1[4:0];
reg       f_int2, f_int4, f_int5;
reg       p1_pulse, p3_pulse;
reg [1:0] s_int1, s_int3;
reg       ack1, ack2, ack3, ack4, ack5;

assign pa_out = pa_lat;
assign pa_ddr = FAMILIA_X2 ? pa_dir : 8'h00;
assign pb_out = pb_lat;
assign pc_out = pc_lat; assign pc_ddr = pc_dir;
assign pd_out = pd_lat; assign pd_ddr = pd_dir;

wire int1_pin = s_int1[1];
wire int3_pin = s_int3[1];
// El flag que lee el programa en IOCNT0 refleja el biestable de flanco y
// ademas el nivel del pin (la ROM del 7041 del EXL 100 lo borra y lo relee
// para muestrear la portadora IR, asi que el nivel tiene que verse). La
// peticion de interrupcion, en cambio, sigue la tabla 3-13 del Data Manual:
// 70x0 por flanco y nivel, 70x2 solo por flanco.
wire f_int1 = p1_pulse | ~int1_pin;
wire f_int3 = p3_pulse | ~int3_pin;
wire rq_int1 = p1_pulse | (FAMILIA_X2 ? 1'b0 : ~int1_pin);
wire rq_int3 = p3_pulse | (FAMILIA_X2 ? 1'b0 : ~int3_pin);

wire [7:0] iocnt0_q = {iocnt0[7:6], f_int3, iocnt0[4], f_int2, iocnt0[2], f_int1, iocnt0[0]};
wire [7:0] iocnt1_q = {4'b0000, f_int5, iocnt1[2], f_int4, iocnt1[0]};
wire [7:0] pa_q = FAMILIA_X2 ? ((pa_in & ~pa_dir) | (pa_lat & pa_dir)) : pa_in;
wire [7:0] pc_q = (pc_in & ~pc_dir) | (pc_lat & pc_dir);
wire [7:0] pd_q = (pd_in & ~pd_dir) | (pd_lat & pd_dir);

reg [7:0] pf_rd;
always @(*) begin
    case (m_addr[7:0])
        8'h00: pf_rd = iocnt0_q;
        8'h02: pf_rd = t1_dec;
        8'h03: pf_rd = t1_cap;
        8'h04: pf_rd = pa_q;
        8'h05: pf_rd = FAMILIA_X2 ? pa_dir : 8'h00;
        8'h06: pf_rd = pb_lat;
        8'h08: pf_rd = pc_q;
        8'h09: pf_rd = pc_dir;
        8'h0a: pf_rd = pd_q;
        8'h0b: pf_rd = pd_dir;
        8'h10: pf_rd = iocnt1_q;
        8'h11: pf_rd = {sstat[7:3], ~ser_tx_busy, sstat[1], ~ser_tx_busy};   // SSTAT: TXE y TX listo segun el UART
        8'h12: pf_rd = sctl0;
        8'h13: pf_rd = sstat;
        8'h14: pf_rd = t3_dec;
        8'h15: pf_rd = sctl1;
        8'h16: pf_rd = rxbuf;
        8'h17: pf_rd = txbuf;
        default: pf_rd = 8'h00;
    endcase
end

wire act1 = rq_int1 & iocnt0[0];
wire act2 = f_int2 & iocnt0[2];
wire act3 = rq_int3 & iocnt0[4];
wire act4 = (FAMILIA_X2 != 0) & f_int4 & iocnt1[0];
wire act5 = (FAMILIA_X2 != 0) & f_int5 & iocnt1[2];
wire int_pend = st_i & (act1 | act2 | act3 | act4 | act5);
wire [2:0] int_sel = act1 ? 3'd0 : act2 ? 3'd1 : act3 ? 3'd2 : act4 ? 3'd3 : 3'd4;

// timer 1: fosc/16 = un tick cada 8 ciclos de estado (o flancos de INT3 si
// T1CTL.6), dividido por (preescala+1); al pasar de 0 recarga y pone INT2.
wire t1_tick_int = (t1_div == 3'd7);
wire t1_tick = t1_ctl[6] ? (t1_int3_prev & ~int3_pin) : t1_tick_int;

always @(posedge clk) begin
    s_int1 <= {s_int1[0], int1_n};
    s_int3 <= {s_int3[0], int3_n};
    if (s_int1[1] & ~s_int1[0]) p1_pulse <= 1'b1;
    if (s_int3[1] & ~s_int3[0]) begin p3_pulse <= 1'b1; t1_cap <= t1_dec; end
    if (ack1) p1_pulse <= 1'b0;
    if (ack3) p3_pulse <= 1'b0;
    if (ack2) f_int2 <= 1'b0;
    if (ack4) f_int4 <= 1'b0;
    if (ack5) f_int5 <= 1'b0;
    if (ser_rx_stb) begin rxbuf <= ser_rx_data; f_int4 <= 1'b1; end
    ser_tx_stb <= 1'b0;

    if (cen) begin
        t1_div <= t1_div + 3'd1;
        t1_int3_prev <= int3_pin;
        if (t1_ctl[7] && !t1_ctl[5] && t1_tick) begin
            if (t1_pre == 5'd0) begin
                t1_pre <= t1_ctl[4:0];
                if (t1_dec == 8'd0) begin t1_dec <= t1_data; f_int2 <= 1'b1; end
                else t1_dec <= t1_dec - 8'd1;
            end else t1_pre <= t1_pre - 5'd1;
        end
        // timer 3 (70x2): SCTL1 b7 marcha, b4-0 preescala. Aproximado.
        if (FAMILIA_X2 != 0 && sctl1[7] && t1_tick_int) begin
            if (t3_pre == 5'd0) begin
                t3_pre <= sctl1[4:0];
                if (t3_dec == 8'd0) begin t3_dec <= t3_data; f_int5 <= 1'b1; end
                else t3_dec <= t3_dec - 8'd1;
            end else t3_pre <= t3_pre - 5'd1;
        end
    end

    // escritura: el acceso en curso (pedido en el cen anterior)
    if (cen && rdy && m_wr && es_pf) begin
        case (m_addr[7:0])
            8'h00: begin
                iocnt0 <= {m_wdata[7:6], 1'b0, m_wdata[4], 1'b0, m_wdata[2], 1'b0, m_wdata[0]};
                if (m_wdata[1]) p1_pulse <= 1'b0;
                if (m_wdata[3]) f_int2 <= 1'b0;
                if (m_wdata[5]) p3_pulse <= 1'b0;
            end
            8'h02: t1_data <= m_wdata;
            8'h03: begin
                t1_ctl <= m_wdata; t1_pre <= m_wdata[4:0];
                if (m_wdata[7]) t1_dec <= t1_data;
            end
            8'h04: if (FAMILIA_X2 != 0) pa_lat <= m_wdata;
            8'h05: if (FAMILIA_X2 != 0) pa_dir <= m_wdata;
            8'h06: pb_lat <= m_wdata;
            8'h08: pc_lat <= m_wdata;
            8'h09: pc_dir <= m_wdata;
            8'h0a: pd_lat <= m_wdata;
            8'h0b: pd_dir <= m_wdata;
            8'h10: begin
                iocnt1 <= {5'b00000, m_wdata[2], 1'b0, m_wdata[0]};
                if (m_wdata[1]) f_int4 <= 1'b0;
                if (m_wdata[3]) f_int5 <= 1'b0;
            end
            8'h11: smode <= m_wdata;
            8'h12: sctl0 <= m_wdata;
            8'h13: sstat <= m_wdata;
            8'h14: t3_data <= m_wdata;
            8'h15: begin sctl1 <= m_wdata; t3_pre <= m_wdata[4:0]; if (m_wdata[7]) t3_dec <= t3_data; end
            8'h17: begin txbuf <= m_wdata; ser_tx_data <= m_wdata; ser_tx_stb <= 1'b1; end
            default: ;
        endcase
    end
    pf_q <= pf_rd;

    if (!reset_n) begin
        iocnt0 <= 8'h00; iocnt1 <= 8'h00;
        t1_ctl <= 8'h00; t1_data <= 8'h00; t1_dec <= 8'h00; t1_pre <= 5'd0; t1_cap <= 8'h00;
        t1_div <= 3'd0; t1_int3_prev <= 1'b1;
        pa_lat <= 8'hFF; pb_lat <= 8'hFF; pc_lat <= 8'hFF; pd_lat <= 8'hFF;
        pa_dir <= 8'h00; pc_dir <= 8'h00; pd_dir <= 8'h00;
        smode <= 8'h00; sctl0 <= 8'h00; sstat <= 8'h00; t3_data <= 8'h00; sctl1 <= 8'h00;
        rxbuf <= 8'h00; txbuf <= 8'h00; t3_dec <= 8'h00; t3_pre <= 5'd0;
        f_int2 <= 1'b0; f_int4 <= 1'b0; f_int5 <= 1'b0;
        p1_pulse <= 1'b0; p3_pulse <= 1'b0; s_int1 <= 2'b11; s_int3 <= 2'b11;
        ser_tx_stb <= 1'b0;
    end
end

//----------------------------------------------------------------------------
// Decodificacion del opcode
//----------------------------------------------------------------------------
localparam [2:0] CL_MISC=3'd0, CL_DOS=3'd1, CL_UNO=3'd2, CL_EXT=3'd3, CL_JMP=3'd4,
                 CL_TRAP=3'd5, CL_LVDP=3'd6, CL_ILL=3'd7;
localparam [2:0] O_A=3'd0, O_B=3'd1, O_R=3'd2, O_IMM=3'd3, O_P=3'd4;
localparam [3:0] U_MOVA=4'd0, U_MOVB=4'd1, U_DEC=4'd2, U_INC=4'd3, U_INV=4'd4, U_CLR=4'd5,
                 U_XCHB=4'd6, U_SWAP=4'd7, U_PUSH=4'd8, U_POP=4'd9, U_DJNZ=4'd10,
                 U_DECD=4'd11, U_RR=4'd12, U_RRC=4'd13, U_RL=4'd14, U_RLC=4'd15;

reg [2:0] cls;
reg [2:0] osrc, odst;
reg       dos_mov, dos_salto;
reg [1:0] ext_mode;        // 0 dir, 1 ind, 2 inx
reg [7:0] ciclos;
wire [3:0] alop = op[3:0];

always @(*) begin
    cls = CL_ILL; osrc = O_A; odst = O_A; dos_mov = 1'b0; dos_salto = 1'b0;
    ext_mode = 2'd0; ciclos = 8'd5;
    case (op[7:4])
        4'h0: begin
            cls = CL_MISC;
            case (op[3:0])
                4'h0, 4'h5, 4'h6, 4'h7, 4'hd: ciclos = 8'd5;
                4'h1, 4'h8, 4'h9, 4'he: ciclos = 8'd6;
                4'ha: ciclos = 8'd7;
                4'hb: ciclos = 8'd9;
                default: cls = CL_ILL;
            endcase
        end
        4'h1: begin cls = CL_DOS; osrc = O_R;   odst = O_A; ciclos = 8'd8;  end
        4'h2: begin cls = CL_DOS; osrc = O_IMM; odst = O_A; ciclos = 8'd7;  end
        4'h3: begin cls = CL_DOS; osrc = O_R;   odst = O_B; ciclos = 8'd8;  end
        4'h4: begin cls = CL_DOS; osrc = O_R;   odst = O_R; ciclos = 8'd10; end
        4'h5: begin cls = CL_DOS; osrc = O_IMM; odst = O_B; ciclos = 8'd7;  end
        4'h6: begin cls = CL_DOS; osrc = O_B;   odst = O_A; ciclos = 8'd5;  end
        4'h7: begin cls = CL_DOS; osrc = O_IMM; odst = O_R; ciclos = 8'd9;  end
        4'h8: case (op[3:0])
            4'h0: begin cls = CL_DOS; osrc = O_P; odst = O_A; ciclos = 8'd9; end
            4'h2, 4'h3, 4'h4, 4'h5, 4'h6, 4'h7: begin cls = CL_DOS; osrc = O_A; odst = O_P; ciclos = 8'd10; end
            4'h8: begin cls = CL_EXT; ciclos = 8'd15; end
            4'ha, 4'hb: begin cls = CL_EXT; ciclos = 8'd11; end
            4'hc: begin cls = CL_EXT; ciclos = 8'd10; end
            4'hd: begin cls = CL_EXT; ciclos = 8'd12; end
            4'he: begin cls = CL_EXT; ciclos = 8'd14; end
            default: ;
        endcase
        4'h9: begin ext_mode = 2'd1; case (op[3:0])
            4'h1: begin cls = CL_DOS; osrc = O_P; odst = O_B; ciclos = 8'd8; end
            4'h2, 4'h3, 4'h4, 4'h5, 4'h6, 4'h7: begin cls = CL_DOS; osrc = O_B; odst = O_P; ciclos = 8'd9; end
            4'h8: begin cls = CL_EXT; ciclos = 8'd14; end
            4'ha, 4'hb: begin cls = CL_EXT; ciclos = 8'd10; end
            4'hc: begin cls = CL_EXT; ciclos = 8'd9; end
            4'hd: begin cls = CL_EXT; ciclos = 8'd11; end
            4'he: begin cls = CL_EXT; ciclos = 8'd13; end
            default: ;
        endcase end
        4'ha: begin ext_mode = 2'd2; case (op[3:0])
            4'h2, 4'h3, 4'h4, 4'h5, 4'h6, 4'h7: begin cls = CL_DOS; osrc = O_IMM; odst = O_P; ciclos = 8'd11; end
            4'h8: begin cls = CL_EXT; ciclos = 8'd17; end
            4'ha, 4'hb: begin cls = CL_EXT; ciclos = 8'd13; end
            4'hc: begin cls = CL_EXT; ciclos = 8'd12; end
            4'hd: begin cls = CL_EXT; ciclos = 8'd14; end
            4'he: begin cls = CL_EXT; ciclos = 8'd16; end
            default: ;
        endcase end
        4'hb, 4'hc, 4'hd: begin
            odst = (op[7:4] == 4'hb) ? O_A : (op[7:4] == 4'hc) ? O_B : O_R;
            if (op[3:0] == U_MOVA) begin
                cls = CL_DOS; osrc = O_A; dos_mov = 1'b1;
                ciclos = (op[7:4] == 4'hd) ? 8'd8 : 8'd6;
            end else if (op[3:0] == U_MOVB) begin
                cls = CL_DOS; osrc = O_B; dos_mov = 1'b1;
                ciclos = (op[7:4] == 4'hb) ? 8'd5 : (op[7:4] == 4'hc) ? 8'd6 : 8'd7;
            end else if (LVDP_EXL != 0 && op == 8'hd7) begin
                cls = CL_LVDP; ciclos = 8'd10;
            end else begin
                cls = CL_UNO;
                ciclos = (op[7:4] == 4'hd) ? 8'd7 : 8'd5;
                case (op[3:0])
                    U_SWAP: ciclos = ciclos + 8'd3;
                    U_XCHB: ciclos = ciclos + 8'd1;
                    U_DJNZ: ciclos = ciclos + 8'd2;
                    U_PUSH, U_POP: ciclos = ciclos + 8'd1;
                    U_DECD: ciclos = ciclos + 8'd4;
                    default: ;
                endcase
            end
        end
        4'he: if (op[3]) begin cls = CL_TRAP; ciclos = 8'd14; end
              else       begin cls = CL_JMP;  ciclos = 8'd5;  end
        4'hf: begin cls = CL_TRAP; ciclos = 8'd14; end
    endcase
    if (op[7:4] >= 4'h1 && op[7:4] <= 4'h7 && op[3:1] == 3'b000) begin cls = CL_ILL; ciclos = 8'd5; end
    if (cls == CL_DOS && op[7:4] < 4'hb) begin
        dos_mov = (alop == 4'h2) || (alop == 4'h0) || (alop == 4'h1);   // mov, movp Pn,A / Pn,B
        dos_salto = (alop == 4'h6) || (alop == 4'h7);
        case (alop)
            4'h6, 4'h7, 4'he, 4'hf: ciclos = ciclos + 8'd2;
            4'hc: ciclos = ciclos + 8'd39;
            default: ;
        endcase
    end
end

// bytes que siguen al opcode
wire dos_bsrc = (osrc == O_R) || (osrc == O_IMM) || (osrc == O_P);
wire dos_bdst = (odst == O_R) || (odst == O_P);
wire es_movd  = (op[3:0] == 4'h8);
wire uno_salto = (op[3:0] == U_DJNZ);
reg [1:0] nbytes;
always @(*) begin
    case (cls)
        CL_DOS:  nbytes = {1'b0, dos_bsrc} + {1'b0, dos_bdst} + {1'b0, dos_salto};
        CL_UNO:  nbytes = {1'b0, odst == O_R} + {1'b0, uno_salto};
        CL_EXT:  nbytes = (ext_mode == 2'd1) ? (es_movd ? 2'd2 : 2'd1) : (es_movd ? 2'd3 : 2'd2);
        CL_JMP, CL_LVDP: nbytes = 2'd1;
        default: nbytes = 2'd0;
    endcase
end

// operandos. En el estado que captura el ultimo byte (S_Bn) se despacha ya,
// asi que ahi el byte se toma del bus (b1e..b3e) y no del registro.
wire [7:0]  b1e = (s == S_B1) ? m_q : b1;
wire [7:0]  b2e = (s == S_B2) ? m_q : b2;
wire [7:0]  b3e = (s == S_B3) ? m_q : b3;
wire [7:0]  dos_dst_byte = dos_bsrc ? b2e : b1e;
wire [7:0]  dos_ofs      = dos_bsrc ? (dos_bdst ? b3 : b2) : (dos_bdst ? b2 : b1);
wire [15:0] dos_src_addr = (osrc == O_R) ? {8'h00, b1e} : {8'h01, b1e};
wire [15:0] dos_dst_addr = (odst == O_R) ? {8'h00, dos_dst_byte} : {8'h01, dos_dst_byte};
wire        dos_src_mem  = (osrc == O_R) || (osrc == O_P);
wire        dos_dst_mem  = (odst == O_R) || (odst == O_P);
wire [7:0]  src = (osrc == O_A) ? acc : (osrc == O_B) ? bcc : (osrc == O_IMM) ? b1 : src_m;
wire [7:0]  dst = (odst == O_A) ? acc : (odst == O_B) ? bcc : dst_m;
wire [15:0] uno_addr = (odst == O_A) ? 16'h0000 : (odst == O_B) ? 16'h0001 : {8'h00, b1e};
wire [7:0]  uno_ofs  = (odst == O_R) ? b2 : b1;
wire [7:0]  x_val    = (odst == O_A) ? acc : (odst == O_B) ? bcc : dst_m;   // operando de CL_UNO
wire [7:0]  movd_rd  = (ext_mode == 2'd1) ? b2 : b3;

//----------------------------------------------------------------------------
// ALU de dos operandos: dst (op) src
//----------------------------------------------------------------------------
function [7:0] bcd_cte; input [2:0] d;
    case (d) 3'd1: bcd_cte = 8'h06; 3'd3: bcd_cte = 8'h66; 3'd4: bcd_cte = 8'h60;
             3'd5: bcd_cte = 8'h66; default: bcd_cte = 8'h00; endcase
endfunction
reg [8:0]  alu;
reg        alu_c, alu_n, alu_z, alu_wb;
reg [2:0]  dsel;
reg [4:0]  ln, hn;
wire [15:0] mpy_r = dst * src;
always @(*) begin
    alu = 9'd0; alu_wb = 1'b1; dsel = 3'd0; ln = 5'd0; hn = 5'd0;
    case (alop)
        4'h0, 4'h1, 4'h2: alu = {1'b0, src};                          // mov / movp
        4'h3: alu = {1'b0, dst & src};
        4'h4: alu = {1'b0, dst | src};
        4'h5: alu = {1'b0, dst ^ src};
        4'h6: begin alu = {1'b0, dst & src};  alu_wb = 1'b0; end      // btjo
        4'h7: begin alu = {1'b0, ~dst & src}; alu_wb = 1'b0; end      // btjz
        4'h8: alu = {1'b0, dst} + {1'b0, src};
        4'h9: alu = {1'b0, dst} + {1'b0, src} + {8'd0, st_c};
        4'ha: alu = {1'b0, dst} - {1'b0, src};
        4'hb: alu = {1'b0, dst} - {1'b0, src} - {8'd0, ~st_c};
        4'hc: begin alu = {1'b0, mpy_r[15:8]}; alu_wb = 1'b0; end     // mpy: flags del MSB
        4'hd: begin alu = {1'b0, dst} - {1'b0, src}; alu_wb = 1'b0; end
        4'he: begin                                                   // dac
            ln = {1'b0, dst[3:0]} + {1'b0, src[3:0]} + {4'd0, st_c};
            hn = {1'b0, dst[7:4]} + {1'b0, src[7:4]};
            dsel[0] = (ln >= 5'd10);
            dsel[1] = (hn == 5'd9);
            dsel[2] = (hn > 5'd9);
            alu = {1'b0, dst} + {1'b0, src} + {8'd0, st_c} + {1'b0, bcd_cte(dsel)};
        end
        4'hf: begin                                                   // dsb
            ln = {1'b0, dst[3:0]} - {4'd0, ~st_c};
            dsel[0] = ln[4] | (ln[3:0] < src[3:0]);
            dsel[1] = (dst[7:4] == src[7:4]);
            dsel[2] = (dst[7:4] <  src[7:4]);
            alu = {1'b0, dst} - {1'b0, src} - {8'd0, ~st_c} - {1'b0, bcd_cte(dsel)};
        end
        default: alu = {1'b0, src};
    endcase
    alu_n = alu[7];
    alu_z = (alu[7:0] == 8'h00);
    case (alop)
        4'ha, 4'hb, 4'hd: alu_c = ~alu[8];              // C = sin prestamo
        4'he: alu_c = (dsel > 3'd2);                    // como MAME
        4'hf: alu_c = (dsel <= 3'd2);
        4'hc, 4'h6, 4'h7, 4'h3, 4'h4, 4'h5, 4'h0, 4'h1, 4'h2: alu_c = 1'b0;
        default: alu_c = alu[8];
    endcase
end

// un operando
reg [8:0] un;
reg       un_c;
always @(*) begin
    case (op[3:0])
        U_DEC:  un = {1'b0, x_val} - 9'd1;
        U_INC:  un = {1'b0, x_val} + 9'd1;
        U_INV:  un = {1'b0, ~x_val};
        U_CLR:  un = 9'd0;
        U_SWAP: un = {x_val[4], x_val[3:0], x_val[7:4]};   // C = bit 4 (como 4 RL)
        U_RR:   un = {x_val[0], x_val[0], x_val[7:1]};
        U_RRC:  un = {x_val[0], st_c,     x_val[7:1]};
        U_RL:   un = {x_val[7], x_val[6:0], x_val[7]};
        U_RLC:  un = {x_val[7], x_val[6:0], st_c};
        U_DJNZ: un = {1'b0, x_val} - 9'd1;
        default: un = {1'b0, x_val};
    endcase
    un_c = (op[3:0] == U_DEC) ? ~un[8] : un[8];
end
wire un_n = un[7];
wire un_z = (un[7:0] == 8'h00);

// saltos
wire [15:0] pc_salto_dos = pc + {{8{dos_ofs[7]}}, dos_ofs};
wire [15:0] pc_salto_uno = pc + {{8{uno_ofs[7]}}, uno_ofs};
wire [15:0] pc_salto_jmp = pc + {{8{b1e[7]}}, b1e};
reg salta;
always @(*) case (op[2:0])
    3'd0: salta = 1'b1;
    3'd1: salta = st_n;
    3'd2: salta = st_z;
    3'd3: salta = st_c;
    3'd4: salta = ~st_z & ~st_n;
    3'd5: salta = ~st_n;
    3'd6: salta = ~st_z;
    3'd7: salta = ~st_c;
endcase

// P_LO distingue CALL (vuelve con pc=ea) de TRAP/interrupcion/reset
wire s_es_call = (op[3:0] == 4'he) && (op[7:4] >= 4'h8) && (op[7:4] <= 4'ha);
wire [15:0] vec_addr = en_int ? (16'hFFFC - {12'd0, int_num, 1'b0}) : {8'hFF, op[6:0], 1'b0};
wire [15:0] ea_inx   = {b1e, b2e} + {8'h00, bcc};
wire [15:0] ea_dec   = {tmp, m_q} - 16'd1;     // decd: {hi, lo} - 1
wire [8:0]  cmp9     = {1'b0, acc} - {1'b0, m_q};  // cmpa

//----------------------------------------------------------------------------
// Maquina de estados
//----------------------------------------------------------------------------
localparam [5:0]
    S_RESET=6'd0,  S_FETCH=6'd1,  S_OP=6'd2,    S_EXEC=6'd3,  S_B1=6'd4,    S_B2=6'd5,   S_B3=6'd6,
    S_GO=6'd7,
    D_SRC=6'd8,    D_DST=6'd9,    D_ALU=6'd10,  D_MPY2=6'd11,
    U_RD=6'd12,    U_ALU=6'd13,   U_XCH2=6'd14, U_POPW=6'd15, U_DECD_H=6'd16, U_DECD_L=6'd17, U_DECD_W=6'd18,
    E_IND_H=6'd19, E_IND_L=6'd20, E_GO=6'd21,   E_LDA=6'd22,  E_CMPA=6'd23, E_MOVD_L=6'd24,
    P_HI=6'd25,    P_LO=6'd26,    V_HI=6'd27,   V_LO=6'd28,   V_GO=6'd29,
    R_LO=6'd30,    R_HI=6'd31,    R_ST=6'd32,   M_POPST=6'd33, M_LDSP=6'd34,
    L_P40=6'd35,   L_P36=6'd36,   S_FIN=6'd37;
// atajos para pedir memoria
task rd_at;  input [15:0] a; begin m_rd <= 1'b1; m_addr <= a; end endtask
task wr_at;  input [15:0] a; input [7:0] d; begin m_wr <= 1'b1; m_addr <= a; m_wdata <= d; end endtask
task push;   input [7:0] d; begin m_wr <= 1'b1; m_addr <= {8'h00, sp + 8'd1}; m_wdata <= d; sp <= sp + 8'd1; end endtask
task pull;   begin m_rd <= 1'b1; m_addr <= {8'h00, sp}; sp <= sp - 8'd1; end endtask
task flags_cnz; input c; input [7:0] v; begin st <= {c, v[7], v == 8'h00, st[4:0]}; end endtask
task fetch_byte; begin m_rd <= 1'b1; m_addr <= pc; pc <= pc + 16'd1; end endtask

task despacha; begin
    case (cls)
        CL_DOS: begin
            if (dos_src_mem) begin rd_at(dos_src_addr); s <= D_SRC; end
            else if (dos_dst_mem && !dos_mov) begin rd_at(dos_dst_addr); s <= D_DST; end
            else s <= D_ALU;
        end
        CL_UNO: case (op[3:0])
            U_POP:  begin pull; s <= U_POPW; end
            U_DECD: begin rd_at({8'h00, uno_addr[7:0] - 8'd1}); s <= U_DECD_H; end
            default: if (odst == O_R) begin rd_at(uno_addr); s <= U_RD; end
                     else s <= U_ALU;
        endcase
        CL_EXT: case (ext_mode)
            2'd0: begin ea <= {b1e, b2e}; s <= E_GO; end
            2'd2: begin ea <= ea_inx;   s <= E_GO; end
            default: begin rd_at({8'h00, b1e - 8'd1}); s <= E_IND_H; end
        endcase
        CL_JMP: begin
            if (salta) begin pc <= pc_salto_jmp; cyc_fin <= cyc_fin + 8'd2; end
            s <= S_FIN;
        end
        CL_TRAP: begin push(pc[15:8]); s <= P_LO; end
        CL_LVDP: begin rd_at(16'h0128); s <= L_P40; end
        CL_MISC: begin
            s <= S_FIN;
            case (op[3:0])
                4'h1: begin pc <= pc - 16'd1; idle <= 1'b1; end          // idle
                4'h5: st <= st | 8'hF0;                                   // eint
                4'h6: st <= st & 8'h0F;                                   // dint
                4'h7: st <= {3'b101, st[4:0]};                            // setc
                4'h8: begin pull; s <= M_POPST; end                       // pop st
                4'h9: wr_at(16'h0001, sp);                                // stsp
                4'ha, 4'hb: begin pull; s <= R_LO; end                    // rets / reti
                4'hd: sp <= bcc;                                          // ldsp
                4'he: push(st);                                           // push st
                default: ;
            endcase
        end
        default: s <= S_FIN;        // ilegal
        endcase

end endtask

always @(posedge clk) begin
    ack1 <= 1'b0; ack2 <= 1'b0; ack3 <= 1'b0; ack4 <= 1'b0; ack5 <= 1'b0;
    dbg_fin <= 1'b0;
    if (!reset_n) begin
        s <= S_RESET; m_rd <= 1'b0; m_wr <= 1'b0; m_addr <= 16'h0000; m_wdata <= 8'h00;
        pc <= 16'h0000; sp <= 8'hFF; st <= 8'h00; op <= 8'hFF; cyc <= 8'd0; cyc_fin <= 8'd0;
        acc <= 8'h00; bcc <= 8'h00; en_int <= 1'b0; int_num <= 3'd0; idle <= 1'b0;
        b1 <= 8'h00; b2 <= 8'h00; b3 <= 8'h00; src_m <= 8'h00; dst_m <= 8'h00;
        ea <= 16'h0000; tmp <= 8'h00;
    end else if (cen && rdy) begin
        m_rd <= 1'b0; m_wr <= 1'b0;
        cyc <= cyc + 8'd1;
        // la copia de A y B sigue a la RAM
        if (m_wr && es_ram && m_addr[RAM_BITS-1:0] == 0) acc <= m_wdata;
        if (m_wr && es_ram && m_addr[RAM_BITS-1:0] == 1) bcc <= m_wdata;

        case (s)
        // reset: como un TRAP 0 (apila PC en R0/R1 y lee FFFE), 17 ciclos
        S_RESET: begin
            op <= 8'hFF; en_int <= 1'b0; cyc <= 8'd1; cyc_fin <= 8'd17; idle <= 1'b0;
            push(pc[15:8]); s <= P_LO;
        end

        //---- busqueda del opcode, o entrada en interrupcion
        S_FETCH: begin
            cyc <= 8'd1;
            if (int_pend) begin
                en_int <= 1'b1; int_num <= int_sel;
                case (int_sel)
                    3'd0: ack1 <= 1'b1; 3'd1: ack2 <= 1'b1; 3'd2: ack3 <= 1'b1;
                    3'd3: ack4 <= 1'b1; default: ack5 <= 1'b1;
                endcase
                cyc_fin <= idle ? 8'd17 : 8'd19;
                if (idle) begin pc <= pc + 16'd1; idle <= 1'b0; end
                push(st); s <= P_HI;
            end else if (idle) begin
                cyc <= 8'd0;
            end else begin
                en_int <= 1'b0; fetch_byte; s <= S_OP;
            end
        end
        S_OP: begin op <= m_q; s <= S_EXEC; end
        S_EXEC: begin
            cyc_fin <= ciclos;
            if (nbytes != 2'd0) begin fetch_byte; s <= S_B1; end
            else despacha;
        end
        S_B1: begin
            b1 <= m_q;
            if (nbytes >= 2'd2) begin fetch_byte; s <= S_B2; end
            else despacha;
        end
        S_B2: begin
            b2 <= m_q;
            if (nbytes == 2'd3) begin fetch_byte; s <= S_B3; end
            else despacha;
        end
        S_B3: begin b3 <= m_q; despacha; end
        //---- dos operandos
        D_SRC: begin
            src_m <= m_q;
            if (dos_dst_mem && !dos_mov) begin rd_at(dos_dst_addr); s <= D_DST; end
            else s <= D_ALU;
        end
        D_DST: begin dst_m <= m_q; s <= D_ALU; end
        D_ALU: begin
            flags_cnz(alu_c, alu[7:0]);
            s <= S_FIN;
            if (alop == 4'hc) begin                                   // mpy: resultado en A:B
                wr_at(16'h0000, mpy_r[15:8]); tmp <= mpy_r[7:0]; s <= D_MPY2;
            end else if (dos_salto) begin
                if (alu[7:0] != 8'h00) begin pc <= pc_salto_dos; cyc_fin <= cyc_fin + 8'd2; end
            end else if (alu_wb) begin
                wr_at(dos_dst_mem ? dos_dst_addr : {15'd0, odst == O_B}, alu[7:0]);
            end
        end
        D_MPY2: begin wr_at(16'h0001, tmp); s <= S_FIN; end

        //---- un operando
        U_RD:  begin dst_m <= m_q; s <= U_ALU; end
        U_ALU: begin
            s <= S_FIN;
            case (op[3:0])
                U_XCHB: begin           // X <-> B, flags del valor de B
                    flags_cnz(1'b0, bcc); tmp <= bcc;
                    wr_at(16'h0001, x_val); s <= U_XCH2;
                end
                U_PUSH: begin push(x_val); flags_cnz(1'b0, x_val); end
                U_DJNZ: begin
                    wr_at(uno_addr, un[7:0]);
                    if (un[7:0] != 8'h00) begin pc <= pc_salto_uno; cyc_fin <= cyc_fin + 8'd2; end
                end
                default: begin wr_at(uno_addr, un[7:0]); flags_cnz(un_c, un[7:0]); end
            endcase
        end
        U_XCH2:  begin wr_at(uno_addr, tmp); s <= S_FIN; end
        U_POPW:  begin wr_at(uno_addr, m_q); flags_cnz(1'b0, m_q); s <= S_FIN; end
        U_DECD_H: begin tmp <= m_q; rd_at(uno_addr); s <= U_DECD_L; end
        U_DECD_L: begin
            ea <= ea_dec;
            wr_at({8'h00, uno_addr[7:0] - 8'd1}, ea_dec[15:8]);
            st <= {~(ea_dec == 16'hFFFF), ea_dec[15], ea_dec[15:8] == 8'h00, st[4:0]};
            s <= U_DECD_W;
        end
        U_DECD_W: begin wr_at(uno_addr, ea[7:0]); s <= S_FIN; end

        //---- direccionamiento extendido
        E_IND_H: begin tmp <= m_q; rd_at({8'h00, b1}); s <= E_IND_L; end
        E_IND_L: begin ea <= {tmp, m_q}; s <= E_GO; end
        E_GO: case (op[3:0])
            4'ha: begin rd_at(ea); s <= E_LDA; end                                   // lda
            4'hb: begin wr_at(ea, acc); flags_cnz(1'b0, acc); s <= S_FIN; end         // sta
            4'hc: begin pc <= ea; s <= S_FIN; end                                     // br
            4'hd: begin rd_at(ea); s <= E_CMPA; end                                  // cmpa
            4'he: begin push(pc[15:8]); s <= P_LO; end                               // call
            4'h8: begin                                                              // movd
                wr_at({8'h00, movd_rd - 8'd1}, ea[15:8]); flags_cnz(1'b0, ea[15:8]);
                s <= E_MOVD_L;
            end
            default: s <= S_FIN;
        endcase
        E_LDA:    begin wr_at(16'h0000, m_q); flags_cnz(1'b0, m_q); s <= S_FIN; end
        E_CMPA:   begin st <= {~cmp9[8], cmp9[7], cmp9[7:0] == 8'h00, st[4:0]}; s <= S_FIN; end
        E_MOVD_L: begin wr_at({8'h00, movd_rd}, ea[7:0]); s <= S_FIN; end

        //---- apilar PC y saltar (CALL, TRAP, interrupcion, reset)
        P_HI: begin push(pc[15:8]); s <= P_LO; end
        P_LO: begin
            push(pc[7:0]);
            if (cls == CL_EXT && !en_int && s_es_call) begin pc <= ea; s <= S_FIN; end
            else begin s <= V_HI; if (en_int) st <= 8'h00; end
        end
        V_HI: begin rd_at(vec_addr); s <= V_LO; end
        V_LO: begin tmp <= m_q; rd_at(vec_addr + 16'd1); s <= V_GO; end
        V_GO: begin pc <= {tmp, m_q}; s <= S_FIN; end

        //---- RETS / RETI / POP ST / LDSP
        R_LO: begin tmp <= m_q; pull; s <= R_HI; end
        R_HI: begin
            pc <= {m_q, tmp};
            if (op[3:0] == 4'hb) begin pull; s <= R_ST; end else s <= S_FIN;
        end
        R_ST:    begin st <= m_q & 8'hF0; s <= S_FIN; end
        M_POPST: begin st <= m_q & 8'hF0; s <= S_FIN; end

        //---- LVDP (Exelvision): lee P40, luego P36 -> A
        L_P40: begin rd_at(16'h0124); s <= L_P36; end
        L_P36: begin wr_at(16'h0000, m_q); flags_cnz(1'b0, m_q); s <= S_FIN; end

        //---- fin: completar la cuenta de ciclos
        S_FIN: if (cyc + 8'd1 >= cyc_fin) begin
            cyc <= 8'd0; dbg_fin <= 1'b1; s <= S_FETCH;
        end
        default: s <= S_FETCH;
        endcase
    end
end

endmodule
