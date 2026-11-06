`timescale 1ns/1ps
module tb_ps2;
reg clk = 0; always #5 clk = ~clk;
reg rst_n = 0, stb = 0, pr = 0, ext = 0, amper = 1; reg [7:0] code = 0;
wire [5:0] canal;
exl_ps2 #(.CLK_HZ(1000)) k (.clk(clk), .reset_n(rst_n), .key_strobe(stb), .key_code(code), .key_pressed(pr),
    .key_extended(ext), .espanol(1'b1), .amper(amper), .canal(canal));
reg [5:0] ant = 63;
always @(posedge clk) if (canal != ant) begin ant <= canal; if (canal != 63) $write("%0d ", canal); end
task tecla(input [7:0] c, input e); begin
    @(posedge clk) begin code <= c; ext <= e; pr <= 1; stb <= 1; end @(posedge clk) stb <= 0;
    repeat (300) @(posedge clk);
    @(posedge clk) begin pr <= 0; stb <= 1; end @(posedge clk) stb <= 0;
    repeat (50) @(posedge clk);
end endtask
task mod(input [7:0] c, input e, input p); begin
    @(posedge clk) begin code <= c; ext <= e; pr <= p; stb <= 1; end @(posedge clk) stb <= 0;
end endtask
initial begin
    repeat (5) @(posedge clk); rst_n = 1;
    $write("'1'        -> "); tecla(8'h16,0); $display("  (esperado 20)");
    $write("SHIFT+'1'  -> "); mod(8'h12,0,1); tecla(8'h16,0); mod(8'h12,0,0); $display("  (esperado 32 22: !)");
    $write("','        -> "); tecla(8'h41,0); $display("  (esperado 32 14)");
    $write("'.'        -> "); tecla(8'h49,0); $display("  (esperado 27)");
    $write("'-'        -> "); tecla(8'h4A,0); $display("  (esperado 32 7)");
    $write("'a'        -> "); tecla(8'h1C,0); $display("  (esperado 24)");
    $write("SHIFT+'a'  -> "); mod(8'h12,0,1); tecla(8'h1C,0); mod(8'h12,0,0); $display("  (esperado 32 24)");
    $write("'n~'       -> "); tecla(8'h4C,0); $display("  (esperado 8 7)");
    $write("acento+'e' -> "); tecla(8'h52,0); tecla(8'h24,0); $display("  (esperado 32 28: e')");
    $write("acento+'a' -> "); tecla(8'h52,0); tecla(8'h1C,0); $display("  (esperado 8 27: a')");
    $write("AltGr+'2'  -> "); mod(8'h11,1,1); tecla(8'h1E,0); mod(8'h11,1,0); $display("  (esperado 32 61: @)");
    $write("BloqMayus  -> "); tecla(8'h58,0); $display("  (esperado 9)");
    $write("'1' con LOCK -> "); tecla(8'h16,0); $display("  (esperado 32 20)");
    $write("',' con LOCK -> "); tecla(8'h41,0); $display("  (esperado 14)");
    amper = 0;
    $write("'n~' en EXL 100 -> "); tecla(8'h4C,0); $display("  (esperado nada)");
    $finish;
end
endmodule
