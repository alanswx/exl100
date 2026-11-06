//============================================================================
// Teclado PS/2 -> canal del mando MC14497 del EXL 100
//
// El teclado real solo transmite una tecla a la vez: los modificadores
// (SHIFT, CTL, FCT, LOCK) se pulsan y sueltan antes de la tecla. Aqui, si
// se pulsa una tecla con SHIFT/CTL/ALT mantenidos, se envia primero el
// modificador como tecla propia (unos 100 ms) y despues la tecla, que se
// mantiene mientras siga pulsada (repeticion a cargo del emisor).
//
// Entrada: key_strobe/key_code/key_pressed/key_extended de user_io (set 2).
// Salida: canal 0-61 (63 = ninguna).
//
// Canales (tabla de MAME, confirmada con la ROM del 7020):
//   0 Z   1 arriba 2 derecha 3 abajo 4 izquierda 5 E 6 espacio 7 =
//   8 CTL 9 LOCK 10 X 11 / 12 ESC 13 R 14 , 15 FCT
//  16 TAB 17 HOME 18 V 19 ' 20 1 21 6 22 8 23 0
//  24 A 25 borrar 26 C 27 . 28 2 29 3 30 9 31 -
//  32 SHIFT 33 O 34 H 35 ] 36 T 37 M 38 N 39 G
//  40 S 41 U 42 K 43 \ 44 Y 46 B 47 D
//  48 W 49 P 50 J 51 [ 52 4 53 7 54 ALT der 55 F
//  56 Q 57 I 58 L 59 ENTER 60 5 61 :
//============================================================================
`default_nettype none

module exl_ps2 #(
    parameter CLK_HZ = 29000000
) (
    input  wire       clk,
    input  wire       reset_n,
    input  wire       key_strobe,
    input  wire [7:0] key_code,
    input  wire       key_pressed,
    input  wire       key_extended,
    input  wire       espanol,       // 1: mapa por caracter (teclado espanol de PC)
    input  wire       amper,         // 1: Exeltel/Amper (n~, N~, !~, ?~ y vocales con tilde)
    output reg  [5:0] canal
);

function [5:0] mapa; input [7:0] c; input ext;
    if (ext) case (c)
        8'h75: mapa = 6'd1;   // arriba
        8'h74: mapa = 6'd2;   // derecha
        8'h72: mapa = 6'd3;   // abajo
        8'h6B: mapa = 6'd4;   // izquierda
        8'h6C: mapa = 6'd17;  // inicio -> HOME
        8'h11: mapa = 6'd54;  // alt derecho
        8'h14: mapa = 6'd8;   // ctrl derecho -> CTL
        8'h5A: mapa = 6'd59;  // intro del teclado numerico
        default: mapa = 6'd63;
    endcase else case (c)
        8'h1A: mapa = 6'd0;   // Z
        8'h24: mapa = 6'd5;   // E
        8'h29: mapa = 6'd6;   // espacio
        8'h55: mapa = 6'd7;   // =
        8'h14: mapa = 6'd8;   // ctrl -> CTL
        8'h58: mapa = 6'd9;   // bloq mayus -> LOCK
        8'h22: mapa = 6'd10;  // X
        8'h4A: mapa = 6'd11;  // /
        8'h76: mapa = 6'd12;  // esc
        8'h2D: mapa = 6'd13;  // R
        8'h41: mapa = 6'd14;  // ,
        8'h11: mapa = 6'd15;  // alt izquierdo -> FCT
        8'h0D: mapa = 6'd16;  // tab
        8'h2A: mapa = 6'd18;  // V
        8'h52: mapa = 6'd19;  // '
        8'h16: mapa = 6'd20;  // 1
        8'h36: mapa = 6'd21;  // 6
        8'h3E: mapa = 6'd22;  // 8
        8'h45: mapa = 6'd23;  // 0
        8'h1C: mapa = 6'd24;  // A
        8'h66: mapa = 6'd25;  // retroceso
        8'h21: mapa = 6'd26;  // C
        8'h49: mapa = 6'd27;  // .
        8'h1E: mapa = 6'd28;  // 2
        8'h26: mapa = 6'd29;  // 3
        8'h46: mapa = 6'd30;  // 9
        8'h4E: mapa = 6'd31;  // -
        8'h12, 8'h59: mapa = 6'd32;  // shift
        8'h44: mapa = 6'd33;  // O
        8'h33: mapa = 6'd34;  // H
        8'h5B: mapa = 6'd35;  // ]
        8'h2C: mapa = 6'd36;  // T
        8'h3A: mapa = 6'd37;  // M
        8'h31: mapa = 6'd38;  // N
        8'h34: mapa = 6'd39;  // G
        8'h1B: mapa = 6'd40;  // S
        8'h3C: mapa = 6'd41;  // U
        8'h42: mapa = 6'd42;  // K
        8'h5D: mapa = 6'd43;  // \
        8'h35: mapa = 6'd44;  // Y
        8'h32: mapa = 6'd46;  // B
        8'h23: mapa = 6'd47;  // D
        8'h1D: mapa = 6'd48;  // W
        8'h4D: mapa = 6'd49;  // P
        8'h3B: mapa = 6'd50;  // J
        8'h54: mapa = 6'd51;  // [
        8'h25: mapa = 6'd52;  // 4
        8'h3D: mapa = 6'd53;  // 7
        8'h2B: mapa = 6'd55;  // F
        8'h15: mapa = 6'd56;  // Q
        8'h43: mapa = 6'd57;  // I
        8'h4B: mapa = 6'd58;  // L
        8'h5A: mapa = 6'd59;  // intro
        8'h2E: mapa = 6'd60;  // 5
        8'h4C: mapa = 6'd61;  // ; -> :
        default: mapa = 6'd63;
    endcase
endfunction


//----------------------------------------------------------------------------
// Teclado espanol de PC. Cada tecla (con SHIFT o AltGr) es un caracter; se
// busca que canal y que tabla del 7041 lo dan. Tablas del 7041 (F6A2 / F6E2):
// sin LOCK, la tecla sola da la tabla "may" (mayusculas, cifras) y con SHIFT
// la "min" (minusculas, simbolos); LOCK lo invierte. Caracteres del Amper
// (firmware del 7042, hacer_7042.py) con CTL + canal.
// Codigos internos: ASCII, e acentuada = 11, c cedilla = 14, y E0-E8 para los
// del Amper (en pantalla: n~ 7C, N~ 5C, !~ 5B, ?~ 5D, a' 0F, i' 12, o' 15, u' 1C, u" 1A).
//----------------------------------------------------------------------------
localparam [7:0] C_E_AG = 8'h11,      // codigos internos (el Amper los muestra en 7C 5C 5B 5D 0F 12 15 1C 1A)
                 C_NN = 8'hE0, C_NNM = 8'hE1, C_ADM = 8'hE2, C_INT = 8'hE3,
                 C_A_AG = 8'hE4, C_I_AG = 8'hE5, C_O_AG = 8'hE6, C_U_AG = 8'hE7, C_U_DI = 8'hE8,
                 M_AGUDO = 8'hF1, M_DIER = 8'hF2;     // teclas muertas

// caracter de una tecla del PC espanol (0 = ninguno, o es letra/especial)
function [7:0] caracter; input [7:0] c; input ext, sh, gr;
    caracter = 8'h00;
    if (ext) case (c)
        8'h4A: caracter = 8'h2F;
        default: ;
    endcase else if (gr) case (c)
        8'h0E: caracter = 8'h5C;
        8'h1E: caracter = 8'h40;
        8'h26: caracter = 8'h23;
        8'h25: caracter = 8'h7E;
        8'h54: caracter = 8'h5B;
        8'h5B: caracter = 8'h5D;
        default: ;
    endcase else case (c)
        8'h16: caracter = sh ? 8'h21 : 8'h31;
        8'h1E: caracter = sh ? 8'h22 : 8'h32;
        8'h26: caracter = sh ? 8'h00 : 8'h33;
        8'h25: caracter = sh ? 8'h24 : 8'h34;
        8'h2E: caracter = sh ? 8'h25 : 8'h35;
        8'h36: caracter = sh ? 8'h26 : 8'h36;
        8'h3D: caracter = sh ? 8'h2F : 8'h37;
        8'h3E: caracter = sh ? 8'h28 : 8'h38;
        8'h46: caracter = sh ? 8'h29 : 8'h39;
        8'h45: caracter = sh ? 8'h3D : 8'h30;
        8'h4E: caracter = sh ? 8'h3F : 8'h27;
        8'h55: caracter = sh ? C_INT : C_ADM;
        8'h54: caracter = sh ? 8'h5E : 8'h00;
        8'h5B: caracter = sh ? 8'h2A : 8'h2B;
        8'h4C: caracter = sh ? C_NNM : C_NN;
        8'h52: caracter = sh ? M_DIER : M_AGUDO;
        8'h5D: caracter = sh ? 8'h00 : 8'h14;           // c cedilla
        8'h61: caracter = sh ? 8'h3E : 8'h3C;
        8'h41: caracter = sh ? 8'h3B : 8'h2C;
        8'h49: caracter = sh ? 8'h3A : 8'h2E;
        8'h4A: caracter = sh ? 8'h5F : 8'h2D;
        // teclado numerico
        8'h70: caracter = 8'h30; 8'h69: caracter = 8'h31; 8'h72: caracter = 8'h32; 8'h7A: caracter = 8'h33;
        8'h6B: caracter = 8'h34; 8'h73: caracter = 8'h35; 8'h74: caracter = 8'h36; 8'h6C: caracter = 8'h37;
        8'h75: caracter = 8'h38; 8'h7D: caracter = 8'h39; 8'h71: caracter = 8'h2E;
        8'h79: caracter = 8'h2B; 8'h7B: caracter = 8'h2D; 8'h7C: caracter = 8'h2A;
        default: ;
    endcase
endfunction

// canal y tabla del EXL para un caracter: {valido, ctl, min, canal[5:0]}
function [8:0] exl; input [7:0] ch; input am;
    case (ch)
        8'h31: exl = {3'b100, 6'd20}; 8'h32: exl = {3'b100, 6'd28}; 8'h33: exl = {3'b100, 6'd29};
        8'h34: exl = {3'b100, 6'd52}; 8'h35: exl = {3'b100, 6'd60}; 8'h36: exl = {3'b100, 6'd21};
        8'h37: exl = {3'b100, 6'd53}; 8'h38: exl = {3'b100, 6'd22}; 8'h39: exl = {3'b100, 6'd30};
        8'h30: exl = {3'b100, 6'd23};
        8'h26: exl = {3'b101, 6'd20}; C_E_AG: exl = {3'b101, 6'd28}; 8'h22: exl = {3'b101, 6'd29};
        8'h27: exl = {3'b101, 6'd52}; 8'h28: exl = {3'b101, 6'd60}; 8'h24: exl = {3'b101, 6'd21};
        8'h21: exl = {3'b101, 6'd22}; 8'h14: exl = {3'b101, 6'd30};
        8'h5F: exl = {3'b100, 6'd7};  8'h2D: exl = {3'b101, 6'd7};
        8'h2F: exl = {3'b100, 6'd11}; 8'h3A: exl = {3'b101, 6'd11};
        8'h3F: exl = {3'b100, 6'd14}; 8'h2C: exl = {3'b101, 6'd14};
        8'h2B: exl = {3'b100, 6'd19}; 8'h3D: exl = {3'b101, 6'd19};
        8'h2E: exl = {3'b100, 6'd27}; 8'h3B: exl = {3'b101, 6'd27};
        8'h23: exl = {3'b100, 6'd31}; 8'h29: exl = {3'b101, 6'd31};
        8'h3C: exl = {3'b100, 6'd35}; 8'h5B: exl = {3'b101, 6'd35};
        8'h3E: exl = {3'b100, 6'd43}; 8'h5D: exl = {3'b101, 6'd43};
        8'h7E: exl = {3'b100, 6'd51}; 8'h5E: exl = {3'b101, 6'd51};
        8'h2A: exl = {3'b100, 6'd54}; 8'h5C: exl = {3'b101, 6'd54};
        8'h25: exl = {3'b100, 6'd61}; 8'h40: exl = {3'b101, 6'd61};
        // solo en el Amper (CTL + canal)
        C_NN:   exl = am ? {3'b110, 6'd7}  : 9'd0;
        C_NNM:  exl = am ? {3'b110, 6'd11} : 9'd0;
        C_ADM:  exl = am ? {3'b110, 6'd19} : 9'd0;
        C_INT:  exl = am ? {3'b110, 6'd14} : 9'd0;
        C_A_AG: exl = am ? {3'b110, 6'd27} : 9'd0;
        C_I_AG: exl = am ? {3'b110, 6'd31} : 9'd0;
        C_O_AG: exl = am ? {3'b110, 6'd45} : 9'd0;
        C_U_AG: exl = am ? {3'b110, 6'd6}  : 9'd0;
        C_U_DI: exl = am ? {3'b110, 6'd25} : 9'd0;
        default: exl = 9'd0;
    endcase
endfunction

localparam [31:0] T_MOD = CLK_HZ / 10;      // 100 ms para el modificador

reg [5:0]  tecla;        // tecla pulsada ahora (63 = ninguna)
reg        shift, ctl, alt, altgr, lock_on;
reg [7:0]  muerta;       // tecla muerta pendiente (acento)
reg [5:0]  pendiente;    // tecla que sigue al modificador
reg [31:0] t;
wire [5:0] c = mapa(key_code, key_extended);
wire es_mod = (c == 6'd32) || (c == 6'd8) || (c == 6'd15) || (c == 6'd54);
wire es_letra = (c == 6'd0) || (c == 6'd5) || (c == 6'd10) || (c == 6'd13) || (c == 6'd18) || (c == 6'd24) ||
                (c == 6'd26) || (c == 6'd33) || (c == 6'd34) || (c == 6'd36) || (c == 6'd37) || (c == 6'd38) ||
                (c == 6'd39) || (c == 6'd40) || (c == 6'd41) || (c == 6'd42) || (c == 6'd44) || (c == 6'd46) ||
                (c == 6'd47) || (c == 6'd48) || (c == 6'd49) || (c == 6'd50) || (c == 6'd55) || (c == 6'd56) ||
                (c == 6'd57) || (c == 6'd58);
wire es_altgr = key_extended && key_code == 8'h11;
wire es_alt_iz = !key_extended && key_code == 8'h11;
wire es_shift = !key_extended && (key_code == 8'h12 || key_code == 8'h59);
wire es_ctrl  = key_code == 8'h14;
wire es_lock  = !key_extended && key_code == 8'h58;
// caracter de la tecla, con las teclas muertas resueltas sobre las vocales
wire [7:0] car0 = caracter(key_code, key_extended, shift, altgr);
wire [7:0] car  = (muerta == M_AGUDO && c == 6'd24) ? C_A_AG :
                  (muerta == M_AGUDO && c == 6'd5)  ? C_E_AG :
                  (muerta == M_AGUDO && c == 6'd57) ? C_I_AG :
                  (muerta == M_AGUDO && c == 6'd33) ? C_O_AG :
                  (muerta == M_AGUDO && c == 6'd41) ? C_U_AG :
                  (muerta == M_DIER  && c == 6'd41) ? C_U_DI : car0;
wire [8:0] dest = exl(car, amper);
wire       por_caracter = espanol && (car != 8'h00) && !(es_letra && car == car0);
// prefijo (modificador del EXL) y tecla a enviar
reg  [5:0] pre, sig;
always @(*) begin
    pre = 6'd63; sig = c;
    if (espanol) begin
        if (por_caracter) begin
            sig = dest[8] ? dest[5:0] : 6'd63;
            pre = !dest[8] ? 6'd63 : dest[7] ? 6'd8 : (dest[6] ^ lock_on) ? 6'd32 : 6'd63;
        end else begin
            if (ctl) pre = 6'd8; else if (alt) pre = 6'd15; else if (shift) pre = 6'd32;
        end
    end else begin
        if (shift) pre = 6'd32; else if (ctl) pre = 6'd8; else if (alt) pre = 6'd15;
    end
end

always @(posedge clk) begin
    if (!reset_n) begin
        tecla <= 6'd63; canal <= 6'd63; pendiente <= 6'd63; t <= 32'd0;
        shift <= 1'b0; ctl <= 1'b0; alt <= 1'b0; altgr <= 1'b0; lock_on <= 1'b0; muerta <= 8'h00;
    end else begin
        if (key_strobe) begin
            if (espanol) begin
                if (es_shift) shift <= key_pressed;
                if (es_ctrl)  ctl   <= key_pressed;
                if (es_alt_iz) alt  <= key_pressed;
                if (es_altgr) altgr <= key_pressed;
            end else begin
                if (c == 6'd32) shift <= key_pressed;
                if (c == 6'd8)  ctl   <= key_pressed;
                if (c == 6'd15 || c == 6'd54) alt <= key_pressed;
            end
            if (key_pressed && espanol && (car0 == M_AGUDO || car0 == M_DIER)) begin
                muerta <= car0;                                   // tecla muerta: espera la vocal
            end else if (key_pressed && espanol && (es_shift || es_ctrl || es_alt_iz || es_altgr)) begin
                // en el mapa espanol los modificadores no se envian solos
            end else if (key_pressed && (sig != 6'd63) && !(es_mod && !espanol && 1'b0)) begin
                if (espanol) muerta <= 8'h00;
                if (es_lock) lock_on <= ~lock_on;
                if (!(es_mod && !espanol) && pre != 6'd63 && t == 32'd0) begin
                    // modificador primero, como tecla propia
                    canal <= pre;
                    pendiente <= sig;
                    t <= T_MOD;
                end else if (t == 32'd0) begin
                    canal <= sig;
                end
                tecla <= sig;
            end else if (!key_pressed && (sig == tecla || c == tecla)) begin
                tecla <= 6'd63;
                if (t == 32'd0) canal <= 6'd63;
                pendiente <= 6'd63;
            end
        end
        if (t != 32'd0) begin
            t <= t - 32'd1;
            if (t == 32'd1) canal <= (tecla == pendiente) ? pendiente : 6'd63;
        end
    end
end

endmodule
