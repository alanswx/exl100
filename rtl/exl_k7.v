//============================================================================
// Reproductor de cintas .K7 del EXL 100
//
// Un .K7 es el flujo de bytes de la cinta, por bloques:
//   255 x 55 (guia), 70 (sincronismo), cabecera de 9 bytes
//   [nombre x4 al reves, tipo, fin (LE), principio (LE)],
//   y fin - principio + 3 bytes de datos.
// El reproductor lo convierte en la senal FSK de la entrada de cassette
// (A4 del 7020) con la codificacion de la rutina de escritura de la ROM
// (TRAP 14): MSB primero, cada bit 2 ciclos completos, semiperiodo de
// ~395 us para un 0 y ~203 us para un 1. Entre bloques mete una pausa sin
// flancos (la cinta real tiene un hueco al acabar cada bloque).
//
// Carga: wr/addr/data mientras se descarga; len = tamano del fichero.
// Control: play (flanco: marcha/pausa), rewind (flanco: al principio y para).
//============================================================================
`default_nettype none

module exl_k7 #(
    parameter CLK_HZ   = 29000000,
    parameter US_BIT0  = 395,         // semiperiodo de un 0
    parameter US_BIT1  = 203,         // semiperiodo de un 1
    parameter MS_HUECO = 1000,        // pausa entre bloques
    parameter MS_INI   = 500,         // silencio al arrancar
    parameter MEM_EXT  = 0            // 1: el fichero esta en memoria externa
) (
    input  wire        clk,
    input  wire        reset_n,

    input  wire        wr,
    input  wire [16:0] addr,
    input  wire [7:0]  data,
    input  wire [17:0] len,

    input  wire        play,          // flanco de subida: marcha / pausa
    input  wire        rewind,        // flanco de subida: al principio, parado

    output reg         cas,           // senal hacia A4
    output reg         en_marcha,
    output wire [16:0] posicion,

    // memoria externa (MEM_EXT=1): lectura de un byte por peticion
    output reg         ext_rd,
    output wire [16:0] ext_addr,
    input  wire [7:0]  ext_q,
    input  wire        ext_ack
);
assign ext_addr = p;
reg [7:0] qx;

localparam [31:0] T0     = (CLK_HZ / 1000) * US_BIT0 / 1000;
localparam [31:0] T1     = (CLK_HZ / 1000) * US_BIT1 / 1000;
localparam [31:0] THUECO = (CLK_HZ / 1000) * MS_HUECO;
localparam [31:0] TINI   = (CLK_HZ / 1000) * MS_INI;

reg [7:0] mem [0:131071];
reg [7:0] q;
reg [16:0] p;              // byte que se lee
assign posicion = p;
always @(posedge clk) begin
    if (MEM_EXT == 0 && wr) mem[addr] <= data;
    q <= mem[p];
end

// analisis de bloques para saber donde acaba cada uno
localparam [2:0] B_GUIA = 3'd0, B_CAB = 3'd1, B_DATOS = 3'd2;
reg [2:0]  bst;
reg [3:0]  ncab;
reg [7:0]  cab [0:8];
reg [16:0] resto;          // bytes de datos que faltan

// generador
localparam [2:0] S_PARADO = 3'd0, S_SILENCIO = 3'd1, S_CARGA = 3'd2, S_CARGA2 = 3'd3, S_BIT = 3'd4, S_MEMW = 3'd5;
wire [7:0] dato = (MEM_EXT != 0) ? qx : q;
reg [2:0]  s;
reg [31:0] t;
reg [7:0]  sh;
reg [2:0]  nbit;
reg [1:0]  nsemi;          // 4 semiperiodos por bit
reg        play_d, rew_d;
wire [15:0] fin_bl = {cab[6], cab[5]};

always @(posedge clk) begin
    play_d <= play; rew_d <= rewind;
    ext_rd <= 1'b0;
    if (!reset_n || (rewind && !rew_d) || wr) begin
        s <= S_PARADO; p <= 17'd0; en_marcha <= 1'b0; cas <= 1'b0;
        bst <= B_GUIA; ncab <= 4'd0; resto <= 17'd0; t <= 32'd0;
    end else begin
        if (play && !play_d) begin
            if (en_marcha) en_marcha <= 1'b0;
            else if ({1'b0, p} < len) begin
                en_marcha <= 1'b1;
                if (s == S_PARADO) begin s <= S_SILENCIO; t <= TINI; end
            end
        end
        if (en_marcha) case (s)
            S_PARADO: ;
            S_SILENCIO: if (t != 0) t <= t - 1; else s <= S_CARGA;
            S_CARGA: begin                    // q tarda un ciclo en seguir a p
                if ({1'b0, p} >= len) begin s <= S_PARADO; en_marcha <= 1'b0; end
                else if (MEM_EXT != 0) begin ext_rd <= 1'b1; s <= S_MEMW; end
                else s <= S_CARGA2;
            end
            S_MEMW: if (ext_ack) begin qx <= ext_q; s <= S_CARGA2; end
            S_CARGA2: begin
                sh <= dato; nbit <= 3'd0; nsemi <= 2'd0;
                t <= dato[7] ? T1 : T0; cas <= ~cas;
                s <= S_BIT;
                // seguimiento de bloques
                case (bst)
                    B_GUIA:  if (dato == 8'h70) begin bst <= B_CAB; ncab <= 4'd0; end
                    B_CAB: begin
                        cab[ncab] <= dato;
                        if (ncab == 4'd8) begin
                            bst <= B_DATOS;
                            resto <= {1'b0, fin_bl - {dato, cab[7]} + 16'd3};   // fin - principio + 3
                        end
                        ncab <= ncab + 4'd1;
                    end
                    B_DATOS: if (resto != 0) resto <= resto - 17'd1;
                    default: ;
                endcase
            end
            S_BIT: begin
                if (t != 0) t <= t - 1;
                else begin
                    // el flanco que cierra el ultimo bit del byte lo da S_CARGA2
                    // al empezar el siguiente (si no, saldria un pico doble)
                    if (!(nsemi == 2'd3 && nbit == 3'd7)) cas <= ~cas;
                    nsemi <= nsemi + 2'd1;
                    if (nsemi == 2'd3) begin
                        if (nbit == 3'd7) begin
                            p <= p + 17'd1;
                            // fin de bloque: pausa
                            if (bst == B_DATOS && resto == 17'd0) begin
                                bst <= B_GUIA; s <= S_SILENCIO; t <= THUECO;
                            end else s <= S_CARGA;
                        end else begin
                            nbit <= nbit + 3'd1;
                            sh <= {sh[6:0], 1'b0};
                            t <= sh[6] ? T1 : T0;
                        end
                    end else t <= sh[7] ? T1 : T0;
                end
            end
            default: s <= S_PARADO;
        endcase
    end
end

endmodule
