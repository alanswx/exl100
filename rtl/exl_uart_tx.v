//============================================================================
// Puerto serie del 7041 hacia la impresora: saca bit a bit (8N1, nivel TTL,
// reposo en 1) cada byte que el 7041 escribe en su TXBUF, y le dice que esta
// ocupado mientras tanto (bit TX listo de su SSTAT).
// Velocidad: la del timer 3 del 7041 en modo asincrono, segun el Data Manual
// (70x2): baudios = fosc / (64 x (PR+1) x (TR+1)), PR = preescala (SCTL1 b4-0),
// TR = T3DATA. En ciclos de estado (fosc/2): 32 x (PR+1) x (TR+1) por bit.
//============================================================================
`default_nettype none

module exl_uart_tx (
    input  wire       clk,
    input  wire       cen,             // ciclo de estado del 7041
    input  wire       reset,
    input  wire       stb,             // byte escrito en TXBUF
    input  wire [7:0] dato,
    input  wire [7:0] t3_data,
    input  wire [4:0] t3_pre,
    output reg        txd,
    output wire       ocupado
);

reg  [9:0]  sh;          // start + 8 datos + stop
reg  [3:0]  nbits;
reg  [19:0] t;
wire [19:0] t_bit = ({15'd0, t3_pre} + 20'd1) * ({12'd0, t3_data} + 20'd1) * 20'd32;
assign ocupado = (nbits != 4'd0);

always @(posedge clk) begin
    if (stb && !ocupado) begin
        sh <= {1'b1, dato, 1'b0}; nbits <= 4'd11; t <= 20'd0;   // 10 bits + fin del de parada
    end else if (cen && ocupado) begin
        if (t == 18'd0) begin
            txd <= sh[0]; sh <= {1'b1, sh[9:1]}; nbits <= nbits - 4'd1; t <= t_bit - 20'd1;
        end else t <= t - 20'd1;
    end
    if (reset) begin txd <= 1'b1; nbits <= 4'd0; sh <= 10'h3FF; t <= 20'd0; end
end

endmodule
