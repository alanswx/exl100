# Exelvision EXL 100 / Exeltel for MiST-family FPGA boards

[![Build](https://github.com/shaeon/exl100/actions/workflows/build.yml/badge.svg)](https://github.com/shaeon/exl100/actions/workflows/build.yml)

*[Leer en español](README_es.md)*

An FPGA implementation of the French **Exelvision EXL 100** (1984) and of its Videotex
sibling, the **Exeltel** (sold in Spain as the **Amper Exeltel-VX**), for the
**Poseidon**, **SiDi**, **Calypso** and **MiST** boards. It runs the original ROMs on both
of the machine's processors and boots Exelbasic, ExelDOS from disk images and the
Exeltel's Videotex terminal software.

![Exelbasic](docs/pantalla_exelbasic.png) ![Amper Exeltel-VX](docs/pantalla_amper_menu.png)

## Features

- **Two TMS7000 processors**, as in the real machine: a TMS7020 that runs BASIC and a
  TMS7041 that owns the keyboard, joysticks, sound and serial port. The TMS7000 core was
  written for this project from the Texas Instruments data manual, cycle-exact, and
  checked instruction by instruction against a reference model.
- **Video**: TMS3556 video processor with its 32 KB VRAM: text (40×25 with attributes,
  mosaic, double size), bitmap and mixed modes, 50 Hz.
- **Keyboard and joysticks over infrared**, as in the original: the PS/2 keyboard is
  turned into MC14497 infrared frames that the TMS7041's own firmware decodes. A
  **Spanish** mapping (what is printed on a Spanish PC keyboard, with dead keys) or the
  original AZERTY by position.
- **Speech**: TMS5220 speech synthesizer (start-up tune, key clicks, `CALL SAY`) and,
  on the Exeltel, phrases from its TMS6100 speech ROM.
- **Storage**: cartridges, `.K7` cassette images, the **EXL135** disk unit (WD1770) with
  `.fd` images in drives A and B, and the **Exelmémoire** battery-backed RAM cartridge,
  saved to the SD card (`EXL100.HD2`).
- **Peripherals**: the **Exelmouse** (the board's PS/2 mouse acting as the MSX mouse it
  was), and the serial printer port on two pins (optional, `PUERTO_IMPRESORA`).
- **Exeltel / Amper**: TMS7040 main CPU, 64 KB paged system ROM, cartridge slot,
  Spanish characters, speech from ROM, and the internal **modem** (TACH06 + MC6850 ACIA)
  as a TTL serial link for a Wi-Fi bridge to a Minitel/Videotex server or a PC
  (optional, `PUERTO_MODEM`).
- **Tools**: TMS7000 disassembler, Teledisk to `.fd` converter, `.K7` inspector, and the
  scripts that build `EXL100.ROM` and the rebuilt TMS7042 firmware.

## The ROMs and the SD card

Copy `sd/EXL100.ROM` and `sd/EXL100.HD2` to the root of the SD card, next to the `.rbf`
for your board. `EXL100.ROM` holds every ROM the core needs (both machines, the disk
unit, the Exelmémoire and the speech ROM); `sd/README.md` explains how it was built,
with the origin and CRC of each part. Step-by-step instructions, in Spanish, are in
`docs/GUIA_DE_USO.md`.

## How it works

**Two processors talking through a mailbox.** The TMS7020 never touches the keyboard or
the sound: it sends commands to the TMS7041 through a pair of latches and gets answers
back with interrupts. The core keeps that split exactly, so the original I/O firmware
does all the work: decoding the infrared keyboard, playing the start-up tune on the
TMS5220, sending the character set to the main CPU at boot.

**The missing Exeltel I/O processor.** Nobody has ever dumped the Exeltel's TMS7042, and
the file that goes around under that name is the EXL 100's TMS7041 with two 1 KB blocks
swapped (which is why MAME stops at a black screen). The core rebuilds it from the good
TMS7041, patched command by command according to what the Exeltel system ROM expects.
With it the Amper boots to its menus, answers the keyboard and speaks. See
`docs/EXELTEL.md`.

**Memory.** On the SiDi, Calypso and MiST, the cartridge, the disk unit RAM and ROM, the
Exelmémoire and the Exeltel system ROM live in SDRAM, with an arbiter that only holds the
CPU when it actually needs data. The Poseidon keeps everything in block RAM.

**Testing.** The whole machine runs in a Verilator testbench with the real ROMs: booting
Exelbasic, typing, loading tapes and disks, ExelDOS, the Exelmémoire, speech and the
Exeltel menus. The development notes (in Spanish) are in `docs/`.

## Status

Work in progress. Known limitations: the Amper's own Spanish speech ROM has not been
dumped, so the Exeltel speaks French; the 64 KB Exelmémoire is not emulated (the 16 KB
one is); the modem's analogue V.23 side is replaced by a serial link, without dialling.

## Building

Run `build_all.bat` (Windows) or `build_all.sh` (Linux) to build every board, or open the
project for your board (`poseidon/`, `sidi/`, `calypso/`, `mist/`) in Quartus and compile:
Quartus 13.1 for the MiST (Cyclone III), 17.0 for the rest. GitHub Actions builds all
four boards on every push and publishes a release for every `v*` tag. The testbenches
run with `make` in `test/`. The documentation in `docs/` is in Spanish.

`common/` contains a copy of the MiST modules, included as a plain folder rather than a
submodule.

## Credits

This core stands on the work of many people. Thank you all.

**Code used in the core**

- **TMS5220** speech synthesizer in VHDL: d18c7db
  ([TMS5220_FPGA](https://github.com/d18c7db/TMS5220_FPGA)). GPL v3 or later.
- **fdc1772** floppy controller and floppy model: Till Harbaum and Gyorgy Szombathelyi
  (gyurco), from [mist-devel](https://github.com/mist-devel). GPL v3 or later.
- **MiST modules** (`user_io`, `data_io`, `mist_video`, OSD, scandoubler and related):
  Till Harbaum, Gyorgy Szombathelyi (gyurco) and the MiST community. GPL v3 or later.
- SDRAM controller: from the NewBrain and FP-1100 cores by the same author.

**References and inspiration**

- **MAME** `exelv` driver (the MAME team): memory map, mailbox protocol and ROM sets.
- **DCexel** and **DCexeltel** by Daniel Coulom (dcexel.free.fr): documentation,
  manuals, the disk and Exelmémoire ROMs, and the Exeltel character set.
- The **Exelvision** website at ti99.com: schematics of the EXL 100, the EXL135 and the
  Exeltel, and the history of the machines.
- **TOSEC** (Exelvision EXL 100): cartridges, cassettes and disks.
- Gregory (Torlus), who dumped the TMS7041 in 2009.
- Texas Instruments: TMS7000 family data manual, TMS3556 and TMS5220 data sheets.
- The FP-1100, NewBrain and Aleste 520EX cores by the same author, whose structure this
  core follows.

## Thanks

To the **Retro-Wiki FPGA-dev Team**, especially **Ron, Manuel (teiram), Somhi, Roderick,
Rampa, Kyp and Benito**, for their help and patience.

## AI assistance and resources

Parts of this core were developed with the assistance of Claude (Anthropic), used for
code, testbenches, simulation and documentation. Access to Claude was provided by
Advanced Computer Trading, S.L. (actsl.com), which also authorises the publication of
this work under the license below. All design decisions, integration, testing on real
hardware and final review were carried out by the author, Shaeon (Carlos Palmero).

## License

Copyright (C) 2026 Shaeon (Carlos Palmero).

This program is free software: you can redistribute it and/or modify it under the terms
of the **GNU General Public License** as published by the Free Software Foundation,
either **version 3** of the License, or (at your option) any later version. See
[LICENSE](LICENSE).

Version 3 is required because some of the included modules (the MiST modules, fdc1772
and the TMS5220) are licensed under GPL v3 or later. Third-party files keep their own
copyright notices and licenses. The ROMs in `sd/` and `roms/` are the property of their
respective copyright holders and are not covered by this license.

## Disclaimer

This project is provided **"as is", without warranty of any kind**, express or implied,
including but not limited to the warranties of merchantability and fitness for a
particular purpose. In no event shall the authors or contributors be liable for any
claim, damages or other liability arising from the use of this software, of the hardware
it runs on, or of any connected equipment. Use it at your own risk.

Exelvision, EXL 100, Exeltel and Amper are trademarks of their respective owners. This
project is not affiliated with or endorsed by them.
