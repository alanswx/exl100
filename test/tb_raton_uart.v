`timescale 1ns/1ps
module tb_ut;
reg clk = 0; always #17 clk = ~clk;          // ~29 MHz
reg reset = 1, stb = 0, strobe = 0; reg [8:0] x = 0, y = 0;
wire [3:0] nib; wire [1:0] bot;
exl_raton #(.CLK_HZ(29000000)) r (.clk(clk), .reset(reset), .ps2_strobe(stb), .ps2_x(x), .ps2_y(y), .ps2_botones(2'b01),
    .strobe(strobe), .nibble(nib), .botones(bot));
reg cen = 0; integer c = 0; always @(posedge clk) begin c <= (c == 11) ? 0 : c + 1; cen <= (c == 11); end
reg tstb = 0; wire txd, ocup;
exl_uart_tx u (.clk(clk), .cen(cen), .reset(reset), .stb(tstb), .dato(8'h55), .t3_data(8'd0), .t3_pre(5'd0), .txd(txd), .ocupado(ocup));
integer k; time t0;
initial begin
    #1000 reset = 0;
    @(posedge clk) begin x <= 9'd5; y <= 9'd3; stb <= 1; end
    @(posedge clk) stb <= 0;
    #2000000;                                       // 2 ms de reposo
    for (k = 0; k < 4; k = k + 1) begin
        strobe = ~strobe; #20000; $write("%h ", nib);
    end
    $display(" <- nibbles (esperado: f b 0 3), botones=%b", bot);
    @(posedge clk) tstb <= 1; @(posedge clk) tstb <= 0; t0 = $time;
    for (k = 0; k < 10; k = k + 1) begin #(32*12*34); $write("%b", txd); end
    wait (!ocup); $display("  <- bits de 0x55 a mitad de cada bit (esperado 0101010101); trama de %0d us", ($time - t0)/1000);
    $finish;
end
endmodule
