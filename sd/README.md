# Tarjeta SD / SD card

*[English below](#english)*

Copia estos dos ficheros en la **raíz** de la tarjeta SD:

| Fichero | Para qué |
|---------|----------|
| `EXL100.ROM` | Todas las ROMs del EXL 100 y del Exeltel/Amper en un solo fichero. El firmware la carga sola al arrancar el core. |
| `EXL100.HD2` | Memoria de la Exelmémoire (16 KB a cero). El firmware la monta sola y el core guarda en ella lo que se escribe en la Exelmémoire. Para empezar de cero, vuelve a copiar este. |

## Cómo se ha generado `EXL100.ROM`

`EXL100.ROM` (144896 bytes, CRC32 `b01be681`, SHA-1 `44f6b248eabea2e13a940ac798e0dc82ec6033c0`) es la concatenación
de las ROMs originales, sin modificar, salvo el TMS7042, que no se ha volcado nunca y
está reconstruido. La monta `tools/hacer_rom.py`:

    python3 tools/hacer_rom.py <carpeta_con_las_roms>

| Rango | Contenido | Fichero de origen | Procedencia | CRC32 |
|-------|-----------|-------------------|-------------|-------|
| `00000-007FF` | TMS7020 (EXL 100, CPU principal) | `exl100in.bin` | MAME `exl100` | `049109a3` |
| `00800-017FF` | TMS7041 (EXL 100, CPU de E/S) | `exl100_7041.bin` | MAME `exl100` | `38f6fc7a` |
| `01800-095FF` | Cartucho Exelbasic (32256 bytes) | `ExelBASIC (198x)(Exelvision)(FR).rom` | TOSEC | `1e92fe55` |
| `09600-0B5FF` | ROM de arranque de la unidad EXL135 v2.0 | `exeldisk_200.rom` | DCexel | `43c701f8` |
| `0B600-0D5FF` | ROM CROS de la Exelmémoire 16K | `exelmemoire_16k.rom` | DCexel | `1d2c0759` |
| `0D600-0E5FF` | TMS7040 (Exeltel, CPU principal) | `exeltel_7040.bin` | MAME `exeltel` | `2792f02f` |
| `0E600-0F5FF` | TMS7042 reconstruido (ver abajo) | `generado / generated: tools/hacer_7042.py` | — | `36b83bf1` |
| `0F600-1F5FF` | ROM de sistema del Amper (Exeltel-VX español) | `amper.bin` | MAME `exeltel` | `45af256c` |
| `1F600-235FF` | ROM de voz del Exeltel (TMS6100) | `cm62312.bin` | MAME `exeltel` | `93b817de` |

Procedencias: romsets `exl100` y `exeltel` de MAME; TOSEC (Exelvision EXL 100,
2012-04-23); DCexel, el emulador de Daniel Coulom (dcexel.free.fr). Exelbasic se
rellena con `FF` hasta 32256 bytes (0200-7FFF). `hacer_rom.py` lo busca en la carpeta
con el nombre `EXELBASIC.ROM`; la ROM de voz (`cm62312.bin`) es opcional.

### El TMS7042 reconstruido

Nadie ha volcado la ROM del TMS7042, la CPU de E/S del Exeltel. La que circula como
`exeltel_7042.bin` (CRC `a0163507`, marcada como mal volcada en MAME y llamada
"TMS-7041 WX227" en el TOSEC) es en realidad el TMS7041 del EXL 100 con el segundo y el
tercer bloque de 1 KB intercambiados.

`tools/hacer_7042.py` parte del TMS7041 bueno (`exl100_7041.bin`, CRC `38f6fc7a`) y le
aplica estos cambios, deducidos de lo que pide la ROM de sistema del Exeltel:

1. Orden `01` sin parámetro (reactiva el teclado y los mandos).
2. Orden `0B`: el juego de caracteres se envía un carácter más adelante (el sistema
   comprueba la "A" en el desplazamiento 0x280).
3. Tres caracteres de la fuente propios del Exeltel, tomados de DCexeltel.
4. Las órdenes propias del Exeltel (`07`, `0C`-`17`, voz desde la ROM, eco, código de
   país…), en el espacio que deja libre el logotipo del EXL 100.
5. Caracteres españoles para el Amper (ñ Ñ ¡ ¿ á í ó ú ü), con CTL + tecla.

El detalle está en `docs/EXELTEL.md`.

---

<a name="english"></a>
# SD card

Copy both files to the **root** of the SD card:

| File | Purpose |
|------|---------|
| `EXL100.ROM` | All the EXL 100 and Exeltel/Amper ROMs in one file. The firmware loads it automatically when the core starts. |
| `EXL100.HD2` | Exelmémoire memory (16 KB, blank). The firmware mounts it automatically and the core writes back every change. Copy it again to start from scratch. |

## How `EXL100.ROM` was built

`EXL100.ROM` (144896 bytes, CRC32 `b01be681`, SHA-1 `44f6b248eabea2e13a940ac798e0dc82ec6033c0`) is the concatenation of
the original ROMs, unmodified, except for the TMS7042, which has never been dumped and
has been rebuilt. It is assembled by `tools/hacer_rom.py`:

    python3 tools/hacer_rom.py <folder_with_the_roms>

| Range | Contents | Source file | Origin | CRC32 |
|-------|----------|-------------|--------|-------|
| `00000-007FF` | TMS7020 (EXL 100 main CPU) | `exl100in.bin` | MAME `exl100` | `049109a3` |
| `00800-017FF` | TMS7041 (EXL 100 I/O CPU) | `exl100_7041.bin` | MAME `exl100` | `38f6fc7a` |
| `01800-095FF` | Exelbasic cartridge (32256 bytes) | `ExelBASIC (198x)(Exelvision)(FR).rom` | TOSEC | `1e92fe55` |
| `09600-0B5FF` | EXL135 disk unit boot ROM v2.0 | `exeldisk_200.rom` | DCexel | `43c701f8` |
| `0B600-0D5FF` | Exelmémoire 16K CROS ROM | `exelmemoire_16k.rom` | DCexel | `1d2c0759` |
| `0D600-0E5FF` | TMS7040 (Exeltel main CPU) | `exeltel_7040.bin` | MAME `exeltel` | `2792f02f` |
| `0E600-0F5FF` | Rebuilt TMS7042 (see below) | `generado / generated: tools/hacer_7042.py` | — | `36b83bf1` |
| `0F600-1F5FF` | Amper system ROM (Spanish Exeltel-VX) | `amper.bin` | MAME `exeltel` | `45af256c` |
| `1F600-235FF` | Exeltel speech ROM (TMS6100) | `cm62312.bin` | MAME `exeltel` | `93b817de` |

Origins: MAME `exl100` and `exeltel` romsets; TOSEC (Exelvision EXL 100, 2012-04-23);
DCexel, Daniel Coulom's emulator (dcexel.free.fr). Exelbasic is padded with `FF` to
32256 bytes (0200-7FFF). `hacer_rom.py` expects it in the folder as `EXELBASIC.ROM`;
the speech ROM (`cm62312.bin`) is optional.

### The rebuilt TMS7042

The ROM of the TMS7042, the Exeltel's I/O CPU, has never been dumped. The file going
around as `exeltel_7042.bin` (CRC `a0163507`, flagged as a bad dump in MAME and named
"TMS-7041 WX227" in TOSEC) is actually the EXL 100's TMS7041 with its second and third
1 KB blocks swapped.

`tools/hacer_7042.py` starts from the good TMS7041 (`exl100_7041.bin`, CRC `38f6fc7a`)
and applies these changes, worked out from what the Exeltel system ROM expects:

1. Command `01` with no parameter (re-enables the keyboard and joysticks).
2. Command `0B`: the character set is sent one character further on (the system checks
   the "A" at offset 0x280).
3. Three Exeltel-specific characters in the font, taken from DCexeltel.
4. The Exeltel's own commands (`07`, `0C`-`17`: speech from ROM, echo, country code…),
   in the space freed by the EXL 100 logo.
5. Spanish characters for the Amper (ñ Ñ ¡ ¿ á í ó ú ü), typed with CTL + key.

Details (in Spanish) in `docs/EXELTEL.md`.
