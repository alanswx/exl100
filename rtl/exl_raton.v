//============================================================================
// Exelmouse: un raton de MSX (Neos, MB88201) en el EXL 100 / Exeltel.
// El raton PS/2 de la placa (user_io) hace de raton MSX: cada cambio de la
// linea STROBE presenta el siguiente nibble: X alto, X bajo, Y alto, Y bajo.
// Si pasa mas de 1,5 ms sin cambios, el siguiente empieza de nuevo por X alto
// y toma los desplazamientos acumulados (convenio MSX: X positivo = izquierda,
// Y positivo = arriba; se recortan a -128..127 y lo que sobra queda para la
// siguiente lectura). Los botones van aparte (activos a nivel alto aqui).
//============================================================================
`default_nettype none

module exl_raton #(
    parameter CLK_HZ = 29000000
) (
    input  wire        clk,
    input  wire        reset,
    // raton PS/2 (user_io)
    input  wire        ps2_strobe,      // un pulso por paquete
    input  wire [8:0]  ps2_x,           // con signo, derecha positivo
    input  wire [8:0]  ps2_y,           // con signo, arriba positivo
    input  wire [1:0]  ps2_botones,     // {derecho, izquierdo}
    // lado del ordenador
    input  wire        strobe,
    output reg  [3:0]  nibble,
    output wire [1:0]  botones
);

localparam [31:0] T_REPOSO = CLK_HZ / 1000 * 3 / 2;   // 1,5 ms

reg  signed [11:0] acc_x, acc_y;
reg  signed [7:0]  lx, ly;
reg  [1:0]  idx;
reg  [31:0] reposo;
reg         strobe_d;
assign botones = ps2_botones;

function signed [7:0] recorta; input signed [11:0] v;
    recorta = (v > 12'sd127) ? 8'sd127 : (v < -12'sd128) ? -8'sd128 : v[7:0];
endfunction

wire signed [11:0] nx = -{{3{ps2_x[8]}}, ps2_x};      // MSX: izquierda positivo
wire signed [11:0] ny =  {{3{ps2_y[8]}}, ps2_y};
wire signed [7:0]  rx = recorta(acc_x), ry = recorta(acc_y);

always @(posedge clk) begin
    strobe_d <= strobe;
    if (reposo != T_REPOSO) reposo <= reposo + 32'd1;
    if (ps2_strobe) begin acc_x <= acc_x + nx; acc_y <= acc_y + ny; end
    if (strobe != strobe_d) begin
        reposo <= 32'd0;
        if (reposo == T_REPOSO) begin
            // nueva lectura: se toman los desplazamientos
            lx <= rx; ly <= ry;
            acc_x <= (ps2_strobe ? acc_x + nx : acc_x) - {{4{rx[7]}}, rx};
            acc_y <= (ps2_strobe ? acc_y + ny : acc_y) - {{4{ry[7]}}, ry};
            idx <= 2'd0;
            nibble <= rx[7:4];
        end else begin
            idx <= idx + 2'd1;
            case (idx + 2'd1)
                2'd1: nibble <= lx[3:0];
                2'd2: nibble <= ly[7:4];
                2'd3: nibble <= ly[3:0];
                default: nibble <= lx[7:4];
            endcase
        end
    end
    if (reset) begin acc_x <= 12'sd0; acc_y <= 12'sd0; idx <= 2'd0; nibble <= 4'd0; reposo <= T_REPOSO; lx <= 8'sd0; ly <= 8'sd0; end
end

endmodule
