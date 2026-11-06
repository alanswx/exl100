`timescale 1ns/1ns
module tb_perif;
reg clk = 0, cen = 0, reset_n = 0;
always #10 clk = ~clk;
always @(posedge clk) cen <= ~cen;
reg [7:0] rom [0:2047];
reg [7:0] mem [0:65535];
reg int1_n = 1;
integer i, t, ult2, ncen;

// instancia 70x0 (flanco y nivel) y 70x2 (solo flanco), misma ROM
wire [15:0] addr0; wire [7:0] dout0; wire rd0, wr0; reg [7:0] din0;
wire [7:0] pb0, pc0; wire fin0; wire [15:0] pc0_;
tms7000 #(.FAMILIA_X2(0), .ROM_BITS(11)) d0 (.clk(clk), .cen(cen), .reset_n(reset_n),
    .addr(addr0), .din(din0), .dout(dout0), .rd(rd0), .wr(wr0), .rdy(1'b1),
    .pa_in(8'hFF), .pa_out(), .pa_ddr(), .pb_out(pb0), .pc_in(8'h3C), .pc_out(pc0), .pc_ddr(),
    .pd_in(8'hFF), .pd_out(), .pd_ddr(), .int1_n(int1_n), .int3_n(1'b1),
    .ser_tx_data(), .ser_tx_stb(), .ser_rx_data(8'h00), .ser_rx_stb(1'b0),
    .rom_wr(1'b0), .rom_wr_addr(11'd0), .rom_wr_data(8'h00),
    .dbg_fin(fin0), .dbg_pc(pc0_), .dbg_a(), .dbg_b(), .dbg_sp(), .dbg_st(), .dbg_op(), .idle());
wire [15:0] addr1; wire [7:0] dout1; wire rd1, wr1; reg [7:0] din1;
wire fin1; wire [15:0] pc1_;
tms7000 #(.FAMILIA_X2(1), .ROM_BITS(12)) d1 (.clk(clk), .cen(cen), .reset_n(reset_n),
    .addr(addr1), .din(din1), .dout(dout1), .rd(rd1), .wr(wr1), .rdy(1'b1),
    .pa_in(8'hFF), .pa_out(), .pa_ddr(), .pb_out(), .pc_in(8'h3C), .pc_out(), .pc_ddr(),
    .pd_in(8'hFF), .pd_out(), .pd_ddr(), .int1_n(int1_n), .int3_n(1'b1),
    .ser_tx_data(), .ser_tx_stb(), .ser_rx_data(8'h00), .ser_rx_stb(1'b0),
    .rom_wr(1'b0), .rom_wr_addr(12'd0), .rom_wr_data(8'h00),
    .dbg_fin(fin1), .dbg_pc(pc1_), .dbg_a(), .dbg_b(), .dbg_sp(), .dbg_st(), .dbg_op(), .idle());
always @(posedge clk) begin
    if (rd0) din0 <= mem[addr0]; if (cen && wr0) mem[addr0] <= dout0;
    if (rd1) din1 <= mem[addr1]; if (cen && wr1) mem[addr1] <= dout1;
end
always @(posedge clk) if (cen) ncen <= ncen + 1;
// intervalo entre entradas en la ISR de INT2 del 70x0
always @(posedge clk) if (fin0 && pc0_ == 16'hF900) begin
    if (ult2 != 0) $display("70x0 INT2: %0d ciclos desde la anterior", ncen - ult2);
    ult2 = ncen;
end
initial begin
    ncen = 0; ult2 = 0;
    $readmemh("build/perif.hex", rom);
    for (i = 0; i < 2048; i = i + 1) begin d0.rom[i] = rom[i]; d1.rom[2048 + i] = rom[i]; end
    #100 reset_n = 1;
    #20000;
    $display("puertos: pb=%02X pc=%02X R12=%02X (esperado 35) R13=%02X (esperado 5A) mem[C123]=%02X",
             pb0, pc0, d0.ram[12], d0.ram[13], mem[16'hC123]);
    $display("timer: 70x0 R10=%0d  70x2 R10=%0d  (periodo esperado 80 ciclos)", d0.ram[10], d1.ram[10]);
    // INT1: tres pulsos cortos
    repeat (3) begin int1_n = 0; #200; int1_n = 1; #8000; end
    $display("INT1 pulsos: 70x0 R11=%0d  70x2 R11=%0d  (esperado 3 y 3)", d0.ram[11], d1.ram[11]);
    // INT1 mantenido a nivel bajo: el 70x0 reinterrumpe, el 70x2 solo una vez
    int1_n = 0; #20000; int1_n = 1; #1000;
    $display("INT1 nivel: 70x0 R11=%0d (muchas)  70x2 R11=%0d (esperado 4)", d0.ram[11], d1.ram[11]);
    $finish;
end
endmodule
