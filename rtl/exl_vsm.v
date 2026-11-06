//============================================================================
// Exeltel: la ROM de voz (TMS6100, 16K) y su reproductor.
//
// La ROM (cm62312.bin) empieza con una cabecera de 2 bytes y una tabla de
// direcciones de frases (little-endian): la frase n esta en la direccion de
// la entrada n. Sus datos son LPC en el mismo orden de bits que el modo Speak
// External del TMS5220, asi que el reproductor se la da al sintetizador por
// su bus de datos (60 + datos) hasta la trama de parada: el mismo resultado
// que la lectura por la TMS6100 en la maquina real, sin tener que emular la
// interfaz serie del VSM en el VHDL.
//
// Puertos de la CPU de E/S (TMS7042, firmware de hacer_7042.py):
//   0120 W direccion / numero de frase, byte alto   0121 W byte bajo
//   0122 W orden: 1 = hablar desde la direccion, 2 = hablar la frase n,
//             3 = colocarse para leer           R estado: b0 = ocupado
//   0123 R siguiente byte de la ROM (para el volcado de la orden 07)
// Sin TMS5220 (OSD Speech: Off) las ordenes de hablar terminan enseguida.
//============================================================================
`default_nettype none

module exl_vsm (
    input  wire        clk,
    input  wire        cen640,         // 640 kHz
    input  wire        reset,
    input  wire        hay_voz,        // TMS5220 activo

    // bus de la CPU de E/S (puertos 0120-0123)
    input  wire [15:0] addr,
    input  wire        rd,
    input  wire        wr,
    input  wire [7:0]  din,
    output reg  [7:0]  q,
    output wire        sel,

    // ROM de voz (peticion de un byte, ack con el dato)
    output reg         rom_rd,
    output reg  [13:0] rom_addr,
    input  wire [7:0]  rom_q,
    input  wire        rom_ack,

    // bus del TMS5220 cuando el reproductor lo usa
    output wire        activo,
    output reg         ws_n,
    output reg         rs_n,
    output reg  [7:0]  dbus,
    input  wire [7:0]  vsp_q
);

assign sel = (addr[15:2] == 14'b0000_0001_0010_00);   // 0120-0123

reg  [15:0] dir;          // direccion de la ROM
reg  [7:0]  dir_hi;
reg  [7:0]  sig;          // siguiente byte para 0123
reg         sig_pend;
reg         hablando;
assign activo = hablando;

// estados
localparam [3:0] R_REPOSO = 4'd0, R_TABLA_L = 4'd1, R_TABLA_H = 4'd2, R_CMD = 4'd3, R_DATO = 4'd4,
                 R_ESCR = 4'd5, R_ESCR2 = 4'd6, R_EST = 4'd7, R_EST2 = 4'd8, R_ESPERA = 4'd9, R_FIN = 4'd10, R_LEE = 4'd11;
reg  [3:0]  s, s_ret;
reg  [11:0] t;            // en ciclos de 640 kHz
reg  [4:0]  faltan;       // bytes por escribir en esta tanda
reg         empezo;
reg  [13:0] limite;       // tope de bytes por frase (seguridad)
reg  [7:0]  st;

// acceso a la ROM: un byte a la vez
always @(*) begin
    case (addr[1:0])
        2'd2: q = {7'd0, hablando};
        2'd3: q = sig;
        default: q = 8'hFF;
    endcase
end

always @(posedge clk) begin
    rom_rd <= 1'b0;
    if (cen640 && t != 12'd0) t <= t - 12'd1;

    // puertos
    if (wr && sel) case (addr[1:0])
        2'd0: dir_hi <= din;
        2'd1: dir <= {dir_hi, din};
        2'd2: if (!hablando) begin
                  if (din == 8'd3) begin                            // colocarse para leer
                      rom_addr <= dir[13:0]; rom_rd <= 1'b1; sig_pend <= 1'b1;
                  end else if (hay_voz && (din == 8'd1 || din == 8'd2)) begin
                      hablando <= 1'b1; empezo <= 1'b0; limite <= 14'h3FFF;
                      if (din == 8'd2) begin                         // frase n: direccion de la tabla
                          rom_addr <= {dir[12:0], 1'b0}; rom_rd <= 1'b1; s <= R_TABLA_L;
                      end else s <= R_CMD;
                  end
              end
        default: ;
    endcase
    if (rd && sel && addr[1:0] == 2'd3 && !sig_pend) begin           // leer 0123: pedir el siguiente
        rom_addr <= rom_addr + 14'd1; rom_rd <= 1'b1; sig_pend <= 1'b1;
    end
    if (rom_ack && sig_pend && !hablando) begin sig <= rom_q; sig_pend <= 1'b0; end

    // reproductor
    case (s)
    R_REPOSO: ;
    R_TABLA_L: if (rom_ack) begin dir[7:0] <= rom_q; rom_addr <= rom_addr + 14'd1; rom_rd <= 1'b1; s <= R_TABLA_H; end
    R_TABLA_H: if (rom_ack) begin dir[15:8] <= rom_q; s <= R_CMD; end
    R_CMD: begin dbus <= 8'h60; s_ret <= R_DATO; faltan <= 5'd16; s <= R_ESCR; end   // Speak External
    R_DATO: if (faltan == 5'd0 || limite == 14'd0) begin s <= R_EST; end
            else begin rom_addr <= dir[13:0]; rom_rd <= 1'b1; s <= R_LEE; end
    R_LEE: if (rom_ack) begin
               dbus <= rom_q; dir <= dir + 16'd1; faltan <= faltan - 5'd1; limite <= limite - 14'd1;
               s_ret <= R_DATO; s <= R_ESCR;
           end
    // escritura en el TMS5220: /WS bajo ~37 us y luego ~37 us de separacion
    R_ESCR:  begin ws_n <= 1'b0; t <= 12'd24; s <= R_ESCR2; end
    R_ESCR2: if (t == 12'd0) begin
                 if (!ws_n) begin ws_n <= 1'b1; t <= 12'd24; end
                 else s <= s_ret;
             end
    // lectura del estado: TS (b7) y BL (b6)
    R_EST:  begin rs_n <= 1'b0; t <= 12'd24; s <= R_EST2; end
    R_EST2: if (t == 12'd0) begin
                if (!rs_n) begin st <= vsp_q; rs_n <= 1'b1; t <= 12'd24; end
                else begin
                    if (st[7]) empezo <= 1'b1;
                    if ((!st[7] && empezo) || limite == 14'd0) s <= R_FIN;   // fin de la frase
                    else if (st[6]) begin faltan <= 5'd8; s <= R_DATO; end   // bufer bajo: 8 mas
                    else begin t <= 12'd640; s <= R_ESPERA; end              // 1 ms y otra vez
                end
            end
    R_ESPERA: if (t == 12'd0) s <= R_EST;
    R_FIN: begin hablando <= 1'b0; s <= R_REPOSO; end
    default: s <= R_REPOSO;
    endcase

    if (reset) begin
        s <= R_REPOSO; hablando <= 1'b0; ws_n <= 1'b1; rs_n <= 1'b1; t <= 12'd0;
        sig_pend <= 1'b0; dir <= 16'd0; dir_hi <= 8'd0; rom_addr <= 14'd0; sig <= 8'hFF;
    end
end

endmodule
