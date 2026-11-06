# Restricciones de tiempo del EXL 100 en la SiDi (como el FP-1100)
create_clock -name "CLOCK_27" -period 37.037 [get_ports {CLOCK_27}]
create_clock -name {SPI_SCK}  -period 41.666 [get_ports {SPI_SCK}]
derive_pll_clocks -create_base_clocks
# SDRAM_CLK = clk_sys (c1) invertido por el registro DDR del pin
create_generated_clock -name sdram_clk -source [get_pins {pll|altpll_component|auto_generated|pll1|clk[1]}] -invert [get_ports {SDRAM_CLK}]
derive_clock_uncertainty
set_clock_groups -asynchronous -group [get_clocks {SPI_SCK}] -group [get_clocks {pll|altpll_component|auto_generated|pll1|clk[*] sdram_clk}]
set_input_delay  -clock [get_clocks {sdram_clk}] -max 6.4 [get_ports SDRAM_DQ[*]]
set_input_delay  -clock [get_clocks {sdram_clk}] -min 3.2 [get_ports SDRAM_DQ[*]]
set_output_delay -clock [get_clocks {sdram_clk}] -max 1.5 [get_ports {SDRAM_D* SDRAM_A* SDRAM_BA* SDRAM_n* SDRAM_CKE}]
set_output_delay -clock [get_clocks {sdram_clk}] -min -0.8 [get_ports {SDRAM_D* SDRAM_A* SDRAM_BA* SDRAM_n* SDRAM_CKE}]
set_false_path -to [get_ports {VGA_* LED AUDIO_L AUDIO_R}]
set_false_path -from [get_ports {SPI_* CONF_DATA0 AUDIO_IN}]
