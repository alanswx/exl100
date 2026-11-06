//============================================================================
// Exelvision EXL 100: top para las placas tipo MiST (calcado de NewBrain y
// FP-1100). De momento Poseidon (Cyclone IV GX EP4CGX150, macro POSEIDON).
//
// Relojes: un PLL con c1 = 29 MHz (clk_sys): 4 x 7,25 MHz del reloj de
// punto del TMS3556 (464 puntos = 64 us, 313 lineas = 50 Hz). Las CPUs
// van con una habilitacion fraccionaria a 2,4576 MHz (cristal 4,9152/2).
//
// Sin SDRAM: ROMs internas (6K), cartucho (32K), SRAM (2K) y VRAM (32K) en
// BRAM. La ROM EXL100.ROM son los 2K del TMS7020 seguidos de los 4K del
// TMS7041 (exl100in.bin + exl100_7041.bin del romset de MAME).
//============================================================================
`default_nettype none

`ifdef POSEIDON
`define UN_SOLO_LED
`endif
`ifdef SIDI
`define UN_SOLO_LED
`endif
`ifdef MIST
`define UN_SOLO_LED
`endif
`ifdef MEM_SDRAM
`define MEM_EXT_1
`endif
// La SDRAM de la Calypso no tiene A12 (filas de 12 bits; el controlador
// nunca la usa): alli el puerto es de 12 bits, como en el FP-1100.
`ifdef CALYPSO
`define SDRAM_SIN_A12
`endif

module exl100_top(
`ifdef POSEIDON
    input         CLOCK_50,
`elsif CALYPSO
    input         CLK12M,
`else
    input         CLOCK_27,
`endif
`ifdef UN_SOLO_LED
    output        LED,
`else
    output [7:0]  LED,
`endif
    output [VGA_BITS-1:0] VGA_R,
    output [VGA_BITS-1:0] VGA_G,
    output [VGA_BITS-1:0] VGA_B,
    output        VGA_HS,
    output        VGA_VS,

    input         SPI_SCK,
    inout         SPI_DO,
    input         SPI_DI,
    input         SPI_SS2,
    input         SPI_SS3,
    input         CONF_DATA0,
`ifndef NO_DIRECT_UPLOAD
    input         SPI_SS4,
`endif

`ifdef I2S_AUDIO
    output        I2S_BCK,
    output        I2S_LRCK,
    output        I2S_DATA,
`endif
`ifdef DELTASIGMA_AUDIO
    output        AUDIO_L,
    output        AUDIO_R,
`endif
`ifdef USE_AUDIO_IN
    input         AUDIO_IN,
`endif

`ifdef PUERTO_MODEM
    // modem del Exeltel como enlace serie TTL (8N1; velocidad en el OSD)
    output        MODEM_TXD,
    input         MODEM_RXD,
    input         MODEM_DCD,     // 1 = hay portadora (conexion establecida)
    output        MODEM_DESCOLGADO,
`endif

`ifdef PUERTO_IMPRESORA
    // impresora serie (8N1, TTL; la velocidad la programa el software)
    output        PRN_TXD,
    input         PRN_CTS,       // 1 = la impresora acepta datos
`endif

    // la SDRAM no se usa: se deja en reposo
`ifdef SDRAM_SIN_A12
    output [11:0] SDRAM_A,
`else
    output [12:0] SDRAM_A,
`endif
    inout  [15:0] SDRAM_DQ,
    output        SDRAM_DQML,
    output        SDRAM_DQMH,
    output        SDRAM_nWE,
    output        SDRAM_nCAS,
    output        SDRAM_nRAS,
    output        SDRAM_nCS,
    output [1:0]  SDRAM_BA,
    output        SDRAM_CLK,
    output        SDRAM_CKE
);

`ifdef NO_DIRECT_UPLOAD
localparam bit DIRECT_UPLOAD = 0;
wire SPI_SS4 = 1;
`else
localparam bit DIRECT_UPLOAD = 1;
`endif

`ifdef VGA_8BIT
localparam VGA_BITS = 8;
`elsif CALYPSO
localparam VGA_BITS = 4;
`else
localparam VGA_BITS = 6;
`endif

`ifdef BIG_OSD
localparam bit BIG_OSD = 1;
`define SEP "-;",
`else
localparam bit BIG_OSD = 0;
`define SEP
`endif

`ifdef USE_AUDIO_IN
wire TAPE_IN = AUDIO_IN;
`else
wire TAPE_IN = 1'b0;
`endif

`ifdef MEM_EXT_1
localparam MEM_EXT = 1;     // cartucho, EXL135 y cinta en la SDRAM (SiDi: poca BRAM)
`else
localparam MEM_EXT = 0;     // todo en BRAM (Poseidon); la SDRAM se deja en reposo
assign SDRAM_A = '0; assign SDRAM_DQ = 16'bz; assign SDRAM_DQML = 1'b1; assign SDRAM_DQMH = 1'b1;
assign SDRAM_nWE = 1'b1; assign SDRAM_nCAS = 1'b1; assign SDRAM_nRAS = 1'b1; assign SDRAM_nCS = 1'b1;
assign SDRAM_BA = 2'b00; assign SDRAM_CLK = 1'b0; assign SDRAM_CKE = 1'b0;
`endif

`include "build_id.v"
`ifdef MEM_EXT_1
`define OPT_SDRAM "O9,SDRAM timing,Default,Alternate;",
`else
`define OPT_SDRAM
`endif
parameter CONF_STR = {
    "EXL100;;",
    // --- maquina y soportes
    "OC,Machine,EXL 100,Exeltel/Amper;",
    "F1,ROMBIN,Load cartridge;",
    "S0U,FD ,Disk A:;",
    "S1U,FD ,Disk B:;",
    "F3,K7 ,Load tape;",
    "TE,Tape play/pause;",
    "TF,Tape stop & rewind;",
    `SEP
    // --- ampliaciones
    "O7,Disk unit (EXL135),Auto,Off;",
    "OB,Exelmemoire 16K,Off,On;",
    "S2U,HD2,Exelmemoire file;",
    "OA,Speech (TMS5220),Off,On;",
    "OD,Exelmouse (PS/2 mouse),Off,On;",
    "OH,Exeltel cartridge slot,Empty,Cartridge;",
    "OIJ,Exeltel modem link,1200,4800,9600,19200;",
    `SEP
    // --- teclado, video y sonido
    "OG,Keyboard,Spanish,Original;",
    "O6,Joystick,Orange (kbd),White;",
    "O45,Scanlines,Off,25%,50%,75%;",
    "O8,Tape sound,On,Off;",
    `OPT_SDRAM
    `SEP
    // --- ROMs (EXL100.ROM se carga sola al arrancar)
    "F0,ROM,Reload EXL100.ROM;",
    "F2,ROM,Load EXL135 boot ROM;",
    "F4,ROM,Load Exelmemoire ROM;",
    "F5,ROMBIN,Load Exeltel system ROM;",
    `SEP
    "T0,Reset;",
    "V,",`BUILD_VERSION,"-",`BUILD_DATE
};

/////////////////  RELOJES  ///////////////////////
wire clk_sys, pll_locked;
pll pll(
`ifdef POSEIDON
    .inclk0(CLOCK_50),
`elsif CALYPSO
    .inclk0(CLK12M),
`else
    .inclk0(CLOCK_27),
`endif
    .c1(clk_sys),       // 29 MHz
    .locked(pll_locked)
);

// cen_pix: 7,25 MHz (/4). cen_cpu: 2,4576 MHz por acumulador de fase
// (2,4576/29 * 2^20 = 88880 por clk); nunca dos clk seguidos.
reg [1:0]  div4 = 2'd0;
reg [19:0] acc_cpu = 20'd0;
reg        cen_pix, cen_cpu;
always @(posedge clk_sys) begin
    div4 <= div4 + 2'd1;
    cen_pix <= (div4 == 2'd3);
    {cen_cpu, acc_cpu} <= {1'b0, acc_cpu} + 21'd88880;   // 21 bits: el acarreo es cen_cpu
end

/////////////////  MIST  ///////////////////////
wire dl_ocupado;            // escritura de carga pendiente (frena a data_io)
wire [63:0] status;
wire [1:0]  buttons;
wire        scandoubler_disable, no_csync, ypbpr;
wire        ioctl_download, ioctl_wr;
wire [7:0]  ioctl_index, ioctl_dout;
wire [26:0] ioctl_addr;
wire        key_strobe, key_pressed, key_extended;
wire [31:0] sd_lba;
wire [2:0]  sd_rd, sd_wr;
wire        sd_ack, sd_dout_strobe;
wire [8:0]  sd_buff_addr;
wire [7:0]  sd_dout, sd_din;
wire [2:0]  img_mounted;
wire [63:0] img_size;
wire [7:0]  key_code;
wire [31:0] joy0, joy1;
wire [8:0]  raton_x, raton_y; wire [7:0] raton_flags; wire raton_stb;   // raton PS/2 (Exelmouse)

user_io #(
    .STRLEN($size(CONF_STR)>>3),
    .SD_IMAGES(3),
    .FEATURES(32'h0 | (BIG_OSD << 13)))
user_io(
    .clk_sys(clk_sys),
    .clk_sd(clk_sys),
    .SPI_SS_IO(CONF_DATA0),
    .SPI_CLK(SPI_SCK),
    .SPI_MOSI(SPI_DI),
    .SPI_MISO(SPI_DO),
    .conf_str(CONF_STR),
    .status(status),
    .scandoubler_disable(scandoubler_disable),
    .ypbpr(ypbpr),
    .no_csync(no_csync),
    .buttons(buttons),
    .joystick_0(joy0),
    .joystick_1(joy1),
    .key_strobe(key_strobe),
    .key_code(key_code),
    .key_pressed(key_pressed),
    .key_extended(key_extended),
    .mouse_x(raton_x), .mouse_y(raton_y), .mouse_flags(raton_flags), .mouse_strobe(raton_stb),
    .ps2_kbd_clk_i(1'b1),
    .ps2_kbd_data_i(1'b1),
    .sd_lba(sd_lba), .sd_rd(sd_rd), .sd_wr(sd_wr), .sd_ack(sd_ack), .sd_din(sd_din),
    .sd_dout(sd_dout), .sd_dout_strobe(sd_dout_strobe), .sd_buff_addr(sd_buff_addr),
    .img_mounted(img_mounted), .img_size(img_size),
    .sd_conf(1'b0),
    .sd_sdhc(1'b1)
);

data_io data_io(
    .clk_sys(clk_sys),
    .SPI_SCK(SPI_SCK),
    .SPI_SS2(SPI_SS2),
`ifdef NO_DIRECT_UPLOAD
    .SPI_SS4(1'b1),
`else
    .SPI_SS4(SPI_SS4),
`endif
    .SPI_DI(SPI_DI),
    .SPI_DO(SPI_DO),
    .ioctl_download(ioctl_download),
    .ioctl_index(ioctl_index),
    .ioctl_wr(ioctl_wr),
    .ioctl_addr(ioctl_addr),
    .ioctl_dout(ioctl_dout),
    .clkref_n(dl_ocupado)   // con SDRAM: retiene cada byte hasta que el anterior esta escrito
);

// carga desde la SD:
//   indice 0 = EXL100.ROM: 0000-07FF TMS7020, 0800-17FF TMS7041 y, si el
//              fichero es mas largo, 1800-95FF cartucho y 9600-B5FF bootstrap
//              del EXL135 (para arrancar sin mas en placas sin precarga)
//   indice 1 = cartucho, 2 = bootstrap del EXL135, 3 = cinta .K7
wire rom_dl  = ioctl_download && (ioctl_index[5:0] == 6'd0);
wire cart_dl = ioctl_download && (ioctl_index[5:0] == 6'd1);
wire disk_dl = ioctl_download && (ioctl_index[5:0] == 6'd2);
wire k7_dl   = ioctl_download && (ioctl_index[5:0] == 6'd3);
wire cros_dl = ioctl_download && (ioctl_index[5:0] == 6'd4);
wire sis_dl  = ioctl_download && (ioctl_index[5:0] == 6'd5);
// Exeltel/Amper: en EXL100.ROM, D600-E5FF ROM del TMS7040, E600-F5FF TMS7042 y
// F600-1F5FF la ROM de sistema (64K); o la ROM de sistema sola por el indice 5
reg        xt_ok; reg [1:0] xt_sel; reg [15:0] xt_addr;
always @(*) begin
    xt_ok = 1'b0; xt_sel = 2'd0; xt_addr = 16'd0;
    if (rom_dl && ioctl_addr >= 27'hD600 && ioctl_addr < 27'hE600) begin xt_ok = 1'b1; xt_sel = 2'd0; xt_addr = ioctl_addr[15:0] - 16'hD600; end
    else if (rom_dl && ioctl_addr >= 27'hE600 && ioctl_addr < 27'hF600) begin xt_ok = 1'b1; xt_sel = 2'd1; xt_addr = ioctl_addr[15:0] - 16'hE600; end
    else if (rom_dl && ioctl_addr >= 27'hF600 && ioctl_addr < 27'h1F600) begin xt_ok = 1'b1; xt_sel = 2'd2; xt_addr = ioctl_addr[15:0] - 16'hF600; end
    else if (sis_dl && ioctl_addr < 27'h10000) begin xt_ok = 1'b1; xt_sel = 2'd2; xt_addr = ioctl_addr[15:0]; end
end
wire xt_wr = ioctl_wr && xt_ok;
// ROM de voz del Exeltel: 1F600-235FF de EXL100.ROM
wire        voz_ok   = rom_dl && ioctl_addr >= 27'h1F600 && ioctl_addr < 27'h23600;
wire [13:0] voz_addr = ioctl_addr[13:0] - 14'h3600;          // 1F600 -> 0 (mod 16K)
wire        voz_wr   = ioctl_wr && voz_ok;
// ROM CROS de la Exelmemoire: indice 4, o el bloque D600-F5FF... de EXL100.ROM
// (tras el bootstrap del EXL135: B600-D5FF)
wire        cros_ok   = (cros_dl && ioctl_addr < 27'h2000) || (rom_dl && ioctl_addr >= 27'hB600 && ioctl_addr < 27'hD600);
wire [12:0] cros_addr = cros_dl ? ioctl_addr[12:0] : ioctl_addr[12:0] - 13'h1600;   // B600 -> 0 (mod 8K)
wire        cros_wr   = ioctl_wr && cros_ok;
reg  [1:0]  ld_sel;
reg  [14:0] ld_addr;
reg         ld_ok;
always @(*) begin
    ld_ok = 1'b0; ld_sel = 2'd0; ld_addr = 15'd0;
    if (rom_dl) begin
        if (ioctl_addr < 27'h0800)      begin ld_ok = 1'b1; ld_sel = 2'd0; ld_addr = ioctl_addr[14:0]; end
        else if (ioctl_addr < 27'h1800) begin ld_ok = 1'b1; ld_sel = 2'd1; ld_addr = ioctl_addr[14:0] - 15'h0800; end
        else if (ioctl_addr < 27'h9600) begin ld_ok = 1'b1; ld_sel = 2'd2; ld_addr = ioctl_addr[14:0] - 15'h1800; end
        else if (ioctl_addr < 27'hB600) begin ld_ok = 1'b1; ld_sel = 2'd3; ld_addr = ioctl_addr[14:0] - 15'h1600; end  // 9600 -> 0 (mod 8K)
    end else if (cart_dl && ioctl_addr < 27'h7E00) begin ld_ok = 1'b1; ld_sel = 2'd2; ld_addr = ioctl_addr[14:0]; end
    else if (disk_dl && ioctl_addr < 27'h2000) begin ld_ok = 1'b1; ld_sel = 2'd3; ld_addr = ioctl_addr[14:0]; end
end
wire ld_wr = ioctl_wr && ld_ok;
// cinta: la longitud es la ultima direccion escrita + 1 (como en el core de Interact)
reg [17:0] k7_len = 18'd0;
always @(posedge clk_sys) if (k7_dl && ioctl_wr) k7_len <= ioctl_addr[17:0] + 18'd1;

// conectar o quitar la Exelmemoire reinicia la maquina (como en la real)
reg memoire_ant = 1'b0, maquina_ant = 1'b0;
always @(posedge clk_sys) begin memoire_ant <= status[11]; maquina_ant <= status[12]; end
// Unidad de disquetes EXL135 en Auto (O7 = 0): se activa al montar un disquete en A:
// o B: y, si no estaba activa, reinicia para que arranque desde el disco. Sigue
// activa aunque se expulse el disco hasta el siguiente reset (para no romper un
// programa en marcha); al reiniciar sin ningun disco montado se desactiva.
reg [1:0] disco_montado = 2'b00;
reg       unidad_disco = 1'b0, unidad_ant = 1'b0;
always @(posedge clk_sys) begin
    if (img_mounted[0]) disco_montado[0] <= |img_size;
    if (img_mounted[1]) disco_montado[1] <= |img_size;
    if (status[7]) unidad_disco <= 1'b0;
    else if (|disco_montado) unidad_disco <= 1'b1;
    else if (status[0] | buttons[1]) unidad_disco <= 1'b0;
    unidad_ant <= unidad_disco;
end
wire reset = status[0] | buttons[1] | ~pll_locked | (ioctl_download & ~k7_dl) | (status[11] ^ memoire_ant) | (status[12] ^ maquina_ant)
           | (unidad_disco & ~unidad_ant);   // cargar una cinta no reinicia

/////////////////  TECLADO Y MANDOS  ///////////////////////
wire [5:0] canal_kb_ps2, canal_joy_a, canal_joy_b;
exl_ps2 #(.CLK_HZ(29000000)) ps2 (
    .clk(clk_sys), .reset_n(~reset),
    .key_strobe(key_strobe), .key_code(key_code), .key_pressed(key_pressed), .key_extended(key_extended),
    .espanol(~status[16]), .amper(status[12]), .canal(canal_kb_ps2));

// mando: bits de user_io: 0 derecha, 1 izquierda, 2 abajo, 3 arriba, 4 disparo
function [5:0] canal_joy; input [7:0] j;
    casez ({j[4], j[3], j[2], j[1], j[0]})     // disparo arriba abajo izq der
        5'b1????: canal_joy = 6'd6;            // disparo = barra espaciadora
        5'b01001: canal_joy = 6'd33;           // arriba+derecha = O
        5'b00101: canal_joy = 6'd34;           // abajo+derecha = H
        5'b01010: canal_joy = 6'd36;           // arriba+izquierda = T
        5'b00110: canal_joy = 6'd45;           // abajo+izquierda
        5'b01000: canal_joy = 6'd1;
        5'b00001: canal_joy = 6'd2;
        5'b00100: canal_joy = 6'd3;
        5'b00010: canal_joy = 6'd4;
        default:  canal_joy = 6'd63;
    endcase
endfunction
assign canal_joy_a = canal_joy(joy0[7:0]);
assign canal_joy_b = canal_joy(joy1[7:0]);
// el mando 0 va al receptor del teclado (naranja) o al blanco segun la opcion
wire [5:0] canal_kb  = (canal_kb_ps2 != 6'd63) ? canal_kb_ps2 : (status[6] ? canal_joy_b : canal_joy_a);
wire [5:0] canal_j1  = status[6] ? canal_joy_a : canal_joy_b;


/////////////////  EXELMEMOIRE EN LA SD (imagen 2: EXL100.HD2)  ///////////////////////
// Como el CMOS del Aleste: el firmware monta solo /EXL100.HD2. La SD se reparte
// con la disquetera (imagenes 0 y 1).
wire [31:0] fdc_sd_lba, memo_sd_lba;
wire [1:0]  fdc_sd_rd, fdc_sd_wr;
wire [7:0]  fdc_sd_din, memo_sd_din;
wire        memo_sd_rd, memo_sd_wr, memo_activo;
wire        memo_cpu_wr;
wire [13:0] memo_cpu_addr, memo_ram_addr;
wire        memo_ram_rd, memo_ram_wr;
wire [7:0]  memo_ram_din, mram2_q;
reg  [7:0]  memo_ram_q;
reg         memo_ram_ack;
assign sd_lba = memo_activo ? memo_sd_lba : fdc_sd_lba;
assign sd_rd  = {memo_sd_rd, memo_activo ? 2'b00 : fdc_sd_rd};
assign sd_wr  = {memo_sd_wr, memo_activo ? 2'b00 : fdc_sd_wr};
assign sd_din = memo_activo ? memo_sd_din : fdc_sd_din;
exl_memoire_sd #(.CLK_HZ(29_000_000)) memoire_sd (
    .clk(clk_sys), .reset(~pll_locked),
    .img_mounted(img_mounted[2]), .img_size(img_size[31:0]),
    .sd_rd(memo_sd_rd), .sd_wr(memo_sd_wr), .sd_lba(memo_sd_lba), .sd_ack(sd_ack),
    .sd_buff_addr(sd_buff_addr), .sd_dout(sd_dout), .sd_dout_strobe(sd_dout_strobe), .sd_din(memo_sd_din),
    .fdc_quieto(fdc_sd_rd == 2'b00 && fdc_sd_wr == 2'b00), .activo(memo_activo),
    .cpu_wr(memo_cpu_wr), .cpu_addr(memo_cpu_addr),
    .ram_rd(memo_ram_rd), .ram_wr(memo_ram_wr), .ram_addr(memo_ram_addr), .ram_din(memo_ram_din),
    .ram_q(memo_ram_q), .ram_ack(memo_ram_ack), .presente());
`ifndef MEM_EXT_1
// RAM en BRAM: segundo puerto de exl100, dato a los dos ciclos
reg memo_d1;
always @(posedge clk_sys) begin
    memo_d1 <= memo_ram_rd | memo_ram_wr;
    memo_ram_ack <= memo_d1;
    memo_ram_q <= mram2_q;
end
`endif

/////////////////  ROM DE VOZ EN SDRAM  ///////////////////////
wire        vsm_mem_rd, vsm_mem_ack; wire [13:0] vsm_mem_addr; wire [7:0] vsm_mem_q;

/////////////////  RATON E IMPRESORA  ///////////////////////
wire       prn_txd;
`ifdef PUERTO_IMPRESORA
assign PRN_TXD = prn_txd;
wire   prn_cts = PRN_CTS;
`else
wire   prn_cts = 1'b1;          // sin pines: la impresora siempre "lista"
`endif

wire       modem_txd, modem_descolgado;
`ifdef PUERTO_MODEM
assign MODEM_TXD = modem_txd;
assign MODEM_DESCOLGADO = modem_descolgado;
wire   modem_rxd = MODEM_RXD;
wire   modem_dcd = MODEM_DCD;
`else
wire   modem_rxd = 1'b1;        // sin pines: linea en reposo y sin portadora
wire   modem_dcd = 1'b0;
`endif

/////////////////  LA MAQUINA  ///////////////////////

wire        mem_req, mem_we, k7_mem_rd;
wire [18:0] mem_addr;
wire [7:0]  mem_din;
wire [16:0] k7_mem_addr;
wire [7:0]  mem_q, k7_mem_q;
wire        mem_ack, k7_mem_ack;
wire led_disco;
wire signed [13:0] voz;
wire k7_marcha, k7_senal;
wire vr, vg, vb, vhs_n, vvs_n, vhb, vvb, cas_out;
wire [15:0] pc20;
// Mientras se desarrolla, las ROMs y Exelbasic van precargados en la BRAM
// desde roms/ (rutas relativas al directorio del proyecto, poseidon/): el
// core arranca solo, sin SD. Cargar EXL100.ROM o un cartucho por el OSD los
// sustituye. Para publicarlo sin ROMs, dejar estos parametros a "".
exl100 #(.CLK_HZ(29000000),
         .ROM20_INIT("../roms/tms7020_7040.hex"),
         .ROM41_INIT("../roms/tms7041_7042.hex"),
         .CART_INIT("../roms/cartucho.hex"),
         .DISK_INIT("../roms/exeldisk.hex"),
         .CROS_INIT("../roms/cros.hex"),
         .VOZROM_INIT("../roms/vozrom.hex"),
         .SIS_INIT("../roms/sistema_exeltel.hex"),
         .MEM_EXT(MEM_EXT)) maquina (
    .clk(clk_sys), .cen_cpu(cen_cpu), .cen_pix(cen_pix), .reset_n(~reset),
    .ld_wr(ld_wr), .ld_sel(ld_sel), .ld_addr(cros_wr ? {2'b00, cros_addr} : ld_addr), .ld_data(ioctl_dout),
    .memoire_activa(status[11]), .cros_wr(cros_wr), .xt_cartucho(status[17]),
    .vozrom_wr(voz_wr), .vozrom_addr(voz_addr),
    .vsm_mem_rd(vsm_mem_rd), .vsm_mem_addr(vsm_mem_addr), .vsm_mem_q(vsm_mem_q), .vsm_mem_ack(vsm_mem_ack),
    .raton_activo(status[13]), .ps2_raton_stb(raton_stb), .ps2_raton_x(raton_x), .ps2_raton_y(raton_y),
    .ps2_raton_bot({raton_flags[1], raton_flags[0]}), .prn_txd(prn_txd), .prn_cts(prn_cts),
    .modem_txd(modem_txd), .modem_rxd(modem_rxd), .modem_portadora(modem_dcd), .modem_descolgado(modem_descolgado), .modem_vel(status[19:18]),
    .exeltel(status[12]), .xt_wr(xt_wr), .xt_sel(xt_sel), .xt_addr(xt_addr),
    .mem_req(mem_req), .mem_we(mem_we), .mem_addr(mem_addr), .mem_din(mem_din), .mem_q(mem_q), .mem_ack(mem_ack),
    .k7_mem_rd(k7_mem_rd), .k7_mem_addr(k7_mem_addr), .k7_mem_q(k7_mem_q), .k7_mem_ack(k7_mem_ack),
    .canal_kb(canal_kb), .canal_joy1(canal_j1),
    .cas_in(TAPE_IN), .cas_out(cas_out),
    .r(vr), .g(vg), .b(vb), .hsync_n(vhs_n), .vsync_n(vvs_n), .hblank(vhb), .vblank(vvb), .disp_en(),
    .sp_data(), .sp_ws_n(), .sp_rs_n(), .voz(voz), .voz_activa(status[10]),
    .k7_wr(k7_dl && ioctl_wr), .k7_addr(ioctl_addr[16:0]), .k7_data(ioctl_dout), .k7_len(k7_len),
    .k7_play(status[14]), .k7_rewind(status[15]), .k7_marcha(k7_marcha), .k7_senal(k7_senal),
    .memo_cpu_wr(memo_cpu_wr), .memo_cpu_addr(memo_cpu_addr),
    .mram2_addr(memo_ram_addr), .mram2_we(memo_ram_wr), .mram2_din(memo_ram_din), .mram2_q(mram2_q),
    .disco_activo(unidad_disco), .img_mounted(img_mounted[1:0]), .img_size(img_size[31:0]), .img_wp(1'b0),
    .sd_lba(fdc_sd_lba), .sd_rd(fdc_sd_rd), .sd_wr(fdc_sd_wr), .sd_ack(sd_ack & ~memo_activo), .sd_buff_addr(sd_buff_addr),
    .sd_dout(sd_dout), .sd_din(fdc_sd_din), .sd_dout_strobe(sd_dout_strobe & ~memo_activo), .led_disco(led_disco),
    .dbg_pc20(pc20), .dbg_pc41(), .dbg_wx_wr());


/////////////////  SDRAM (MEM_SDRAM)  ///////////////////////
// Espacio de 18 bits de la maquina en el primer MB de la SDRAM:
//   00000-07FFF cartucho, 08000-17FFF EXL135 (12000: bootstrap), 20000-3FFFF cinta
// Puerto B: cargas desde la SD (prioridad) y accesos del 7020 (mem_req, que
// la maquina mantiene hasta mem_ack con la CPU parada). Puerto A: cinta.
`ifdef MEM_EXT_1
// SiDi/Calypso: el dato se recoge un ciclo antes (ver FP-1100). La opcion
// "SDRAM timing: Alternate" del OSD invierte el valor de la placa.
`ifdef SDRAM_ANTES
wire sdram_antes = ~status[9];
`else
wire sdram_antes = status[9];
`endif
wire [12:0] sdram_a;
`ifdef SDRAM_SIN_A12
assign SDRAM_A = sdram_a[11:0];
`else
assign SDRAM_A = sdram_a;
`endif
`ifdef CALYPSO
localparam FAMILIA = "Cyclone 10 LP";
`elsif MIST
localparam FAMILIA = "Cyclone III";
`else
localparam FAMILIA = "Cyclone IV E";
`endif
wire dl_ext = (ld_wr && ld_sel[1]) || (k7_dl && ioctl_wr) || cros_wr || (xt_wr && xt_sel == 2'd2) || voz_wr;   // cartucho, bootstrap, cinta, CROS o sistema
// escrituras de la copia SD -> Exelmemoire: por el mismo camino, cuando no hay carga
reg        memo_w_pend; reg [13:0] memo_w_addr; reg [7:0] memo_w_dato;
wire       aux_ack; wire [7:0] aux_q;
// Ojo: no usar dl_ocupado aqui: incluye dl_wr, que incluye memo_w_go, y eso era un
// bucle combinacional; en la placa dejaba la carga de EXL100.HD2 esperando para
// siempre, con la SD bloqueada para la disquetera.
wire       dl_pendiente;
wire       memo_w_go = memo_w_pend && !dl_pendiente && !dl_ext;   // se decide y se lanza en el mismo ciclo
always @(posedge clk_sys) begin
    memo_ram_ack <= 1'b0;
    if (memo_ram_wr) begin memo_w_pend <= 1'b1; memo_w_addr <= memo_ram_addr; memo_w_dato <= memo_ram_din; end
    else if (memo_w_go) begin memo_w_pend <= 1'b0; memo_ram_ack <= 1'b1; end
    if (aux_ack) begin memo_ram_ack <= 1'b1; memo_ram_q <= aux_q; end
    if (!pll_locked) memo_w_pend <= 1'b0;
end
wire [18:0] dl_dir_ld = voz_wr ? 19'h50000 + {5'd0, voz_addr} :
                        (xt_wr && xt_sel == 2'd2) ? 19'h40000 + {3'b000, xt_addr} :
                     k7_dl ? 19'h20000 + {2'b00, ioctl_addr[16:0]} :
                     cros_wr ? 19'h1C000 + {6'd0, cros_addr} :
                     (ld_sel == 2'd2) ? {4'b0000, ld_addr} : 19'h12000 + {6'd0, ld_addr[12:0]};
exl_mem #(.CLK_HZ(29_000_000), .FAMILIA(FAMILIA)) memoria (
    .clk(clk_sys), .reset(~pll_locked), .antes(sdram_antes),
    .dl_wr(dl_ext | memo_w_go), .dl_dir(dl_ext ? dl_dir_ld : 19'h18000 + {5'd0, memo_w_addr}),
    .dl_dato(dl_ext ? ioctl_dout : memo_w_dato), .dl_ocupado(dl_ocupado), .dl_pendiente(dl_pendiente),
    .vsm_rd(vsm_mem_rd), .vsm_addr(vsm_mem_addr), .vsm_q(vsm_mem_q), .vsm_ack(vsm_mem_ack),
    .aux_rd(memo_ram_rd), .aux_addr(18'h18000 + {4'd0, memo_ram_addr}), .aux_q(aux_q), .aux_ack(aux_ack),
    .mem_req(mem_req), .mem_we(mem_we), .mem_addr(mem_addr), .mem_din(mem_din), .mem_q(mem_q), .mem_ack(mem_ack),
    .k7_rd(k7_mem_rd), .k7_addr(k7_mem_addr), .k7_q(k7_mem_q), .k7_ack(k7_mem_ack),
    .SDRAM_A(sdram_a), .SDRAM_DQ(SDRAM_DQ), .SDRAM_DQML(SDRAM_DQML), .SDRAM_DQMH(SDRAM_DQMH),
    .SDRAM_nWE(SDRAM_nWE), .SDRAM_nCAS(SDRAM_nCAS), .SDRAM_nRAS(SDRAM_nRAS), .SDRAM_nCS(SDRAM_nCS),
    .SDRAM_BA(SDRAM_BA), .SDRAM_CLK(SDRAM_CLK), .SDRAM_CKE(SDRAM_CKE));
`else
assign vsm_mem_ack = 1'b0; assign vsm_mem_q = 8'hFF;
assign mem_ack = 1'b0; assign mem_q = 8'hFF; assign k7_mem_ack = 1'b0; assign k7_mem_q = 8'hFF;
assign dl_ocupado = 1'b0;
`endif

/////////////////  VIDEO  ///////////////////////
mist_video #(
    .COLOR_DEPTH(3),
    .SD_HCNT_WIDTH(10),
    .USE_BLANKS(1'b1),
    .OSD_COLOR(3'b001),
    .OUT_COLOR_DEPTH(VGA_BITS),
    .BIG_OSD(BIG_OSD))
mist_video(
    .clk_sys(clk_sys),
    .SPI_SCK(SPI_SCK),
    .SPI_SS3(SPI_SS3),
    .SPI_DI(SPI_DI),
    .R({3{vr}}), .G({3{vg}}), .B({3{vb}}),
    .HBlank(vhb), .VBlank(vvb),
    .HSync(vhs_n), .VSync(vvs_n),
    .VGA_R(VGA_R), .VGA_G(VGA_G), .VGA_B(VGA_B),
    .VGA_VS(VGA_VS), .VGA_HS(VGA_HS),
    .ce_divider(3'd3),           // punto = clk_sys / 4
    .scandoubler_disable(scandoubler_disable),
    .no_csync(no_csync),
    .scanlines(status[5:4]),
    .ypbpr(ypbpr)
);

/////////////////  AUDIO  ///////////////////////
// mezcla con signo: la voz del TMS5220, la salida de cassette (B3 del 7020,
// que la ROM usa tambien para la musica) y, mas baja, la cinta virtual
wire tape_sound = ~status[8];   // OSD "Tape sound": On por defecto
wire signed [15:0] audio = {voz[13], voz, 1'b0}
                         + (cas_out ? 16'sd6144 : -16'sd6144)
                         + ((tape_sound && k7_marcha) ? (k7_senal ? 16'sd1536 : -16'sd1536) : 16'sd0);
wire [15:0] audio_sin_signo = {~audio[15], audio[14:0]};

`ifdef I2S_AUDIO
i2s i2s (
    .reset(1'b0), .clk(clk_sys), .clk_rate(32'd29_000_000),
    .sclk(I2S_BCK), .lrclk(I2S_LRCK), .sdata(I2S_DATA),
    .left_chan(audio), .right_chan(audio));
`endif
`ifdef DELTASIGMA_AUDIO
dac #(.C_bits(16)) dac_l (.clk_i(clk_sys), .res_n_i(1'b1), .dac_i(audio_sin_signo), .dac_o(AUDIO_L));
assign AUDIO_R = AUDIO_L;
`endif

`ifdef UN_SOLO_LED
assign LED = ~(ioctl_download | led_disco | k7_marcha);
`else
assign LED = {7'd0, ~(ioctl_download | led_disco | k7_marcha)};
`endif

endmodule
