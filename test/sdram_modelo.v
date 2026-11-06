// Modelo de SDRAM (16 bits, CAS 2) para simulacion: ACT/READ/WRITE con
// mascaras de byte; solo el primer MB. Sincrono con SDRAM_CLK.
module sdram_modelo (
    input wire clk, input wire cke, input wire ncs, input wire nras, input wire ncas, input wire nwe,
    input wire [1:0] ba, input wire [12:0] a, inout wire [15:0] dq, input wire dqml, input wire dqmh
);
reg [15:0] mem [0:524287];
reg [8:0]  fila [0:3];
reg [15:0] dq_r; reg drive = 0;
reg [1:0]  rd_pipe = 0; reg [18:0] rd_dir0, rd_dir1;
assign dq = drive ? dq_r : 16'hzzzz;
wire [3:0] cmd = {ncs, nras, ncas, nwe};
wire [18:0] dir = {ba, fila[ba], a[7:0]};
integer i;
initial for (i = 0; i < 524288; i = i + 1) mem[i] = 16'h0000;
always @(posedge clk) begin
    drive <= 1'b0;
    rd_pipe <= {rd_pipe[0], 1'b0}; rd_dir1 <= rd_dir0;
    if (rd_pipe[1]) begin drive <= 1'b1; dq_r <= mem[rd_dir1]; end
    if (cke) case (cmd)
        4'b0011: fila[ba] <= a[8:0];                       // ACTIVE
        4'b0101: begin rd_pipe[0] <= 1'b1; rd_dir0 <= dir; end   // READ
        4'b0100: begin                                       // WRITE
            if (!dqml) mem[dir][7:0]  <= dq[7:0];
            if (!dqmh) mem[dir][15:8] <= dq[15:8];
        end
        default: ;
    endcase
end
endmodule
