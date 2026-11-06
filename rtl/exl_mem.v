//============================================================================
// EXL 100 - memoria externa en SDRAM (placas con poca BRAM: SiDi, Calypso,
// MiST). Reparte el controlador de SDRAM entre:
//   puerto B: cargas desde la SD (prioridad) y accesos del 7020 (mem_req,
//             que la maquina mantiene hasta mem_ack con la CPU parada)
//   puerto A: lecturas de la cinta .K7
// Espacio de 18 bits de la maquina en el primer MB de la SDRAM:
//   00000-07FFF cartucho, 08000-17FFF EXL135 (12000: bootstrap), 18000 Exelmemoire,
//   20000-3FFFF cinta, 40000-4FFFF ROM de sistema del Exeltel
// Las cargas van de una en una: dl_ocupado frena a data_io (clkref_n) hasta
// que la anterior esta en el controlador, como en el FP-1100.
//============================================================================
`default_nettype none

module exl_mem #(
    parameter CLK_HZ  = 29000000,
    parameter FAMILIA = "Cyclone IV E"
) (
    input  wire        clk,
    input  wire        reset,          // hasta que el PLL engancha
    input  wire        antes,          // recoger el dato de lectura un ciclo antes

    // cargas (un byte por estrobo)
    input  wire        dl_wr,
    input  wire [18:0] dl_dir,
    input  wire [7:0]  dl_dato,
    output wire        dl_ocupado,
    output wire        dl_pendiente,   // solo el registro (sin dl_wr): para decidir sin bucles combinacionales

    // 7020
    input  wire        mem_req,
    input  wire        mem_we,
    input  wire [18:0] mem_addr,
    input  wire [7:0]  mem_din,
    output reg  [7:0]  mem_q,
    output reg         mem_ack,

    // cinta
    input  wire        k7_rd,
    input  wire [16:0] k7_addr,
    output reg  [7:0]  k7_q,
    output reg         k7_ack,

    // lectura auxiliar (copia de la Exelmemoire a la SD)
    input  wire        aux_rd,
    input  wire [17:0] aux_addr,
    output reg  [7:0]  aux_q,
    output reg         aux_ack,

    // ROM de voz del Exeltel (50000-53FFF): lectura de un byte
    input  wire        vsm_rd,
    input  wire [13:0] vsm_addr,
    output reg  [7:0]  vsm_q,
    output reg         vsm_ack,

    // SDRAM
    output wire [12:0] SDRAM_A,
    inout  wire [15:0] SDRAM_DQ,
    output wire        SDRAM_DQML,
    output wire        SDRAM_DQMH,
    output wire        SDRAM_nWE,
    output wire        SDRAM_nCAS,
    output wire        SDRAM_nRAS,
    output wire        SDRAM_nCS,
    output wire [1:0]  SDRAM_BA,
    output wire        SDRAM_CLK,
    output wire        SDRAM_CKE
);

wire        b_free, b_ack, a_ack;
wire [7:0]  b_dout;
wire [15:0] a_dout;
reg         b_rd, b_wr, a_rd;
reg  [23:0] b_addr, a_addr;
reg  [7:0]  b_din;
reg         b_ocupado, b_de_cpu;
reg         dl_pend;
reg  [18:0] dl_addr;
reg  [7:0]  dl_byte;
reg         k7_par;
reg         k7_pend, aux_pend, vsm_pend, a_ocupado, a_de_aux, a_de_vsm;
reg  [17:0] k7_dir, aux_dir;
reg  [18:0] vsm_dir;
// Tras entregar un dato al 7020, mem_req sigue alto un ciclo (hasta que la
// maquina ve mem_ack): sin esto se relanzaba la misma peticion y su ack
// llegaba ya en el acceso siguiente, que recibia el byte anterior.
reg         cpu_espera_baja;
assign dl_ocupado = dl_pend | dl_wr;   // ocupado ya en el ciclo de la escritura
assign dl_pendiente = dl_pend;

always @(posedge clk) begin
    b_rd <= 1'b0; b_wr <= 1'b0; a_rd <= 1'b0; mem_ack <= 1'b0; k7_ack <= 1'b0;
    if (dl_wr) begin dl_pend <= 1'b1; dl_addr <= dl_dir; dl_byte <= dl_dato; end
    if (!b_ocupado && b_free) begin
        if (dl_pend) begin
            b_addr <= {5'd0, dl_addr}; b_din <= dl_byte; b_wr <= 1'b1;
            b_ocupado <= 1'b1; b_de_cpu <= 1'b0; dl_pend <= dl_wr;
        end else if (mem_req && !cpu_espera_baja) begin
            b_addr <= {5'd0, mem_addr}; b_din <= mem_din; b_rd <= !mem_we; b_wr <= mem_we;
            b_ocupado <= 1'b1; b_de_cpu <= 1'b1;
        end
    end
    if (b_ack) begin
        b_ocupado <= 1'b0;
        if (b_de_cpu) begin mem_ack <= 1'b1; mem_q <= b_dout; cpu_espera_baja <= 1'b1; end
    end
    if (!mem_req) cpu_espera_baja <= 1'b0;
    // puerto A: cinta y lectura auxiliar, de una en una
    if (k7_rd)  begin k7_pend <= 1'b1; k7_dir <= 18'h20000 + {1'b0, k7_addr}; end
    if (aux_rd) begin aux_pend <= 1'b1; aux_dir <= aux_addr; end
    if (vsm_rd) begin vsm_pend <= 1'b1; vsm_dir <= 19'h50000 + {5'd0, vsm_addr}; end
    if (!a_ocupado && !a_rd) begin
        if (k7_pend) begin a_addr <= {6'd0, k7_dir}; k7_par <= k7_dir[0]; a_rd <= 1'b1; a_ocupado <= 1'b1; a_de_aux <= 1'b0; a_de_vsm <= 1'b0; k7_pend <= 1'b0; end
        else if (aux_pend) begin a_addr <= {6'd0, aux_dir}; k7_par <= aux_dir[0]; a_rd <= 1'b1; a_ocupado <= 1'b1; a_de_aux <= 1'b1; a_de_vsm <= 1'b0; aux_pend <= 1'b0; end
        else if (vsm_pend) begin a_addr <= {5'd0, vsm_dir}; k7_par <= vsm_dir[0]; a_rd <= 1'b1; a_ocupado <= 1'b1; a_de_aux <= 1'b0; a_de_vsm <= 1'b1; vsm_pend <= 1'b0; end
    end
    aux_ack <= 1'b0; vsm_ack <= 1'b0;
    if (a_ack) begin
        a_ocupado <= 1'b0;
        if (a_de_vsm) begin vsm_ack <= 1'b1; vsm_q <= k7_par ? a_dout[15:8] : a_dout[7:0]; end
        else if (a_de_aux) begin aux_ack <= 1'b1; aux_q <= k7_par ? a_dout[15:8] : a_dout[7:0]; end
        else begin k7_ack <= 1'b1; k7_q <= k7_par ? a_dout[15:8] : a_dout[7:0]; end
    end
    if (reset) begin b_ocupado <= 1'b0; dl_pend <= 1'b0; cpu_espera_baja <= 1'b0; k7_pend <= 1'b0; aux_pend <= 1'b0; vsm_pend <= 1'b0; a_ocupado <= 1'b0; end
end

exl_sdram #(.CLK_HZ(CLK_HZ)) sdram (
    .clk(clk), .reset(reset),
    .SDRAM_A(SDRAM_A), .SDRAM_DQ(SDRAM_DQ), .SDRAM_DQML(SDRAM_DQML), .SDRAM_DQMH(SDRAM_DQMH),
    .SDRAM_nWE(SDRAM_nWE), .SDRAM_nCAS(SDRAM_nCAS), .SDRAM_nRAS(SDRAM_nRAS), .SDRAM_nCS(SDRAM_nCS),
    .SDRAM_BA(SDRAM_BA), .SDRAM_CKE(SDRAM_CKE),
    .a_addr(a_addr), .a_rd(a_rd), .a_dout(a_dout), .a_ack(a_ack),
    .v_addr(24'd0), .v_rd(1'b0), .v_par(1'b0), .v_dout(), .v_ack(),
    .b_addr(b_addr), .b_din(b_din), .b_w16(1'b0), .b_din16(16'd0), .b_rd(b_rd), .b_wr(b_wr),
    .b_dout(b_dout), .b_ack(b_ack), .b_free(b_free),
    .antes(antes));

// reloj de la SDRAM: clk invertido por el registro DDR del pin (FP-1100)
altddio_out #(
    .extend_oe_disable("OFF"), .intended_device_family(FAMILIA), .invert_output("OFF"),
    .lpm_hint("UNUSED"), .lpm_type("altddio_out"), .oe_reg("UNREGISTERED"), .power_up_high("OFF"), .width(1)
) sdramclk_ddr (
    .datain_h(1'b0), .datain_l(1'b1), .outclock(clk), .dataout(SDRAM_CLK),
    .aclr(1'b0), .aset(1'b0), .oe(1'b1), .outclocken(1'b1), .sclr(1'b0), .sset(1'b0));

endmodule
