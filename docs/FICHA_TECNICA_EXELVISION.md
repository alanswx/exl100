# Exelvision EXL 100 / Exeltel — Ficha técnica para el core FPGA

Recopilación inicial (7 oct 2026). Fuentes: hilos de retrowiki.es, ti99.com/exelvision (Fabrice Montupet), dcexel.free.fr (Daniel Coulom), driver MAME `src/mame/ti/exelv.cpp`, "Doc. technique Exelvision" (1986) y "TMS3556 Family Users Manual" (M. Goddard, 1984).

---

## 1. Visión general

| | EXL 100 (1984) | Exeltel (1986) / Amper Exeltel (España) |
|---|---|---|
| CPU principal | TMS7020 (variante Exelvision), 4,9152 MHz cristal → 2,4576 MHz interno | TMS7040 (variante), cristal 9,8304 MHz /4 |
| CPU de E/S | TMS7041 (ROM interna 4 KB) | TMS7042 |
| RAM CPU | 2 KB SRAM (TMM2016) en C000-C7FF | 2 KB SRAM (OKI M2128) + ROM sistema 64 KB (D21512) |
| ROM | 2 KB interna TMS7020 (monitor) + 4 KB interna TMS7041 | 4 KB interna TMS7040 + 64 KB ROM sistema paginada |
| VDP | TMS3556 + 32 KB DRAM (8× TMS4408 4 bits) — PCB preparada para 64 KB | TMS3556 + VRAM (2× TMS4464) |
| Voz | TMS5220C (sin ROM de voz) | TMS5220C + ROM de voz TMS6100 CM62058/CM62312 |
| Glue | Gate array TI **TAL004** (o Thomson EFGG011): decodificación de direcciones + control del VDP | 2× gate array TAHC06 (CF34021, CF34033) |
| Entrada | Teclado + 2 joysticks por **infrarrojos** (MC14497 en cada emisor) | Teclado IR inalámbrico |
| Módem | No (opcional Exelmodem en port Modem) | Interno V.23 (TCM3105) + UART EF38A50 |
| Vídeo | DB15 → Euroconector RGB + sync (SECAM en la versión RF) | Idem |
| Alimentación | Interna 220 V, trafo 8 V/17 V, reguladores 7805/7812/7905/7912 | |

**Arquitectura "tipo TI-99/4A"**: muy poca RAM de CPU; el programa de usuario (BASIC, LOGO, ensamblador) vive en la **VRAM del VDP** y se accede a través de los puertos del TMS3556. La CPU tiene una instrucción microcodificada custom **LVDP** (reemplaza a SWAP, opcode D7 00 / D7 28 según DCexel) que lee un byte del puerto de lectura de VRAM.

La máquina es **biprocesador**: TMS7020 (principal) y TMS7041 (E/S). El 7041 no es accesible por el usuario; se comunica con el 7020 por un "buzón" (mailbox) hecho con dos 74LS374 (WX318 / WX319) y líneas de handshake.

---

## 2. Mapa de memoria de la CPU principal (TMS7020, modo Full Expansion)

```
0000-007F  RAM interna TMS7020 (128 bytes, registros R0-R127, pila)
0080-00FF  reservado
0100-010B  puertos internos (P0-P11): A/B/C/D, timer, control
           P4 (0104) = puerto A    P6 (0106) = puerto B (bit 2 = page select bit 0)
010C-01FF  puertos externos (decodificados por el TAL004):
  0124 (P36)  TMS3556 lectura VRAM (MAME)
  0125 (P37)  TMS3556 lectura registro
  0128 (P40)  TMS3556 lectura initptr
  012D (P45)  TMS3556 escritura registro/control
  012E (P46)  TMS3556 escritura VRAM
  0130 (P48)  MAILBOX 7020<->7041 (lectura WX319 / escritura WX318)
  0131/0132   puerto serie (modem port)
  0138 (P56)  lectura = set page bit 1 / escritura = clear   (?)
  0139 (P57)  lectura = set page bit 2 / escritura = clear   (?)
  0140 (P64)  bit 6 = habilita page bits 1 y 2                (?)
  0140-014F   controlador de disquete (EXL135) según tabla ti99.com
0200-7FFF  cartucho ROM (hasta 32 KB; imágenes de 32256 bytes = 0200-7FFF) / ROM sistema Exeltel (2 páginas)
8000-BFFF  libre para extensiones (RAM 16 KB de la Exelmémoire; bootstrap/DOS en EXL135)
C000-C7FF  SRAM 2 KB (variables sistema, pila flotante, teclas programables)
C800-CFFF  no usado
D000-EFFF  libre (ROM 8 KB "CROS" de la Exelmémoire / ROM DOS del EXL135)
F000-F7FF  (ROM interna 4 KB TMS7040 en Exeltel)
F806-FFFF  ROM interna 2 KB TMS7020  (los 6 primeros bytes faltan en la variante Exelvision)
```

Señales del esquema simplificado: `RAMOE/RAMWE` (2K×8 en C000-C7FF), `ROMOE/ROMCS` → port cartucho, `VDPBUSEN`, `MBW/MBRD` (mailbox), `MDMENI/MDMENZ` (modem port), `ALATCH, R/W, CLOCKOUT, ENABLE` desde la CPU al TAL004.

### VRAM (TMS3556, 32 KB)
```
0000-04FF  generador de caracteres 0 (ASCII/Basic)   CALL COLOR("0")
0500-09FF  generador transparente (doble alto/ancho) CALL COLOR("1")
0A00-0EFF  generador 1 (gráficos redefinibles)
0F00-...   programa Basic (DYNBAS), variables, zona libre, tabla de nombres
...-7FFF   memoria de pantalla (BAPPA)   — en modo gráfico la dirección cambia
```

---

## 3. CPU TMS7020 / TMS7041 (familia TMS7000)

- 8 bits, 128 bytes RAM interna usados como fichero de registros (R0=A, R1=B), pila en RAM interna, 64 KB de espacio.
- Reloj: cristal 4,9152 MHz, **dividido por 2 internamente** (DCexel: CPU 2455 kHz; el timer sigue a 4910 kHz).
- Interrupciones: INT1, INT2 (timer), INT3. En el EXL100: **INT1 del 7020 = aviso del 7041** (mailbox); INT2 = timer; INT3 = reservado (modem). En el 7041: INT1 = PLL NE567 28,437 kHz (teclado + joystick naranja), INT3 = NE567 20 kHz (joystick blanco).
- Variante Exelvision: SWAP → LVDP (lectura VRAM). Los opcodes exactos están comentados en MAME (`TMS7020_EXL`) y en el changelog de DCexel ("instruction microcodée d700 / d728").
- Documentación: `TMS7000.pdf` (datasheet), `TMS7000_tech1986.pdf` (Family Data Manual, completo, 20 MB), `TMS7000_Family_Microarchitecture-1982.pdf` (**microarquitectura — útil para un core ciclo a ciclo**), ensamblador Exelmax y libro Glajean.

### Puertos del TMS7020 (según MAME / esquema)
| Pin | Función |
|---|---|
| A0 (in) | REV3 ← 7041 B7 (handshake "byte disponible") |
| A4 (in) | entrada cassette |
| B0 (out) | REV2 → 7041 A2 |
| B1 (out) | REV4 → 7041 A4 |
| B3 (out) | salida cassette (también va al audio del euroconector → se usa como DAC de 1 bit para música) |

### Puertos del TMS7041 (CPU de E/S)
| Puerto | Función |
|---|---|
| A0/A1 | NDSR / MDTR serie (modem port) |
| A2, A4 | ← 7020 B0/B1 (REV2/REV4) |
| A3 | TMS5220 /INT |
| A5, A6 | RXD, SCLK serie |
| A7 | TMS5220 READY |
| B0, B1 | TMS5220 /WS, /RS |
| B2 | → 7020 INT1 (flanco de bajada) |
| B3 | TXD serie |
| B4 | TP3 (ajuste joystick) |
| B5 | REV5 = /OE del latch WX318 (lee lo que escribió el 7020) |
| B6 | REV6 = clock del latch WX319 (publica byte para el 7020) |
| B7 | → 7020 A0 (REV3) |
| C0-C7 | bus de datos del mailbox (WX318/WX319) |
| D0-D7 | bus de datos del TMS5220 (invertido bit a bit: D0=D7…) |

### Protocolo mailbox (resumen de la Doc. technique 1986 y MAME)
El 7020 escribe un **código de función** en P48 (0130) y, si procede, bytes de datos. El 7041 responde por INT1 con un código de función + datos. Tablas completas en `mame/exelv.cpp` (cabecera) y en la Doc. technique, pág. 3-4:

- 7041→7020: 01/02 recepción joystick 0/1, 03/04 buffer de voz low/end, 05 serie, 07 pantalla de intro (logo), 08 7041 inicializado, 09/0A serie lista/no lista, 0B screen off, 0C-0F sólo Exeltel (ROM 6100, CRC, código de país).
- 7020→7041: 00 reset, 02/03 leer joystick, 04/05/06 serie, 08/09/0A sintetizador, 0B generador estándar, 0D enviar logo, 0F-17 sólo Exeltel.

La ROM del 7041 contiene el jingle y el logo "papillon" de arranque sin cartucho.

---

## 4. VDP TMS3556

- Evolución del TMS3536 (desarrollado por TI en Niza). Cristal 18 MHz (MAME); TP5 debe medir 15,625 MHz (?); un segundo oscilador OBE a 7,25 MHz para la base de tiempos.
- VRAM **DRAM** refrescada por el propio VDP (de ahí que la CPU no pueda direccionarla). Interfaz CPU por 8 puertos (lectura/escritura de registro, VRAM con autoincremento, initptr).
- Modos:
  - **Texto**: 25 líneas × 40 columnas (24 útiles + línea de estado), 128 caracteres redefinibles, atributos (parpadeo, doble alto/ancho, subrayado, rejilla), 2000 bytes.
  - **Gráfico/bitmap**: 320 × 250, 8 colores **por píxel sin restricciones**, 30.500 bytes.
  - **Mixto**: líneas de texto (10 líneas gráficas) + bloques gráficos.
  - Videotex (Minitel) en Exeltel.
- 50 Hz. Salida RGB + sync por DB15. Paleta RGB 3 bits.
- Registros (nombres de MAME): POINTER, COL, ROW, STAT, CM1-CM4; dirección: BAMT, BAMP, BAPA, BAGC0-3, BAMTF.
- **MAME admite que su emulación es "guesswork"**: usar el `tms3556-user-manual.djvu` (183 pág.: arquitectura interna, registros, DMA, time base, timing de acceso) como referencia principal. Datasheet corto en `tms3556-datasheet.pdf`, el TMS3536 preliminar en `3536.pdf`.

---

## 5. Entrada: teclado y joysticks por infrarrojos

- Cada emisor lleva un **Motorola MC14497** (controlador de mando a distancia): matriz de hasta 62 teclas, **una sola tecla a la vez** (los modificadores se pulsan y sueltan antes). Pila de 9 V.
- Portadora: teclado y joystick naranja **28.437 Hz**; joystick blanco **20 kHz**. Receptor: fotodiodo TIL100 → preamp TEA1009 → 2× PLL NE567 (uno por frecuencia) → INT1 / INT3 del TMS7041.
- Trama MC14497 (según MAME, tiempos de datasheet): pulso AGC 540 µs + gap 2840 µs, bit de start, 6 bits de datos LSB primero codificados bifase (540/590 µs), se repite cada ~90 ms mientras la tecla está pulsada; al soltar envía el canal 62.
- Teclados: "Junior" (61 teclas de goma, AZERTY), "Pro" mecánico, variante con comandos Basic, árabe, y el **español con Ñ** (Amper). Layout preliminar en MAME (X0-X7).
- Joysticks: palanca 8 direcciones + 2 disparos + teclado numérico tipo teléfono.
- Para el core: lo natural es **sustituir el enlace IR** y entregar al TMS7041 (o a una capa HLE) los códigos de canal MC14497 desde un teclado PS/2/USB.

---

## 6. Almacenamiento y puertos

### Cassette
- DIN 5 (bajo la máquina). **940 baudios**. Salida 0 dB (775 mV), entrada 100 kΩ. Sin control de motor.
- Lo maneja directamente el 7020: salida B3, entrada A4 (comparador Mx511). Las interrupciones del timer + bit 3 se usan también para generar música.
- Formato de imagen en emuladores: `.k7` (DCexel). Hay centenares de títulos en cinta (ver `retrowiki/ti99com_cassettes.txt`).

### Cartucho ROM ("port module")
- Tamaño tarjeta de crédito, COB. Conector 2×14: NROMCS, NROMOE, AD0-AD14, DB0-DB7, +5 V, SPARIN7 (versión B).
- Mapeado en **0200-7FFF**. Imágenes MAME: 8 KB, 16 KB, 32256 bytes (0x7E00) y 32 KB.
- Software list MAME (`mame/exl100.xml`, 16 títulos): exelbas, exelbasp, exelmax, exeldrum, exelogo, exeltext, exlpaint, exlmodem, capmenkr, guppy, imagix, pindo, quizzy, tennis, virus, wizord. Estado en MAME: Exelbasic funciona; la mayoría de juegos arrancan con corrupción de vídeo (VDP incompleto).

### Port RAM/CPU (CRAM) — parte trasera
- 2×19 pines: AD0-AD15, DB0-DB7, R/NW, NENABLEB, NRSTB, NXMB*, ALATCH (vB), ±5/±12 V. Es el **bus completo de la CPU**.
- **Exelmémoire 16 KB**: 2× D4364 CMOS RAM con pila CR2025 + ROM 8 KB "CROS" (RAM disk y comandos Basic extra: CALL SAY, CIRCLE, FILL…). RAM en 8000-BFFF, ROM en D000-EFFF. Versión 64 KB sólo Exeltel (dos unidades A/B; obligatoria en el Amper).
- **EXL135 / Exeldisk / Exelpro**: controlador **WD1770/WD1772**, 1 o 2 unidades 3,5" DD, 80 pistas × 16 sectores × 256 bytes × 2 caras = **640 KB**. 40 KB SRAM (5× HM6264): 32 KB usuario 0720-7FFF (sic) y 4 KB DOS en D000-EFFF; ROM bootstrap 8 KB (v1.2 a v2.0; dumps en `roms/`). Registros del FDC en 0140-014F. ExelDOS. Lleva su propio port de cartucho (con el EXL135 no debe haber cartucho en el EXL100). Esquemas en `esquemas/schem_exl135_*.gif`.

### Port MODEM (Videotex) — parte trasera
- 2×25 pines: RXD/TXD/SCLK/DSR/DTR (serie del 7041), DB0-DB7, bus de VRAM (D0-D7, NCAS, R/NW, HMP, HIZ, SCT, VIDEO), PERIPH ENABLE 1/2, ±5/±12 V. Aquí se conectan Exelmodem, Exeldrums, interfaz serie/paralelo, multifunción (serie + ratón + Centronics), Exelmouse (ratón MSX + 74LS244 + 6 resistencias).

### Vídeo DB15
1 commutación lenta, 2 audio, 3 vídeo compuesto, 4 commutación rápida, 5 sync (vídeo en EXL100 / compuesto en Exeltel), 6 B, 7 G, 8 R, 9-15 masa. Cable DB15 → SCART.

---

## 7. ROMs disponibles

| Fichero | Tamaño | Qué es | CRC32 (MAME) |
|---|---|---|---|
| exl100_7020.rom / exl100in.bin | 2 KB | ROM interna TMS7020 (monitor) | 049109a3 |
| exl100_7041.bin (sólo en MAME) | 4 KB | ROM interna TMS7041 (E/S, logo, jingle) | 38f6fc7a |
| exeltel_7040.rom | 4 KB | ROM interna TMS7040 | 2792f02f |
| exeltel_7042.bin (MAME, bad dump) | 4 KB | ROM interna TMS7042 | a0163507 |
| exeltel14.bin / amper.bin (MAME) | 64 KB | ROM sistema Exeltel francés v1.4 / Amper español | 52a80dd4 / 45af256c |
| cm62312.bin (MAME) | 16 KB | ROM de voz TMS6100 | 93b817de |
| exelmemoire_16k.rom / _64k.rom | 8 KB | ROM CROS de la Exelmémoire | — |
| exeldisk_120/131/150/200.rom | 8 KB | bootstrap del EXL135/Exeldisk | — |
| exeldrums.rom | 32 KB | cartucho Exeldrums | — |

Los `.rom` de la tabla sin CRC están en `roms/` (de dcexel.free.fr). Los demás se consiguen con el romset de MAME (`exl100.zip`, `exeltel.zip`).

---

## 8. Emuladores de referencia

- **DCexel** (Windows, Daniel Coulom, última 2024.05.12, sin fuentes): el más completo — EXL100, Exeltel, VS, VX/Amper, Comtel, Exelmémoire 16/64K, cassette, Exeldisk, Exelmouse, Exeldrums, TMS5220. Incluye debugger. Su changelog revela detalles (frecuencia CPU 2455 kHz, opcodes LVDP, bit 1 de R2 = "speech en curso", R32 fin de cassette…).
- **MAME** `exl100` / `exeltel` (GPL, fuentes): TMS7000 completo, TMS3556 aproximado, 7041 emulado con su ROM real, teclado IR a nivel de trama MC14497, cassette. Exeltel no arranca (falta dump bueno del 7042).

---

## 9. Qué no existe todavía (trabajo del core)

- No hay ningún core FPGA de Exelvision (MiSTer u otros) ni implementaciones HDL públicas del **TMS7000** ni del **TMS3556**. Hay que escribirlos.
- Bloques a diseñar: TMS7000 (×2, con ROM interna y puertos; el 7041 podría correr su ROM real), TMS3556 + VRAM, TAL004 (decodificación), mailbox 74LS374, TMS5220C (existen núcleos para arcades — p. ej. del MiSTer de Star Wars/Q*bert), receptor IR → decodificador MC14497 virtual, cassette, cartucho, Exelmémoire, WD1770 (ya hay cores).
- Puntos oscuros a verificar: paginación de ROM (P56/P57/P64), frecuencias exactas del VDP, timing de los puertos del VDP respecto a la CPU, decodificación completa del TAL004 (los esquemas A/B muestran la lógica).

---

## 10. Contenido del paquete

```
esquemas/      EXL100 (8 hojas + placa + pinouts), Exeltel (7 hojas), EXL135/Exeldisk
datasheets/    TMS7000 (3 docs), TMS3556 user manual (djvu) + datasheet, TMS3536, TMS5220/5220C, TMS6100,
               MC14497, LM567, WD1770, Doc. technique Exelvision 1986 (djvu), Exelmax, libro Glajean
mame/          exelv.cpp, tms7000.cpp/.h, tms3556.cpp/.h, exl100.xml
roms/          ROMs de dcexel.free.fr
dcexel/        emulador DCexel 2024.05.12 + zips de ROMs
retrowiki/     texto de los 3 hilos de retrowiki y de las páginas técnicas de ti99.com
```

Enlaces: http://www.ti99.com/exelvision/website/ · http://dcexel.free.fr/ · https://github.com/mamedev/mame/blob/master/src/mame/ti/exelv.cpp

---

## 11. Añadido 7-oct (segunda tanda)

- `emu_exl100_sf/`: emulador exl100 de Gilles Fetis (SourceForge, GPLv2, SVN). Contiene `rom2k.asm` (ROM 7020 comentada: TRAPs, FLGCOM=R2, R35=CM3 del VDP) y `tools/7041.asm` (ROM 7041 comentada: puertos, mailbox, speech), `cpu/tms7000.c`, `video/tms3556.c`, `io/io_cpu.c`, `tools/exlk72wav` y `exlwav2k7`.
- `roms/mame/`: romset MAME completo (exl100 + exeltel + amper + voz).
- Formatos TOSEC: `.rom` cartucho 32256 B (0200-7FFF); `.k7` bytes crudos (leader 0x55…, 0x70 + cabecera); `.wav` 44,1 kHz 8 bit mono; `.fd` disco crudo 655360 B (80 pistas × 16 sect × 256 B × 2 caras); `.bas` fuentes.
- Cinta: FSK, 2 ciclos por bit; bit 0 = 4 semiperiodos de 17,6 muestras (≈1,25 kHz, 1,6 ms); bit 1 = 4 semiperiodos de 8,8 muestras (≈2,5 kHz, 0,8 ms). MSB primero.
- Existen dos ROMs del 7041: versión A (MAME 38f6fc7a) y versión B "WX227" (TOSEC/SourceForge a0163507, que MAME etiqueta erróneamente como 7042 del Exeltel). Coincide con las placas versión A/B de los esquemas.

## 12. Añadido 7-oct (tercera tanda)

- `hardware_joystick/`: **esquema completo del mando IR** (Jonn Blanchard, adaptador Atari→EXL100): MC14497 con resonador de 455 kHz (portadora = 455 k/16 ≈ 28,4 kHz, lo que explica los 28.437 Hz del teclado/mando naranja; el mando blanco a 20 kHz llevará un resonador de 320 kHz), matriz de diodos con direcciones, disparo y 12 teclas numéricas, etapa de LEDs IR. MAME decía no tener esquema de los joysticks: con esto se puede sacar la tabla canal MC14497 → función.
- `hardware_cartucho/`: pinout del cartucho verificado por 0ddjob (A1 va al pin 40 del TAL004, posible segundo /ROMCS), KiCad del cartucho de 32 KB y multi-ROM de 4 Mbit; foto parcial del pinout del TAL004. ROMs extra: Sokoban, Edigraf, Exelvox (en `roms/`).
- `basic_listados/`: ~100 listados BASIC (VFD/Exelvision: Exelement Vôtre, Tilt, Minipuce, ABC Micro, EXL100 à l'école). Material de prueba para el core.
- `esquemas/exl100_placa_402-00301_foto_retrodocs.png`: foto a alta resolución de la placa de serie 402-00301 (retrodocs.fr; sus esquemas son los mismos de ti99.com).
