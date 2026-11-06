//============================================================================
// Emisor de mando a distancia MC14497 (teclado y joysticks del EXL 100)
//
// Sustituye al teclado infrarrojo: genera en ir_n la salida que daria el
// detector de tono NE567 del receptor (0 = portadora presente) a partir de
// un canal de 0 a 62. Trama MC14497 (tiempos del datasheet, como en MAME):
//
//   AGC:    pulso 540 us + silencio 2840 us
//   start:  pulso 540 us + silencio 590 us
//   6 bits, LSB primero, bifase: '1' = pulso 590 us, silencio 540 us
//                                '0' = silencio 590 us, pulso 540 us
//
// Mientras la tecla sigue pulsada la trama se repite cada 90 ms; al soltar
// se envia el canal 62 (3 ms despues). El MC14497 solo transmite una tecla
// a la vez.
//
//   canal     0-61 = tecla pulsada, 63 = ninguna
//   ir_n      a INT1 (teclado y mando naranja) o INT3 (mando blanco) del 7041
//============================================================================
`default_nettype none

module exl_ir_tx #(
    parameter CLK_HZ = 29000000
) (
    input  wire       clk,
    input  wire       reset_n,
    input  wire [15:0] us_pulso,    // rafaga de portadora (540 us en el MC14497)
    input  wire [15:0] us_gap,      // silencio que completa el medio bit (590 us)
    input  wire        start_uno,   // polaridad del bit de start (patilla FK2 del MC14497)
    input  wire [5:0] canal,          // 63 = sin tecla
    output reg        ir_n
);

localparam [31:0] T_MS = CLK_HZ / 1000;
wire [47:0] t540_l = us_pulso * CLK_HZ, t590_l = us_gap * CLK_HZ;   // sin truncar CLK_HZ/1e6
wire [31:0] T540 = t540_l / 1000000, T590 = t590_l / 1000000;
localparam [31:0] T2840 = 2840 * T_MS / 1000,
                  T3MS = 3 * T_MS, T90MS = 90 * T_MS,
                  T20MS = 60 * T_MS;   // silencio tras el canal 62: el 7041 necesita ~30 ms
                                          // para dar la tecla por soltada (MAME usa 20 ms)

localparam [3:0] S_IDLE=4'd0, S_AGC1=4'd1, S_AGC2=4'd2, S_ST1=4'd3, S_ST2=4'd4,
                 S_B1=4'd5, S_B2=4'd6, S_FIN=4'd7, S_ESPERA=4'd8;
reg [3:0]  s;
reg [31:0] t;
reg [5:0]  tx;          // canal en curso
reg [2:0]  nbit;
reg        soltando;    // enviando el 62

wire tecla = (canal != 6'd63);
wire bit_act = tx[nbit];

always @(posedge clk) begin
    if (!reset_n) begin
        s <= S_IDLE; t <= 32'd0; ir_n <= 1'b1; tx <= 6'd0; nbit <= 3'd0; soltando <= 1'b0;
    end else begin
        if (t != 32'd0) begin
            t <= t - 32'd1;
            // tecla soltada durante la espera de repeticion: canal 62 enseguida
            if (s == S_ESPERA && !soltando && !tecla && t > T3MS) t <= T3MS;
        end else case (s)
            S_IDLE: if (tecla) begin tx <= canal; soltando <= 1'b0; s <= S_AGC1; end
            S_AGC1: begin ir_n <= 1'b0; t <= T540;  s <= S_AGC2; end
            S_AGC2: begin ir_n <= 1'b1; t <= T2840; s <= S_ST1; end
            S_ST1:  begin ir_n <= ~start_uno; t <= start_uno ? T540 : T590; s <= S_ST2; end
            S_ST2:  begin ir_n <= start_uno;  t <= start_uno ? T590 : T540; s <= S_B1; nbit <= 3'd0; end
            // bifase: '1' = rafaga (T540) y silencio (T590); '0' = silencio y rafaga
            S_B1:   begin ir_n <= ~bit_act; t <= bit_act ? T540 : T590; s <= S_B2; end
            S_B2:   begin ir_n <= bit_act;  t <= bit_act ? T590 : T540; s <= (nbit == 3'd5) ? S_FIN : S_B1; nbit <= nbit + 3'd1; end
            S_FIN: begin
                ir_n <= 1'b1;
                if (soltando) begin t <= T20MS; s <= S_ESPERA; end
                else if (tecla) begin t <= T90MS; s <= S_ESPERA; end       // repetir
                else begin tx <= 6'd62; soltando <= 1'b1; t <= T3MS; s <= S_AGC1; end
            end
            S_ESPERA: begin
                if (soltando) s <= S_IDLE;
                else if (!tecla) begin tx <= 6'd62; soltando <= 1'b1; s <= S_AGC1; end
                else begin tx <= canal; s <= S_AGC1; end
            end
            default: s <= S_IDLE;
        endcase
    end
end

endmodule
