// Sustitutos de primitivas de Quartus para simular con Verilator
module altddio_out #(parameter extend_oe_disable="", intended_device_family="", invert_output="", lpm_hint="", lpm_type="", oe_reg="", power_up_high="", width=1)
 (input [0:0] datain_h, input [0:0] datain_l, input outclock, output [0:0] dataout, input aclr, aset, oe, outclocken, sclr, sset);
 assign dataout = outclock ? datain_h : datain_l;
endmodule
