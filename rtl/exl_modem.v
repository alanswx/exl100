//============================================================================
// Exeltel/Amper: el modem interno (hoja 6 del esquema: matriz CF34021
// "TACH06" + ACIA MC68A50 + EEPROM ER5911), visto desde el 7040.
//
// 013B W  indice de registro (bit 0)
// 013A    registro 1 (indice 1): control de la TACH06 (copia en C359):
//           b3 = registro del ACIA (0 control/estado, 1 dato), b1-0 modo,
//           b2 y b4 lineas del modem (b2 se saca como "descolgado"),
//           b5-b7 EEPROM serie (no emulada: devuelve 1)
//         registro 0 (indice 0): el ACIA 6850
// IRQ del ACIA -> INT3 del 7040 (el sistema instala su manejador en C00C).
// Portadora: bit 2 del estado del ACIA y bit 3 del puerto A del 7040.
// Controlador del Amper: tabla de funciones en 5E86 (despachador en 5E5B).
//
// La parte analogica V.23 (1200/75 baudios) no tiene sentido en la FPGA: el
// modem sale como enlace serie TTL a una velocidad fija (8 bits, sin
// paridad, 1 de parada), para un ESP8266/ESP32 que haga de pasarela a un
// servidor Minitel/Videotex, o para un PC. En 7 bits, el bit 7 se envia a 0.
//============================================================================
`default_nettype none

module exl_modem #(
    parameter CLK_HZ = 29000000
) (
    input  wire        clk,
    input  wire        reset,
    input  wire        cen,
    input  wire        activo,         // modo Exeltel
    input  wire [1:0]  vel,            // enlace: 0 1200, 1 4800, 2 9600, 3 19200

    // bus del 7040
    input  wire [15:0] addr,
    input  wire        rd,
    input  wire        wr,
    input  wire [7:0]  din,
    output reg  [7:0]  q,
    output wire        sel,
    output wire        irq_n,
    output wire        dcd_n,          // al puerto A del 7040 (0 = portadora)

    // enlace serie
    output reg         txd,
    input  wire        rxd,
    input  wire        portadora,      // 1 = hay portadora (DCD)
    output wire        descolgado
);

assign sel = activo && (addr == 16'h013A || addr == 16'h013B);

reg        idx;
reg  [7:0] reg1, ctrl, tdr, rdr;
reg        tdr_lleno, rdrf, ovrn;
assign descolgado = reg1[2];
assign dcd_n = ~portadora;

wire reset_maestro = (ctrl[1:0] == 2'b11);
wire siete_bits    = (ctrl[4:2] <= 3'd3);         // 000-011: 7 bits
wire tdre          = !tdr_lleno;
wire irq = !reset_maestro && ((ctrl[7] && (rdrf || ovrn)) || (ctrl[6:5] == 2'b01 && tdre));
assign irq_n = ~(activo && irq);
wire [7:0] estado = {irq, 1'b0, 1'b0, ovrn, 1'b0, ~portadora, tdre, rdrf};

always @(*) begin
    q = 8'hFF;
    if (addr == 16'h013A) begin
        if (idx) q = reg1 | 8'hE0;
        else     q = reg1[3] ? rdr : estado;
    end
end

// division del reloj del enlace (bit entero y 1/2 bit para muestrear)
wire [31:0] div = (vel == 2'd0) ? CLK_HZ / 1200 : (vel == 2'd1) ? CLK_HZ / 4800 :
                  (vel == 2'd2) ? CLK_HZ / 9600 : CLK_HZ / 19200;

// emisor
reg  [9:0]  tx_sh;
reg  [3:0]  tx_n;
reg  [31:0] tx_t;
// receptor
reg  [1:0]  rx_s;
reg  [7:0]  rx_sh;
reg  [3:0]  rx_n;
reg  [31:0] rx_t;
reg         rx_activo;

always @(posedge clk) begin
    rx_s <= {rx_s[0], rxd};

    // acceso de la CPU
    if (cen && sel) begin
        if (wr && addr == 16'h013B) idx <= din[0];
        if (wr && addr == 16'h013A) begin
            if (idx) reg1 <= din;
            else if (!reg1[3]) begin
                ctrl <= din;
                if (din[1:0] == 2'b11) begin tdr_lleno <= 1'b0; rdrf <= 1'b0; ovrn <= 1'b0; end
            end else begin
                tdr <= siete_bits ? {1'b0, din[6:0]} : din; tdr_lleno <= 1'b1;
            end
        end
        if (rd && addr == 16'h013A && !idx && reg1[3]) begin rdrf <= 1'b0; ovrn <= 1'b0; end
    end

    // emisor: el dato pasa al registro de desplazamiento en cuanto esta libre
    if (tx_n == 4'd0) begin
        txd <= 1'b1;
        if (tdr_lleno && !reset_maestro) begin
            tx_sh <= {1'b1, tdr, 1'b0}; tx_n <= 4'd10; tx_t <= 32'd0; tdr_lleno <= 1'b0;
        end
    end else if (tx_t == 32'd0) begin
        txd <= tx_sh[0]; tx_sh <= {1'b1, tx_sh[9:1]}; tx_n <= tx_n - 4'd1; tx_t <= div - 32'd1;
    end else tx_t <= tx_t - 32'd1;

    // receptor: start en el flanco de bajada, muestras a mitad de bit
    if (!rx_activo) begin
        if (rx_s == 2'b10) begin rx_activo <= 1'b1; rx_t <= div + div / 2; rx_n <= 4'd0; end
    end else if (rx_t != 32'd0) rx_t <= rx_t - 32'd1;
    else if (rx_n < 4'd8) begin
        rx_sh <= {rx_s[1], rx_sh[7:1]}; rx_n <= rx_n + 4'd1; rx_t <= div - 32'd1;
    end else begin
        rx_activo <= 1'b0;                         // bit de parada
        if (rx_s[1] && !reset_maestro) begin
            if (rdrf) ovrn <= 1'b1;
            rdr <= siete_bits ? {1'b0, rx_sh[6:0]} : rx_sh; rdrf <= 1'b1;
        end
    end

    if (reset) begin
        idx <= 1'b0; reg1 <= 8'h03; ctrl <= 8'h03; tdr <= 8'h00; rdr <= 8'h00;
        tdr_lleno <= 1'b0; rdrf <= 1'b0; ovrn <= 1'b0;
        txd <= 1'b1; tx_n <= 4'd0; tx_t <= 32'd0; rx_activo <= 1'b0; rx_s <= 2'b11;
    end
end

endmodule
