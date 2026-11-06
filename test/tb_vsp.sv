module tb_vsp(input wire clk, output reg fin);
reg wsn = 1, rsn = 1; reg [7:0] dbus = 0;
wire [7:0] dout; wire rdyn, intn; wire [13:0] spkr;
reg [5:0] dv = 0; reg ena = 0;
always @(posedge clk) begin dv <= (dv == 44) ? 0 : dv + 1; ena <= (dv == 44); end
// /READY como el chip real: inactiva unos ciclos de 640 kHz tras cada /WS o /RS
reg wsn_d = 1, rsn_d = 1; reg [3:0] rdy_cnt = 0;
always @(posedge clk) begin
    wsn_d <= wsn; rsn_d <= rsn;
    if ((wsn_d && !wsn) || (rsn_d && !rsn)) rdy_cnt <= 4'd8;
    else if (ena && rdy_cnt != 0) rdy_cnt <= rdy_cnt - 4'd1;
end
wire rdy_ef = rdyn | (rdy_cnt != 0) | (wsn_d && !wsn) | (rsn_d && !rsn);
TMS5220 vsp (.I_OSC(clk), .I_ENA(ena), .I_WSn(wsn), .I_RSn(rsn), .I_DATA(1'b0), .I_TEST(1'b0), .I_DBUS(dbus),
    .O_DBUS(dout), .O_RDYn(rdyn), .O_INTn(intn), .O_M0(), .O_M1(), .O_ADD8(), .O_ADD4(), .O_ADD2(), .O_ADD1(),
    .O_ROMCLK(), .O_T11(), .O_IO(), .O_PRMOUT(), .O_SPKR(spkr));
reg [7:0] datos [0:399];
initial begin $readmemh("vsp_datos_melodia.hex", datos); fin = 0; end
integer s = 0, i = 0, n = 0, t = 0, nz = 0, maxv = 0, nint = 0; reg [7:0] byte_; reg [7:0] st;
integer ciclo = 0, t2 = 0, t3 = 0; reg [13:0] sp_ant = 0;
always @(posedge clk) begin
    ciclo <= ciclo + 1;
    if (ciclo % 20000000 == 0) $display("ciclo %0d s=%0d i=%0d wsn=%b rsn=%b rdyn=%b intn=%b talk=%b spen=%b ptr=%0d", ciclo, s, i, wsn, rsn, rdyn, intn, vsp.m_talkd, vsp.m_spen, vsp.m_fifo_ptr);
    if (spkr != sp_ant) begin sp_ant <= spkr; if (spkr != 0) nz <= nz + 1; end
    case (s)
    // escribe un byte: dbus, WS bajo, esperar RDY bajo, WS alto
    0: begin byte_ <= 8'h70; s <= 10; t <= 0; end                        // reset
    1: begin byte_ <= 8'h60; s <= 10; t <= 1; end                        // speak external
    2: begin if (i < 16) begin byte_ <= datos[i]; i <= i + 1; s <= 10; t <= 2; end else s <= 3; end
    3: if (!intn) begin nint <= nint + 1; s <= 20; end                   // esperar /INT
       else if (ciclo > 60000000) begin $display("sin /INT: i=%0d", i); s <= 99; end
    4: begin                                                              // estado leido en st
        if (!st[7]) begin $display("FIN: TS=0 tras %0d bytes, %0d interrupciones, ciclo %0d; muestras no nulas %0d", i, nint, ciclo, nz); s <= 99; end
        else begin n <= 0; s <= 5; end
       end
    5: begin if (n < 8) begin byte_ <= datos[i]; i <= i + 1; n <= n + 1; s <= 10; t <= 5; end else s <= 3; end
    10: begin dbus <= byte_; wsn <= 0; s <= 11; end
    11: if (!rdy_ef) begin s <= 12; end
    12: begin if (t2 < 360) t2 <= t2 + 1; else begin t2 <= 0; wsn <= 1; s <= 14; end end
    14: if (t3 < 1200) t3 <= t3 + 1; else begin t3 <= 0; s <= 13; end
    13: s <= (t == 0) ? 1 : (t == 1) ? 2 : (t == 2) ? 2 : 5;
    20: begin rsn <= 0; s <= 21; end
    21: if (!rdy_ef) begin st <= dout; s <= 22; end
    22: begin if (t2 < 360) t2 <= t2 + 1; else begin t2 <= 0; rsn <= 1; s <= 23; end end
    23: begin s <= 4; if (nint < 12) $display("int %0d estado %02X  bytes %0d  talk=%b spen=%b nz=%0d ciclo=%0d", nint, st, i, vsp.m_talkd, vsp.m_spen, nz, ciclo); end
    99: begin $display("max muestras no nulas %0d", nz); fin <= 1; end
    endcase
    if (i >= 390 && s != 99) begin $display("SIN FIN tras 390 bytes, TS sigue a 1; muestras no nulas %0d", nz); s <= 99; end
end
endmodule
