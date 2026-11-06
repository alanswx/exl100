# Exelvision EXL 100 — guía de instalación y uso

Core para las placas tipo MiST: **Poseidon, SiDi, Calypso y MiST**.

## 1. Qué hace falta

- La placa, con su tarjeta SD y el firmware de MiST al día.
- Un teclado PS/2 (o USB, si la placa lo admite como en MiST) y, si quieres, joysticks.
- El `.rbf` de tu placa y el fichero **`EXL100.ROM`** (en la carpeta `sd/` del repositorio y en cada release).

| Placa    | Proyecto Quartus                  | `.rbf` que sale                          |
|----------|-----------------------------------|------------------------------------------|
| Poseidon | `poseidon/exl100_poseidon.qpf`    | `poseidon/output_files/exl100_poseidon.rbf` |
| SiDi     | `sidi/exl100_sidi.qpf`            | `sidi/output_files/exl100_sidi.rbf`      |
| Calypso  | `calypso/exl100_calypso.qpf`      | `calypso/output_files/exl100_calypso.rbf`|
| MiST     | `mist/exl100_mist.qpf`            | `mist/output_files/exl100_mist.rbf`      |

## 2. Preparar la tarjeta SD

1. Copia el `.rbf` donde guardes los cores (en la raíz o en una carpeta, como hagas con los demás).
2. Copia **`EXL100.ROM` en la RAÍZ de la SD**, con ese nombre exacto. El firmware la carga
   sola al arrancar el core (la busca por el nombre del core, `EXL100`).
3. Opcional: copia **`EXL100.HD2`** (en `sd/` del zip) en la raíz: es la memoria de la
   Exelmémoire, que se monta sola y guarda su contenido (ver §9).
4. Opcional: crea carpetas con tus cartuchos (`.rom`/`.bin`), cintas (`.k7`) y disquetes (`.fd`).

`EXL100.ROM` (128.512 bytes) lleva todo lo que necesitan las dos máquinas: las ROMs internas
del TMS7020 y el TMS7041, el cartucho Exelbasic, el arranque del EXL135, la ROM CROS de la
Exelmémoire, y para el Exeltel/Amper las ROMs del TMS7040 y del TMS7042 y la ROM de sistema
(64 KB). La genera `tools/hacer_rom.py` a partir de las ROMs originales.

- **SiDi, Calypso y MiST**: es **imprescindible**. Estas placas tienen poca memoria interna; el
  cartucho y el disco van a la SDRAM, que solo se llena con lo que se carga desde la SD.
  Sin ella el core arranca sin BASIC.
- **Poseidon**: es opcional; el core lleva todo eso precargado.

## 3. Primer arranque

Al cargar el core se oye la melodía de arranque y aparece **Exelbasic**: pantalla cian, barra
azul arriba con `RADIAN` en amarillo y el cursor abajo. Prueba:

    PRINT 2+3

y ENTER. Debe responder `5`.

## 4. Menú OSD (tecla F12)

El menú va en grupos separados por una línea. En los tres montajes de imágenes
(disquetes y fichero de la Exelmémoire) MiST ofrece también **desmontar**.

**Máquina y soportes**

| Opción                    | Para qué sirve |
|---------------------------|----------------|
| Machine                   | **EXL 100** o **Exeltel/Amper** (terminal Videotex Exeltel-VX). Reinicia al cambiarla. |
| Load cartridge            | Carga un cartucho `.rom`/`.bin` (reinicia). |
| Disk A: / Disk B:         | Monta (o desmonta) un disquete `.fd`. Con la unidad en Auto, montar el primero reinicia y arranca desde el disco. |
| Load tape                 | Carga una cinta `.k7` (no reinicia). |
| Tape play/pause           | Pone en marcha o pausa la cinta. |
| Tape stop & rewind        | Para la cinta y vuelve al principio. |

**Ampliaciones**

| Opción                    | Para qué sirve |
|---------------------------|----------------|
| Disk unit (EXL135)        | **Auto** (por defecto): la unidad de disquetes aparece al montar un disco y sigue hasta el siguiente reset sin discos. **Off**: sin unidad. |
| Exelmemoire 16K           | Conecta la Exelmémoire (16 KB de RAM + ROM CROS): `CALL CROS`, `CALL SAY`, disco RAM `"2."`. Reinicia al cambiarla. En modo Exeltel/Amper va siempre conectada. |
| Exelmemoire file          | Monta (o desmonta) el fichero de 16 KB donde se guarda la Exelmémoire (por defecto, `EXL100.HD2`). |
| Speech (TMS5220)          | Sintetizador de voz. **Off** (por defecto): sin voz. **On**: voz real (la melodía de arranque, los clics de tecla y las frases del Exeltel). Después de cambiarla, Reset. |
| Exelmouse (PS/2 mouse)    | El ratón PS/2 de la placa hace de Exelmouse (Exelpaint y programas preparados para él). |
| Exeltel cartridge slot    | Solo Exeltel/Amper: pone el cartucho cargado en la ranura del Exeltel (por defecto vacía). Un cartucho del EXL 100 arranca en lugar del sistema. |
| Exeltel modem link        | Velocidad del enlace serie del módem del Exeltel (1200 a 19200 baudios). Solo con los pines del módem activados. |

**Teclado, vídeo y sonido**

| Opción                    | Para qué sirve |
|---------------------------|----------------|
| Keyboard                  | Mapa del teclado: Spanish (lo que pone en tu teclado de PC) u Original (por posición). |
| Joystick                  | A qué receptor va el joystick 1: mando naranja (el del teclado) o blanco. |
| Scanlines                 | Líneas de barrido. |
| Tape sound                | Oír o no la cinta mientras carga. |
| SDRAM timing              | Solo SiDi/Calypso/MiST: ajuste de lectura de la SDRAM. |

**ROMs** (`EXL100.ROM` se carga sola al arrancar; esto es para probar otras)

| Opción                    | Para qué sirve |
|---------------------------|----------------|
| Reload EXL100.ROM         | Vuelve a cargar `EXL100.ROM` (reinicia). |
| Load EXL135 boot ROM      | Cambia la ROM de arranque de la unidad de disco (8 KB). |
| Load Exelmemoire ROM      | Cambia la ROM CROS (8 KB). |
| Load Exeltel system ROM   | Cambia la ROM de sistema del Exeltel (64 KB): `amper.bin` (español) o `exeltel14.bin` (francés). |

Y al final, **Reset**.

## 5. El teclado

El EXL 100 original tenía un teclado **AZERTY francés por infrarrojos**; el core lo emula
entero (el TMS7041 decodifica las tramas como en la máquina real). Hay dos mapas, en
**OSD → Keyboard**:

**Spanish (por defecto).** Escribes lo que pone en tu teclado español de PC: cifras,
símbolos (`! " $ % & / ( ) = ? ' + * - _ , ; . : < >`, y con AltGr `@ # ~ [ ] \`) y el
teclado numérico. El core averigua qué tecla del EXL da cada carácter y pulsa su SHIFT
cuando hace falta. Detalles:

- Como en la máquina real, **sin Bloq Mayús las letras salen en mayúsculas** (es lo que
  espera el BASIC). **Bloq Mayús** es la tecla LOCK del EXL: con ella activa, las letras
  salen en minúsculas. SHIFT invierte lo que haya.
- Los acentos son **teclas muertas**, como en el PC: `´` y luego `e` da `é`.
- `Esc` → ESC · `Ctrl` → CTL · `Alt` izquierdo → FCT · `Inicio` → HOME.
- **En el Exeltel/Amper**, además: `ñ` `Ñ` `¡` `¿` en sus teclas, y `á` `í` `ó` `ú` `ü`
  con las teclas muertas. Son caracteres del firmware de la CPU de E/S que
  reconstruimos (el teclado español del Amper no está volcado). En el EXL 100 no
  existen y esas teclas no hacen nada (salvo `é` y `ç`, que sí tiene).

**Original.** Las teclas van **por posición**, como el teclado AZERTY real; útil si
sigues un manual o una revista de la época. Las cifras salen sin SHIFT y los símbolos de
la fila de números con SHIFT:

| Tecla        | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 0 |
|--------------|---|---|---|---|---|---|---|---|---|---|
| con SHIFT    | & | é | " | ' | ( | $ | è | ! | ç | à |

Como en la máquina real, el teclado manda **una tecla cada vez** (los modificadores van
antes, como tecla propia). Escribe con calma.

## 6. Cartuchos

OSD → **Load cartridge** y elige el fichero. La máquina se reinicia y arranca el cartucho.
**Reload ROM** vuelve a Exelbasic.

## 7. Cintas (`.k7`)

1. OSD → **Load tape** y elige el `.k7` (la máquina no se reinicia).
2. En Exelbasic escribe:

       LOAD "1.NOMBRE"

   `1` es la cassette y el separador es un **punto** (`1.` y no `1:`). `NOMBRE` son las cuatro
   letras del programa; `tools/k7_info.py fichero.k7` te las dice.
3. ENTER. La barra de arriba pide `ESC -> Lect.`: pulsa **ESC**.
4. OSD → **Tape play/pause**. La barra muestra `Lect.NOMBRE` y el LED se enciende.
5. Cuando vuelva el cursor, `RUN`.

Una cinta va a unos 100 bytes por segundo, como la real: un programa de 10 KB tarda casi dos minutos.
`SAVE "1.NOMBRE"` funciona, pero la señal solo sale por el audio: no se guarda en la SD.
En la MiST no hay entrada de audio: allí las cintas solo se cargan como `.k7`.

## 8. Disquetes (EXL135)

1. OSD → **Disk A:** y elige el disquete de sistema (por ejemplo `ExelDOS v1.4 (1986)(Exelvision)(FR).fd`).
   Con **Disk unit (EXL135): Auto** (por defecto), la máquina se reinicia sola con la
   unidad conectada y sale `EXL100 SYSTEM — BOOT V2.0`.
2. **Espera, sin tocar nada**: la unidad arranca el motor y verifica la pista (cerca de
   1,5 s, como la controladora real), lee el sistema con el LED parpadeando y, unos
   6 segundos después de montar el disco, aparece `EXELDOS V1.4` con su indicador `[A]`.

Formato `.fd`: imagen cruda de 655.360 bytes (80 pistas × 2 caras × 16 sectores × 256 bytes).
Las imágenes Teledisk `.td0` del TOSEC se pasan a `.fd` con:

    python3 tools/td0_a_fd.py fichero.td0 fichero.fd

Para volver al BASIC sin disco: desmonta los discos (OSD → Disk A: → desmontar) y Reset.
Con **Off** la unidad no aparece nunca.

## 9. Exelmémoire (16 KB)

Ampliación de 16 KB de RAM con su ROM **CROS** ("CMOS RAM OPERATING SYSTEM V1.5"),
que añade al BASIC un disco RAM (dispositivo **2**) y órdenes nuevas.

1. OSD → **Exelmemoire 16K: On** (la máquina se reinicia).
2. La primera vez hay que **formatearla**:

       CALL CROS

   Sale el menú (`DIR`, `FMT`, `DEL`, `REN`, `CPF`, `BKP`, `STR`, `TST`, `MFP`). En
   `COMMAND?:` escribe `FMT` y ENTER, da un nombre al disco (`CRAM NAME?:`) y
   confirma con `Y`. Tarda unos segundos (hace un test de la memoria). ESC vuelve al BASIC.
3. Guardar y cargar programas:

       SAVE "2.NOMBRE"
       LOAD "2.NOMBRE"

   `CALL CROS` → `DIR` lista lo guardado. `STR` deja un programa en autoarranque: al
   encender sin cartucho, el EXL 100 arranca ese programa.

Órdenes nuevas del BASIC: `CALL CROS`, `CALL SAY`, `CALL LOAD`, `CALL MERGE`,
`CALL RESTORE`, `CALL EOF`.

**La pila:** la Exelmémoire real conservaba su contenido con una pila. Aquí lo hace
el fichero **`EXL100.HD2`** de la raíz de la SD (16 KB; hay uno vacío en `sd/` del
zip): el firmware lo monta solo al arrancar el core, su contenido pasa a la RAM, y
el core le escribe todo lo que cambie (medio segundo después de la última escritura;
durante una actividad larga, como formatear, guarda un bloque cada 5 s). También se
puede montar otro fichero desde el OSD (**Exelmemoire file**) para tener varias
"Exelmémoires". Sin fichero montado funciona igual, pero se pierde al apagar.
Con el EXL135 conectado conviven las dos: el arranque del disco suelta las zonas
de memoria de la Exelmémoire al cargar el sistema.

## 10. Exeltel / Amper

OSD → **Machine: Exeltel/Amper**. Arranca el terminal Videotex **Exeltel-VX** (el Amper
español): pantalla de presentación "TERMINAL VIDEOTEX MULTINORMA".

**En pruebas.** La CPU de E/S del Exeltel (TMS7042) nunca se ha volcado; el core lleva una
reconstruida a partir de la del EXL 100 (ver `docs/EXELTEL.md`). Llega a la presentación;
lo que sigue (teclado, Videotex, módem, voz) está en desarrollo.

## 11. Ratón (Exelmouse)

El Exelmouse era un ratón de MSX (Neos) con una interfaz en el puerto CRAM (EXL 100)
o en la interfaz multifunción (Exeltel). Con **OSD → Exelmouse: On**, el ratón PS/2 de
la placa hace de Exelmouse en los dos modelos. El BASIC no tiene órdenes para el ratón:
lo usan los programas que lo esperan, sobre todo **Exelpaint**.

## 12. Impresora

El puerto serie del EXL 100 (el de la impresora) sale por un pin: 8 bits, sin paridad,
1 de parada, nivel TTL, a la velocidad que programe el software. Viene **desactivado**:
en el `.qsf` de la placa hay que descomentar la macro `PUERTO_IMPRESORA` y asignar dos
pines libres a `PRN_TXD` (salida) y `PRN_CTS` (entrada, 1 = la impresora acepta datos).
Para una impresora RS-232 hace falta un adaptador de niveles (MAX232 o similar).

## 13. Módem del Exeltel

El Exeltel lleva un módem V.23 (1200/75 baudios, el del Minitel). En el core, la parte
del módem que ve el sistema (la matriz TACH06 y su ACIA 6850) está emulada, y la parte
analógica se sustituye por un **enlace serie TTL** (8 bits, sin paridad, 1 de parada) a
la velocidad de **OSD → Exeltel modem link**. Así se le puede conectar un ESP8266/ESP32
que haga de pasarela a un servidor Minitel/Videotex por internet, o un PC.

Viene **desactivado**: en el `.qsf` de la placa hay que descomentar la macro
`PUERTO_MODEM` y asignar cuatro pines libres: `MODEM_TXD` (salida), `MODEM_RXD`
(entrada), `MODEM_DCD` (entrada, 1 = conexión establecida) y `MODEM_DESCOLGADO`
(salida, 1 cuando el Exeltel "descuelga" para conectar). Sin portadora en `MODEM_DCD`,
el sistema da la conexión por fallida.

## 14. Joysticks

El joystick 1 manda las mismas teclas que el mando naranja original: direcciones = cursores (y
`O`, `H`, `T`… para las diagonales) y disparo = barra espaciadora. La opción **Joystick** lo pasa al
receptor del mando blanco; el joystick 2 va siempre al otro receptor.

## 15. Si algo no va

| Síntoma | Qué hacer |
|---------|-----------|
| No sale nada, ni el OSD | Comprueba que el `.rbf` es el de tu placa. |
| Sale el OSD pero no el EXL 100 (pantalla negra) | Comprueba que `EXL100.ROM` está en la **raíz** de la SD con ese nombre. Prueba OSD → Reload ROM. Si tienes **Speech: On**, ponla en Off y Reset: el EXL 100 no programa la pantalla hasta que acaba la melodía de arranque, que se toca por el sintetizador. |
| SiDi/Calypso/MiST: aparece la pantalla pero el BASIC no responde, se cuelga o hace cosas raras | Prueba OSD → **SDRAM timing: Alternate** (y Reload ROM). Si con el valor por defecto falla y con el otro va, dímelo para cambiar el valor de la placa. |
| Al escribir se pierde la segunda de dos letras iguales | Suelta la tecla del todo antes de repetirla. |
| `Err 24` al cargar una cinta | El separador es un punto: `LOAD "1.NOMBRE"`. |
| `Err 1` | Error de sintaxis (por ejemplo `LOAD` sin nombre). |
| El disco dice `Insert system disk` | Monta el disquete en **Disk A:** antes de pulsar la tecla. |

## 16. Qué no hace todavía

- El Exeltel/Amper más allá de su pantalla de presentación (en desarrollo).
- Grabar cintas o disquetes en la SD (los disquetes se pueden escribir mientras están montados,
  según el firmware).
