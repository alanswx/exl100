//============================================================================
// EXL135 / Exeldisk: unidad de disquetes del Exelvision EXL 100
//
// Deducido del desensamblado del bootstrap (ROM v1.2-2.0, 8K):
//
//   ROM 8K       8000-87FF  offset 0000   (firma AA en 8000: la ROM del 7020
//                C800-CFFF  offset 0800    arranca en 8001 si no hay cartucho)
//                9000-9FFF  offset 1000
//   RAM 32K      0200-7FFF  pagina RAM   (la ranura de cartucho del EXL135
//                                         comparte el espacio: pagina cartucho)
//   RAM 8K       D000-EFFF  salvo con el bit 5 del latch, que la oculta para
//                                         dejar ver la ROM de la Exelmemoire
//
//   P64 (0140) escritura: latch de control (copia del DOS en C0C9)
//       bits 1:0  registro del WD1770 (A1 A0)
//       bit  2    unidad A          bit 3  unidad B
//       bit  4    con Exelmemoire: apaga la ROM de arranque en 8000-9FFF
//       bit  5    oculta la RAM D000-EFFF (ROM CROS de la Exelmemoire)
//       bit  6    junto con B2 del 7020: pagina de 0200-7FFF
//       bit  7    cara
//   P64 (0140) lectura: bit 3 = INTRQ
//   P65 (0141) escritura: al registro del WD elegido en el latch
//   P66 (0142) lectura: lanza la lectura del registro del WD (se guarda)
//   P67 (0143) lectura: devuelve el byte guardado
//   DRQ -> bit A1 del 7020 (BTJZP %>02,P4)
//
// Paginacion de 0200-7FFF: {bit 6, B2} = 00 RAM, otra cosa cartucho (el
// cartucho del core hace de ranura del EXL135).
//============================================================================
`default_nettype none

module exl135 #(
    parameter CLK_HZ   = 29000000,
    parameter ROM_INIT = "",
    parameter MEM_EXT  = 0          // 1: ROM y RAM en memoria externa (SDRAM)
) (
    input  wire        clk,
    input  wire        cen_cpu,
    input  wire        reset_n,
    input  wire        activo,         // 0 = no conectado (todo transparente)
    input  wire        memoire,        // hay Exelmemoire: el bit 4 del latch apaga la ROM en 8000-9FFF

    // bus del 7020
    input  wire [15:0] addr,
    input  wire [7:0]  dout,           // dato que escribe la CPU
    input  wire        rd,
    input  wire        wr,
    input  wire        pb2,            // B2 del 7020
    output reg  [7:0]  q,              // dato hacia la CPU
    output reg         sel,            // 1 = el EXL135 responde a esta direccion
    output wire        cart_visible,   // 0200-7FFF muestra el cartucho
    output wire        drq,

    // carga de la ROM de arranque
    input  wire        rom_wr,
    input  wire [12:0] rom_wr_addr,
    input  wire [7:0]  rom_wr_data,

    // imagenes de disco (user_io)
    input  wire [1:0]  img_mounted,
    input  wire [31:0] img_size,
    input  wire        img_wp,
    output wire [31:0] sd_lba,
    output wire [1:0]  sd_rd,
    output wire [1:0]  sd_wr,
    input  wire        sd_ack,
    input  wire [8:0]  sd_buff_addr,
    input  wire [7:0]  sd_dout,
    output wire [7:0]  sd_din,
    input  wire        sd_dout_strobe,

    output wire        led,            // actividad de disco

    // memoria externa (MEM_EXT=1): la direccion es relativa a la zona del
    // EXL135 (0000-7FFF RAM baja, 8000-9FFF RAM D000, A000-BFFF ROM)
    output wire        ext_hit,
    output wire [15:0] ext_addr,
    input  wire [7:0]  ext_q
);

//----------------------------------------------------------------------------
// Latch y decodificacion
//----------------------------------------------------------------------------
reg [7:0] latch;
reg [7:0] wd_guardado;

wire es_p64 = (addr == 16'h0140), es_p65 = (addr == 16'h0141);
wire es_p66 = (addr == 16'h0142), es_p67 = (addr == 16'h0143);
// Con la Exelmemoire conectada, el bit 4 del latch (lo pone el bootstrap
// antes de lanzar el sistema) deja libres 8000-87FF y 9000-9FFF para su RAM.
wire rom_baja_off = memoire && latch[4];
wire es_rom = (!rom_baja_off && ((addr[15:11] == 5'b10000) || (addr[15:12] == 4'h9))) || (addr[15:11] == 5'b11001);
wire [12:0] rom_a = (addr[15:12] == 4'h9) ? {1'b1, addr[11:0]} :
                    (addr[15:11] == 5'b11001) ? {2'b01, addr[10:0]} : {2'b00, addr[10:0]};
wire es_ram_baja = (addr >= 16'h0200) && (addr < 16'h8000);
wire pagina_ram  = !latch[6] && !pb2;
wire es_ram_dos  = !latch[5] && (addr >= 16'hD000) && (addr < 16'hF000);

assign cart_visible = !activo || !pagina_ram;

//----------------------------------------------------------------------------
// Memorias
//----------------------------------------------------------------------------
reg [7:0] rom [0:8191];
initial if (ROM_INIT != "") $readmemh(ROM_INIT, rom);
reg [7:0] ram  [0:32767];
reg [7:0] ramd [0:8191];
reg [7:0] rom_q, ram_q, ramd_q;
wire [14:0] ram_a  = addr[14:0];
wire [12:0] ramd_a = addr[12:0] - 13'h1000;   // D000 -> 0

always @(posedge clk) begin
    if (rom_wr) rom[rom_wr_addr] <= rom_wr_data;
    rom_q  <= rom[rom_a];
    ram_q  <= ram[ram_a];
    ramd_q <= ramd[ramd_a];
    if (MEM_EXT == 0 && cen_cpu && wr && activo && es_ram_baja && pagina_ram) ram[ram_a] <= dout;
    if (MEM_EXT == 0 && cen_cpu && wr && activo && es_ram_dos) ramd[ramd_a] <= dout;
end

//----------------------------------------------------------------------------
// WD1770
//----------------------------------------------------------------------------
reg        fdc_sel, fdc_rw;
reg  [7:0] fdc_din;
wire [7:0] fdc_dout;
wire       fdc_irq, fdc_drq;

// reloj de 8 MHz para el fdc (acumulador de fase)
reg [15:0] acc8;
reg        cen8;
localparam [16:0] INC8 = (64'd8000000 * 65536) / CLK_HZ;   // 8 MHz / CLK_HZ en 1/65536
always @(posedge clk) {cen8, acc8} <= {1'b0, acc8} + INC8;

always @(posedge clk) begin
    fdc_sel <= 1'b0;
    if (cen_cpu && activo) begin
        if (wr && es_p65) begin fdc_sel <= 1'b1; fdc_rw <= 1'b0; fdc_din <= dout; end
        if (rd && es_p66) begin fdc_sel <= 1'b1; fdc_rw <= 1'b1; end
        if (wr && es_p64) latch <= dout;
    end
    if (fdc_sel && fdc_rw) wd_guardado <= fdc_dout;
    if (!reset_n) begin latch <= 8'h00; wd_guardado <= 8'h00; fdc_rw <= 1'b1; fdc_din <= 8'h00; end
end

fdc1772 #(.CLK_EN(16'd8000), .FD_NUM(2), .MODEL(0), .EXT_MOTOR(1'b0)) fdc (
    .clkcpu(clk), .clk8m_en(cen8),
    .floppy_drive({~latch[3], ~latch[2]}), .floppy_side(~latch[7]), .floppy_reset(reset_n),
    .floppy_step(), .floppy_motor(1'b0), .floppy_ready(),
    .irq(fdc_irq), .drq(fdc_drq),
    .cpu_addr(latch[1:0]), .cpu_sel(fdc_sel), .cpu_rw(fdc_rw), .cpu_din(fdc_din), .cpu_dout(fdc_dout),
    .img_type(3'd7), .img_mounted(img_mounted), .img_wp({img_wp, img_wp}), .img_ds(1'b1), .img_size(img_size),
    .sd_lba(sd_lba), .sd_rd(sd_rd), .sd_wr(sd_wr), .sd_ack(sd_ack), .sd_buff_addr(sd_buff_addr),
    .sd_dout(sd_dout), .sd_din(sd_din), .sd_dout_strobe(sd_dout_strobe));

assign drq = activo & fdc_drq;
assign led = activo & (latch[2] | latch[3]);

//----------------------------------------------------------------------------
// Respuesta en el bus
//----------------------------------------------------------------------------
always @(*) begin
    sel = 1'b0; q = 8'hFF;
    if (activo) begin
        if (es_p64)      begin sel = 1'b1; q = {4'b0000, fdc_irq, 3'b000}; end
        else if (es_p66 || es_p67) begin sel = 1'b1; q = es_p67 ? wd_guardado : fdc_dout; end
        else if (es_rom) begin sel = 1'b1; q = (MEM_EXT != 0) ? ext_q : rom_q; end
        else if (es_ram_dos) begin sel = 1'b1; q = (MEM_EXT != 0) ? ext_q : ramd_q; end
        else if (es_ram_baja && pagina_ram) begin sel = 1'b1; q = (MEM_EXT != 0) ? ext_q : ram_q; end
    end
end

// memoria externa
assign ext_hit  = activo && ((es_rom && !wr) || es_ram_dos || (es_ram_baja && pagina_ram)) &&   // la ROM no se escribe
                  !(es_p64 || es_p65 || es_p66 || es_p67);
assign ext_addr = es_rom ? {3'b101, rom_a} : es_ram_dos ? {3'b100, ramd_a} : {1'b0, ram_a};

endmodule
