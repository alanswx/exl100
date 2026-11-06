# roms/ (simulación y precarga / simulation and preload)

La ROM que va en la tarjeta SD es `../sd/EXL100.ROM` (ver `../sd/README.md`).
Aquí solo están las piezas que usan el banco de pruebas y la precarga de la
Poseidon (BRAM); las regenera `tools/hacer_rom.py`.

| Fichero | Contenido |
|---------|-----------|
| `tms7020_7040.hex` | ROMs internas de la CPU principal: banco 0 = TMS7020 (EXL 100), banco 1 = TMS7040 (Exeltel) |
| `tms7041_7042.hex` | ROMs de la CPU de E/S: TMS7041 y TMS7042 reconstruido |
| `cartucho.hex`, `EXELBASIC.ROM` | Cartucho Exelbasic (32256 bytes, 0200-7FFF) |
| `exeldisk.hex`, `EXELDISK.ROM` | ROM de arranque de la unidad EXL135 v2.0 (8 KB) |
| `cros.hex`, `EXELMEMOIRE.ROM` | ROM CROS de la Exelmémoire 16K (8 KB) |
| `sistema_exeltel.hex` | ROM de sistema del Exeltel/Amper (64 KB) |
| `vozrom.hex` | ROM de voz del Exeltel (TMS6100, 16 KB) |
| `TMS7042.ROM` | CPU de E/S del Exeltel reconstruida (`tools/hacer_7042.py`) |

Los `.hex` llevan un byte por línea.

The SD card ROM is `../sd/EXL100.ROM`. This folder holds the pieces used by the
testbench and by the Poseidon BRAM preload; `tools/hacer_rom.py` regenerates them.
