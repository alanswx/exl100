`timescale 1ns/1ps
module tb_modem;
reg clk = 0; always #5 clk = ~clk;
reg reset = 1, rd = 0, wr = 0; reg [15:0] addr = 0; reg [7:0] din = 0;
wire [7:0] q; wire sel, irq_n, dcd_n, txd, desc;
exl_modem #(.CLK_HZ(1920000)) m (.clk(clk), .reset(reset), .cen(1'b1), .activo(1'b1), .vel(2'd3),
    .addr(addr), .rd(rd), .wr(wr), .din(din), .q(q), .sel(sel), .irq_n(irq_n), .dcd_n(dcd_n),
    .txd(txd), .rxd(txd), .portadora(1'b1), .descolgado(desc));
task escr(input [15:0] a, input [7:0] d); begin @(posedge clk) begin addr <= a; din <= d; wr <= 1; end @(posedge clk) wr <= 0; end endtask
task lee(input [15:0] a, output [7:0] d); begin @(posedge clk) begin addr <= a; rd <= 1; end #1 d = q; @(posedge clk) rd <= 0; end endtask
reg [7:0] v;
initial begin
    repeat (3) @(posedge clk); reset = 0;
    escr(16'h013B, 1); escr(16'h013A, 8'h03);     // registro 1: ACIA en control
    escr(16'h013B, 0); escr(16'h013A, 8'h03);     // reset maestro
    escr(16'h013A, 8'h95);                        // 8N1, interrupcion de recepcion
    lee(16'h013A, v); $display("estado tras configurar: %02X (TDRE=1 esperado, DCD=0 con portadora)", v);
    escr(16'h013B, 1); escr(16'h013A, 8'h0F);     // registro 1: ACIA en dato, b2 = descolgado
    escr(16'h013B, 0); escr(16'h013A, "A");       // enviar 'A'
    $display("descolgado = %b (esperado 1)", desc);
    repeat (1300) @(posedge clk);                 // ~10 bits a 100 ciclos
    $display("irq_n = %b (esperado 0)", irq_n);
    escr(16'h013B, 1); escr(16'h013A, 8'h07);     // ACIA en control/estado
    escr(16'h013B, 0); lee(16'h013A, v); $display("estado: %02X (RDRF=1, IRQ=1 esperados)", v);
    escr(16'h013B, 1); escr(16'h013A, 8'h0F); escr(16'h013B, 0);
    lee(16'h013A, v); $display("dato recibido: %02X '%c' (esperado 41 'A')", v, v);
    @(posedge clk); $display("irq_n tras leer = %b (esperado 1)", irq_n);
    $finish;
end
endmodule
