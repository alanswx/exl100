//============================================================================
// EXL 100 - la "pila" de la Exelmemoire: sus 16K de RAM en un fichero de la SD
//
// Como el CMOS del Aleste 520EX: el firmware de MiST monta solo /EXL100.HD2
// (raiz de la SD) en la imagen 2 de user_io al arrancar el core; tambien se
// puede montar a mano desde el OSD.
//   - al montarse: se leen los 32 bloques de 512 bytes y se copian a la RAM
//   - cuando la CPU escribe en la RAM se marca el bloque; se guardan solo los
//     bloques marcados tras 0,5 s sin escrituras (o uno cada 5 s si no paran)
// La SD se comparte con la disquetera (imagenes 0 y 1): solo se empieza con
// el controlador de disco quieto, y mientras dura la transferencia el top le
// retiene las peticiones y le oculta el ACK (activo = 1).
// Todo pasa por un bufer de 512 bytes, asi la RAM puede estar en BRAM o en la
// SDRAM: el acceso a la RAM es una peticion (ram_rd/ram_wr) con su ram_ack.
// Solo usa el reset del PLL: el montaje automatico llega con la maquina en reset.
//============================================================================
`default_nettype none

module exl_memoire_sd #(
    parameter CLK_HZ = 29000000
) (
    input  wire        clk,
    input  wire        reset,           // solo el del PLL

    // imagen 2 de user_io
    input  wire        img_mounted,
    input  wire [31:0] img_size,
    output reg         sd_rd,
    output reg         sd_wr,
    output wire [31:0] sd_lba,
    input  wire        sd_ack,
    input  wire [8:0]  sd_buff_addr,
    input  wire [7:0]  sd_dout,
    input  wire        sd_dout_strobe,
    output reg  [7:0]  sd_din,
    input  wire        fdc_quieto,      // la disquetera no pide nada
    output reg         activo,          // esta transferencia es nuestra

    // escrituras de la CPU en la RAM (para marcar bloques)
    input  wire        cpu_wr,
    input  wire [13:0] cpu_addr,

    // acceso a la RAM de la Exelmemoire
    output reg         ram_rd,
    output reg         ram_wr,
    output reg  [13:0] ram_addr,
    output reg  [7:0]  ram_din,
    input  wire [7:0]  ram_q,
    input  wire        ram_ack,

    output wire        presente         // hay fichero montado
);

localparam [31:0] T_QUIETO = CLK_HZ / 2; // 0,5 s sin escrituras: se guarda lo marcado
localparam [31:0] T_EDAD   = CLK_HZ * 5; // con escrituras continuas, un bloque cada 5 s como mucho

(* ramstyle = "no_rw_check" *) reg [7:0]  buf_ [0:511];   // ver mram en exl100.v
reg [8:0]  i;
reg [4:0]  blk;
reg [31:0] sucio;
reg [31:0] quieto_t, edad_t;
wire       fin_bloque = (s == S_ESC_SD2) && ack_d && !sd_ack;
reg        hay_fichero, cargar, mnt_d, ack_d;
reg [3:0]  s;
localparam [3:0] S_REPOSO = 4'd0, S_LEE_SD = 4'd1, S_LEE_SD2 = 4'd2, S_A_RAM = 4'd3, S_A_RAM2 = 4'd4,
                 S_DE_RAM = 4'd5, S_DE_RAM2 = 4'd6, S_ESC_SD = 4'd7, S_ESC_SD2 = 4'd8, S_A_RAM3 = 4'd9;

assign sd_lba   = {27'd0, blk};
assign presente = hay_fichero;

// bufer: RAM de doble puerto verdadero (una M9K), un always por puerto para que
// Quartus la reconozca (con las dos escrituras en el mismo always la sintetizaba
// con biestables: ~11.000 celdas en la SiDi).
//   puerto A, lado SD:  direccion sd_buff_addr; escribe lo que llega de la SD, lee sd_din
//   puerto B, lado RAM: direccion i;            escribe lo copiado de la RAM, lee buf_q
reg [7:0] buf_q;
wire we_a = (s == S_LEE_SD || s == S_LEE_SD2) && sd_ack && sd_dout_strobe;   // la peticion ya se ha retirado
wire we_b = (s == S_DE_RAM2) && ram_ack;
always @(posedge clk) begin
    if (we_a) buf_[sd_buff_addr] <= sd_dout;
    sd_din <= buf_[sd_buff_addr];
end
always @(posedge clk) begin
    if (we_b) buf_[i] <= ram_q;
    buf_q <= buf_[i];
end

// primer bloque marcado
reg [4:0] primero; reg hay_sucio; integer k;
always @(*) begin
    primero = 5'd0; hay_sucio = 1'b0;
    for (k = 31; k >= 0; k = k - 1) if (sucio[k]) begin primero = k[4:0]; hay_sucio = 1'b1; end
end

// Salvaguarda: si una espera (de la SD o de la RAM) dura mas de 0,5 s, se aborta y
// se suelta la SD, para que un fallo aqui nunca deje bloqueada la disquetera.
localparam [31:0] T_ATASCO = CLK_HZ / 2;
reg  [31:0] atasco_t;
reg  [3:0]  s_ant;
always @(posedge clk) begin
    ram_rd <= 1'b0; ram_wr <= 1'b0;
    s_ant <= s;
    if (s == S_REPOSO || s != s_ant) atasco_t <= 32'd0;
    else if (atasco_t != T_ATASCO) atasco_t <= atasco_t + 32'd1;
    mnt_d <= img_mounted; ack_d <= sd_ack;
    // Se guarda lo marcado tras 0,5 s sin escrituras. Si la CPU no para (el
    // test de memoria del formateo, por ejemplo), se fuerza un bloque cada 5 s
    // para no dejar nada sin guardar mucho tiempo sin gastar la tarjeta: un
    // formateo completo son unas 40 escrituras de bloque en vez de cientos.
    if (cpu_wr) begin sucio[cpu_addr[13:9]] <= 1'b1; quieto_t <= 32'd0; end
    else if (quieto_t != T_QUIETO) quieto_t <= quieto_t + 32'd1;
    if (!hay_sucio || fin_bloque) edad_t <= 32'd0;
    else if (edad_t != T_EDAD) edad_t <= edad_t + 32'd1;
    if (img_mounted && !mnt_d) begin hay_fichero <= (img_size >= 32'd16384); cargar <= (img_size >= 32'd16384); end

    case (s)
    S_REPOSO: if (fdc_quieto && !sd_ack) begin
        if (cargar) begin cargar <= 1'b0; blk <= 5'd0; sucio <= 32'd0; activo <= 1'b1; sd_rd <= 1'b1; s <= S_LEE_SD; end
        else if (hay_fichero && hay_sucio && (quieto_t == T_QUIETO || edad_t == T_EDAD) && !cpu_wr) begin
            blk <= primero; sucio[primero] <= 1'b0; i <= 9'd0; activo <= 1'b1; s <= S_DE_RAM;
        end
    end
    // ---- carga: bloque de la SD al bufer, del bufer a la RAM
    S_LEE_SD:  if (sd_ack) begin sd_rd <= 1'b0; s <= S_LEE_SD2; end
    S_LEE_SD2: if (ack_d && !sd_ack) begin i <= 9'd0; s <= S_A_RAM; end
    S_A_RAM:   s <= S_A_RAM2;                                    // buf_q sigue a i
    S_A_RAM2:  begin ram_wr <= 1'b1; ram_addr <= {blk, i}; ram_din <= buf_q; s <= S_A_RAM3; end
    S_A_RAM3: if (ram_ack) begin
        if (i == 9'd511) begin
            if (blk == 5'd31) begin activo <= 1'b0; s <= S_REPOSO; end
            else begin blk <= blk + 5'd1; sd_rd <= 1'b1; s <= S_LEE_SD; end
        end else begin i <= i + 9'd1; s <= S_A_RAM; end
    end
    // ---- guardado: bloque de la RAM al bufer, del bufer a la SD
    S_DE_RAM:  begin ram_rd <= 1'b1; ram_addr <= {blk, i}; s <= S_DE_RAM2; end
    S_DE_RAM2: if (ram_ack) begin
        if (i == 9'd511) begin sd_wr <= 1'b1; s <= S_ESC_SD; end
        else begin i <= i + 9'd1; s <= S_DE_RAM; end
    end
    S_ESC_SD:  if (sd_ack) begin sd_wr <= 1'b0; s <= S_ESC_SD2; end
    S_ESC_SD2: if (ack_d && !sd_ack) begin activo <= 1'b0; s <= S_REPOSO; end
    default: s <= S_REPOSO;
    endcase
    if (atasco_t == T_ATASCO) begin s <= S_REPOSO; activo <= 1'b0; sd_rd <= 1'b0; sd_wr <= 1'b0; end

    if (reset) begin
        s <= S_REPOSO; activo <= 1'b0; sd_rd <= 1'b0; sd_wr <= 1'b0; sucio <= 32'd0;
        hay_fichero <= 1'b0; cargar <= 1'b0; quieto_t <= 32'd0; edad_t <= 32'd0; blk <= 5'd0; i <= 9'd0;
    end
end

endmodule
