# Exelvision EXL 100 para FPGA (Poseidon / MiST)

[![Build](https://github.com/shaeon/exl100/actions/workflows/build.yml/badge.svg)](https://github.com/shaeon/exl100/actions/workflows/build.yml)

Core del ordenador frances Exelvision EXL 100 (1984): dos TMS7000 de Texas
Instruments (TMS7020 principal y TMS7041 de E/S) unidos por un mailbox, VDP
TMS3556 con 32K de VRAM, teclado y mandos por infrarrojos, cartuchos ROM,
cassette y sintetizador de voz TMS5220.

Estado (v0.3): arranca Exelbasic con las ROMs reales, pantalla de texto y
mixto, teclado PS/2 y mandos por los canales del MC14497, cintas .K7 y unidad
de disquetes EXL135 (WD1770, dos unidades) con imagenes .fd desde la SD. Sin voz
(el TMS5220 es un sustituto minimo), sin
Exelmemoire.

## Cintas (.K7)

1. OSD: "Load tape" con un .K7 (no reinicia la maquina).
2. En Exelbasic: `LOAD "1.NOMBRE"` (1 = cassette; el separador es un PUNTO)
   y ENTER. La barra de estado pide `ESC -> Lect.`: pulsa ESC.
3. OSD: "Tape play/pause". La barra muestra `Lect.NOMBRE`; al acabar, `RUN`.

El nombre son 4 caracteres; `tools/k7_info.py fichero.k7` lista los bloques
de una cinta. "Tape stop & rewind" vuelve al principio. La cinta se oye
(mas baja) mientras suena, salvo con "Tape sound" = Off en el OSD, y el LED
se enciende.

Un .K7 es el flujo de bytes de la cinta: bloques con guia de 255 x `55`,
sincronismo `70`, cabecera de 9 bytes (nombre al reves, tipo, fin y
principio) y fin - principio + 3 bytes. `rtl/exl_k7.v` lo modula como la
rutina TRAP 14 de la ROM: MSB primero, 2 ciclos por bit, semiperiodos de
~395 us (0) y ~203 us (1), y una pausa de 1 s entre bloques.

## Disquetes (EXL135)

1. OSD: "EXL135 disk unit" = On y reset. Arranca el bootstrap del EXL135
   ("EXL100 SYSTEM / BOOT V2.0").
2. OSD: "Disk A:" con una imagen .fd y pulsar una tecla.

Formato .fd: imagen cruda de 655360 bytes = 80 pistas x 2 caras x 16
sectores (numerados 0-15) x 256 bytes, ordenada pista 0 cara 0, pista 0 cara
1, pista 1 cara 0... Las imagenes Teledisk del TOSEC se convierten con
`tools/td0_a_fd.py fichero.td0 fichero.fd` (solo TD0 sin compresion
avanzada, que son todas las del TOSEC).

Con el EXL135 activo el area 0200-7FFF es la RAM de 32K de la unidad (o su
ranura de cartucho, segun pagine el DOS); el cartucho cargado en el core
hace de cartucho de la ranura del EXL135.

## Ficheros

    rtl/tms7000.v      TMS7020/7040/7041/7042: ciclos exactos, puertos, timer,
                       interrupciones, puerto serie basico, instruccion LVDP
    rtl/tms3556.v      TMS3556 segun el "TMS3556 Family Users Manual" (1984)
    rtl/exl_ir_tx.v    emisor MC14497 virtual (tramas del teclado y mandos)
    rtl/exl_ps2.v      teclado PS/2 -> canal MC14497
    rtl/exl100.v       la maquina: CPUs, mailbox, TAL004, SRAM, cartucho, VDP, IR
    rtl/exl135.v       unidad de disquetes: latch, ROM de arranque, RAM 40K, WD1770
    rtl/fdc1772.v      WD1770 (Till Harbaum/gyurco, GPL), con el tipo IMG_EXL anadido
    rtl/exl_k7.v       reproductor de cintas .K7
    rtl/exl_memoire_sd.v la RAM de la Exelmemoire en la SD (EXL100.HD2, como el CMOS del Aleste)
    rtl/exl_raton.v    Exelmouse: el raton PS/2 como raton MSX (EXL 100 en 0133, Exeltel en 0131/0132)
    rtl/exl_uart_tx.v  serie del 7041 (impresora) por un pin, macro PUERTO_IMPRESORA
    sd/                EXL100.HD2 vacio para la raiz de la SD
    tools/             desensamblador TMS7000, conversor TD0 -> FD, k7_info.py
    rtl/exl100_top.sv  top MiST (PLL 29 MHz, user_io, data_io, mist_video)
    rtl/exl_sdram.v    controlador de SDRAM (el de NewBrain/FP-1100), solo SiDi
    poseidon/          proyecto Quartus para Poseidon (EP4CGX150), todo en BRAM
    sidi/              proyecto Quartus para SiDi (EP4CE22): cartucho, EXL135 y
                       cinta en la SDRAM (macro MEM_SDRAM)
    mist/              proyecto Quartus para MiST (EP3C25, 27 MHz, sin entrada
                       de audio: cintas solo como .K7), MEM_SDRAM
    calypso/           proyecto Quartus para Calypso (10CL025, reloj de 12 MHz,
                       VGA de 4 bits, SDRAM sin A12): igual que la SiDi, MEM_SDRAM
    test/              pruebas: modelo de referencia del TMS7000, perifericos,
                       sistema completo en Verilator con volcado de pantalla
    docs/              notas tecnicas (ver FICHA_TECNICA_EXELVISION.md)

## ROMs

`EXL100.ROM` = `exl100in.bin` (2K, TMS7020) + `exl100_7041.bin` (4K, TMS7041)
del romset `exl100` de MAME, opcionalmente seguidos de un cartucho (rellenado
a 32256 bytes) y del bootstrap del EXL135 (8K). `roms/EXL100.ROM` es esa
version completa con Exelbasic: copiala en la RAIZ de la SD con el nombre
EXL100.ROM (el firmware la busca por el nombre del core, el primer campo de
CONF_STR, "EXL100"). En la SiDi, la Calypso y la MiST es necesaria para arrancar en el
BASIC. Los cartuchos (`.rom`/`.bin` de
32256 bytes, mapeados en 0200-7FFF) se cargan desde el OSD.

## Compilar

Todo lo necesario va en el repositorio (incluidos `common/mist-modules` y,
mientras dure el desarrollo, las ROMs en `roms/`, precargadas en la BRAM):

    cd poseidon && quartus_sh --flow compile exl100_poseidon
    cd sidi     && quartus_sh --flow compile exl100_sidi
    cd calypso  && quartus_sh --flow compile exl100_calypso
    cd mist     && quartus_sh --flow compile exl100_mist

o abrir `poseidon/exl100_poseidon.qpf` en Quartus 22.1 Lite. El .rbf queda en
`poseidon/output_files/`.

## Referencias

TMS7000 Family Data Manual (TI 1986); TMS3556 Family Users Manual (M.
Goddard, TI 1984); documentacion tecnica de Exelvision (1986); esquemas del
EXL 100 (ti99.com/exelvision); MAME src/mame/ti/exelv.cpp y los
desensamblados comentados del emulador exl100 (G. Fetis, SourceForge).

## Compilar todas las placas

    build_all.bat                 (Windows: las cuatro placas)
    build_all.bat calypso sidi    (solo las indicadas)
    ./build_all.sh                (Linux; rutas de Quartus por variables Q13/Q17)

MiST con Quartus 13.1; SiDi, Poseidon y Calypso con 17.0.
Los .rbf y los logs quedan en releases/.

## GitHub Actions

`.github/workflows/build.yml` compila las cuatro placas en cada push y pull request
(imágenes Docker `raetro/quartus`: MiST con 13.1; SiDi, Poseidon y Calypso con 17.0) y deja los `.rbf` como artefactos, con el resumen de ocupación en la página de la
ejecución. Al subir una etiqueta `v*` crea la release con los cuatro `.rbf`,
`EXL100.ROM`, `EXL100.HD2` y la guía:

    git tag v0.4
    git push origin v0.4
