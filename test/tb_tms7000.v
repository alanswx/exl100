`timescale 1ns/1ns
// Banco de pruebas del TMS7000: ejecuta prog.bin (imagen de 64K) y escribe
// por instruccion PC A B ST SP CICLOS, como tms7000_ref.py.
module tb_tms7000;
reg clk = 0, cen = 0, reset_n = 0;
wire [15:0] addr; wire [7:0] dout; wire rd, wr;
reg  [7:0] din;
wire dbg_fin; wire [15:0] dbg_pc; wire [7:0] dbg_a, dbg_b, dbg_sp, dbg_st, dbg_op;
wire idle;
reg [7:0] mem [0:65535];
integer n, i, ciclos, nmax, fd, primera;
reg [1023:0] fich;

`ifdef X2
localparam X2 = 1, RB = 12, NRAM = 256;
`else
localparam X2 = 0, RB = 11, NRAM = 128;
`endif
tms7000 #(.FAMILIA_X2(X2), .ROM_BITS(RB), .LVDP_EXL(1), .PF_EXTERNO(1)) dut (
    .clk(clk), .cen(cen), .reset_n(reset_n),
    .addr(addr), .din(din), .dout(dout), .rd(rd), .wr(wr), .rdy(1'b1),
    .pa_in(8'hFF), .pa_out(), .pa_ddr(), .pb_out(), .pc_in(8'hFF), .pc_out(), .pc_ddr(),
    .pd_in(8'hFF), .pd_out(), .pd_ddr(), .int1_n(1'b1), .int3_n(1'b1),
    .ser_tx_data(), .ser_tx_stb(), .ser_rx_data(8'h00), .ser_rx_stb(1'b0),
    .rom_wr(1'b0), .rom_wr_addr({RB{1'b0}}), .rom_wr_data(8'h00),
    .dbg_fin(dbg_fin), .dbg_pc(dbg_pc), .dbg_a(dbg_a), .dbg_b(dbg_b), .dbg_sp(dbg_sp),
    .dbg_st(dbg_st), .dbg_op(dbg_op), .idle(idle));

// memoria externa: el dato tiene que estar antes del siguiente cen
always @(posedge clk) begin
    if (rd) din <= mem[addr];
    if (cen && wr) mem[addr] <= dout;
end

always #10 clk = ~clk;
always @(posedge clk) cen <= ~cen;     // cen cada dos clk

initial begin
    if (!$value$plusargs("PROG=%s", fich)) fich = "prog.bin";
    if (!$value$plusargs("N=%d", nmax)) nmax = 300;
    $readmemh("prog.hex", mem);
    // ROM interna: copia de la imagen
    for (i = 0; i < (1 << RB); i = i + 1) dut.rom[i] = mem[17'h10000 - (1 << RB) + i];
    // RAM interna: tambien de la imagen (como en el modelo)
    for (i = 0; i < NRAM; i = i + 1) dut.ram[i] = mem[i];
    #100 reset_n = 1;
    n = 0; ciclos = 0; primera = 1;
    while (n < nmax) begin
        @(posedge clk);
        if (cen) ciclos = ciclos + 1;
        if (dbg_fin) begin
            if (primera) begin
                if (ciclos != 17) $display("RESET: %0d ciclos (esperados 17)", ciclos);
                primera = 0;
            end else begin
                $display("%04X %02X %02X %02X %02X %0d", dbg_pc, dbg_a, dbg_b, dbg_st, dbg_sp, ciclos);
                n = n + 1;
            end
            ciclos = 0;
            if (idle) n = nmax;
        end
        if (ciclos > 200) begin $display("BLOQUEO en PC=%04X op=%02X estado=%0d", dbg_pc, dbg_op, dut.s); n = nmax; end
    end
    $write("RAM ");
    for (i = 0; i < 256; i = i + 1) begin
        if (i < NRAM) $write("%02x", dut.ram[i]); else $write("%02x", mem[i]);
    end
    $display("");
    $finish;
end

// aviso si una instruccion necesita mas estados de los que dice la tabla
always @(posedge clk) if (cen && dut.s == 37 && dut.cyc + 1 > dut.cyc_fin)
    $display("CICLOS: op %02X usa %0d estados, tabla %0d", dut.dbg_op, dut.cyc + 1, dut.cyc_fin);
endmodule
