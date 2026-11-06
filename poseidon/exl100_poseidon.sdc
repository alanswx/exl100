# Restricciones de tiempo del EXL 100 en Poseidon
create_clock -name "CLOCK_50" -period 20.000 [get_ports {CLOCK_50}]
create_clock -name {SPI_SCK}  -period 41.666 [get_ports {SPI_SCK}]
derive_pll_clocks -create_base_clocks
derive_clock_uncertainty
set_clock_groups -asynchronous -group [get_clocks {SPI_SCK}] -group [get_clocks {pll|altpll_component|auto_generated|pll1|clk[*]}]
set_false_path -to [get_ports {VGA_* LED I2S_* SDRAM_*}]
set_false_path -from [get_ports {SPI_* CONF_DATA0 AUDIO_IN}]
