# Pruebas del TMS7000
#   make cpu SEM=3 N=400   programa aleatorio con semilla 3: core vs modelo Python
#   make cpus              20 semillas seguidas
RTL := ../rtl
SEM ?= 1
N   ?= 400
# X2=1: variante 70x2 (RAM 256, ROM 4K)
X2  ?= 0
ifeq ($(X2),1)
DEF := -DX2
ROMB := 0xF000
else
DEF :=
ROMB := 0xF800
endif
build/tb_tms7000$(X2): tb_tms7000.v $(RTL)/tms7000.v
	@mkdir -p build
	@iverilog -g2012 $(DEF) -o $@ tb_tms7000.v $(RTL)/tms7000.v
cpu: build/tb_tms7000$(X2)
	@python3 gen_prog.py build/prog.bin $(SEM)
	@python3 -c "d=open('build/prog.bin','rb').read(); open('prog.hex','w').write('\n'.join('%02x'%b for b in d))"
	@python3 tms7000_ref.py build/prog.bin $(ROMB) $(N) > build/ref.txt
	@vvp -n build/tb_tms7000$(X2) +N=$(N) | grep -v "^VCD" > build/dut.txt
	@python3 compara.py build/ref.txt build/dut.txt $(SEM)
cpus:
	@for s in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do $(MAKE) -s cpu SEM=$$s N=$(N) X2=$(X2); done
clean:
	rm -rf build prog.hex

VFLAGS := -Wno-fatal -Wno-WIDTH -Wno-CASEINCOMPLETE -Wno-UNUSED -Wno-DECLFILENAME -Wno-PINCONNECTEMPTY -Wno-TIMESCALEMOD --public-flat-rw
sistema_voz:
	verilator $(VFLAGS) -Wno-fatal -DSDRAM -DCLK29 -DCONVOZ --Mdir obj_voz --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv sdram_modelo.v stubs_quartus.v tms5220_synth.v $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v $(RTL)/exl_mem.v $(RTL)/exl_sdram.v tb_sistema.cpp
sistema_sdram29:
	verilator $(VFLAGS) -Wno-fatal -DSDRAM -DCLK29 --Mdir obj_sdram29 --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv sdram_modelo.v stubs_quartus.v $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v $(RTL)/exl_mem.v $(RTL)/exl_sdram.v tb_sistema.cpp
sistema_sdram:
	verilator $(VFLAGS) -Wno-fatal -DSDRAM --Mdir obj_sdram --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv sdram_modelo.v stubs_quartus.v $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v $(RTL)/exl_mem.v $(RTL)/exl_sdram.v $(RTL)/exl_vsm.v $(RTL)/exl_modem.v $(RTL)/exl_raton.v $(RTL)/exl_uart_tx.v $(RTL)/exl_memoire_sd.v tb_sistema.cpp
sistema_ext:
	verilator $(VFLAGS) -DMEMEXT --Mdir obj_ext --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v tb_sistema.cpp
sistema:
	verilator $(VFLAGS) --Mdir obj_sis --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v $(RTL)/exl_memoire_sd.v $(RTL)/exl_raton.v $(RTL)/exl_uart_tx.v $(RTL)/exl_modem.v $(RTL)/exl_vsm.v tb_sistema.cpp


sistema_voz_bram:
	verilator $(VFLAGS) -DCONVOZ '-DSISHEX="build/sistema_prueba_voz.hex"' --Mdir obj_vb --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v $(RTL)/exl_memoire_sd.v $(RTL)/exl_raton.v $(RTL)/exl_uart_tx.v $(RTL)/exl_modem.v $(RTL)/exl_vsm.v tms5220_synth.v tb_sistema.cpp

sistema_cartxt:
	verilator $(VFLAGS) '-DCARTHEX="build/cart_xt.hex"' --Mdir obj_cx --cc --exe --build -O2 --top-module tb_sistema tb_sistema.sv $(RTL)/exl100.v $(RTL)/tms7000.v $(RTL)/tms3556.v $(RTL)/exl_ir_tx.v $(RTL)/exl135.v $(RTL)/fdc1772.v $(RTL)/floppy.v $(RTL)/exl_k7.v $(RTL)/exl_memoire_sd.v $(RTL)/exl_raton.v $(RTL)/exl_uart_tx.v $(RTL)/exl_modem.v $(RTL)/exl_vsm.v tb_sistema.cpp
