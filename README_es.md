# Exelvision EXL 100 / Exeltel para placas FPGA de la familia MiST

[![Build](https://github.com/shaeon/exl100/actions/workflows/build.yml/badge.svg)](https://github.com/shaeon/exl100/actions/workflows/build.yml)

*[Read in English](README.md)*

Implementación en FPGA del ordenador francés **Exelvision EXL 100** (1984) y de su
hermano Videotex, el **Exeltel** (vendido en España como **Amper Exeltel-VX**), para las
placas **Poseidon**, **SiDi**, **Calypso** y **MiST**. Ejecuta las ROMs originales en los
dos procesadores de la máquina y arranca el Exelbasic, ExelDOS desde imágenes de disco
y el software de terminal Videotex del Exeltel.

![Exelbasic](docs/pantalla_exelbasic.png) ![Amper Exeltel-VX](docs/pantalla_amper_menu.png)

## Características

- **Dos procesadores TMS7000**, como en la máquina real: un TMS7020 que ejecuta el
  BASIC y un TMS7041 que lleva el teclado, los mandos, el sonido y el puerto serie. El
  núcleo TMS7000 se ha escrito para este proyecto a partir del manual de Texas
  Instruments, con los ciclos exactos, y se ha comprobado instrucción a instrucción
  contra un modelo de referencia.
- **Vídeo**: procesador de vídeo TMS3556 con sus 32 KB de VRAM: texto (40×25 con
  atributos, mosaico, doble tamaño), modo gráfico y mixto, a 50 Hz.
- **Teclado y mandos por infrarrojos**, como el original: el teclado PS/2 se convierte
  en tramas infrarrojas MC14497 que decodifica el propio firmware del TMS7041. Mapa
  **español** (lo que pone en un teclado español de PC, con teclas muertas) o el AZERTY
  original por posición.
- **Voz**: sintetizador TMS5220 (melodía de arranque, clics de tecla, `CALL SAY`) y, en
  el Exeltel, frases de su ROM de voz TMS6100.
- **Almacenamiento**: cartuchos, cintas `.K7`, la unidad de disquetes **EXL135**
  (WD1770) con imágenes `.fd` en las unidades A y B, y la **Exelmémoire**, el cartucho de
  RAM con pila, guardada en la tarjeta SD (`EXL100.HD2`).
- **Periféricos**: el **Exelmouse** (el ratón PS/2 de la placa haciendo de ratón MSX, que
  es lo que era) y el puerto serie de impresora en dos pines (opcional, `PUERTO_IMPRESORA`).
- **Exeltel / Amper**: CPU principal TMS7040, ROM de sistema de 64 KB paginada, ranura de
  cartucho, caracteres españoles, voz desde la ROM y el **módem** interno (TACH06 + ACIA
  MC6850) como enlace serie TTL para una pasarela Wi-Fi a un servidor Minitel/Videotex o
  para un PC (opcional, `PUERTO_MODEM`).
- **Herramientas**: desensamblador del TMS7000, conversor de Teledisk a `.fd`, visor de
  cintas `.K7` y los scripts que generan `EXL100.ROM` y el firmware reconstruido del
  TMS7042.

## Las ROMs y la tarjeta SD

Copia `sd/EXL100.ROM` y `sd/EXL100.HD2` en la raíz de la tarjeta SD, junto al `.rbf` de
tu placa. `EXL100.ROM` lleva todas las ROMs que necesita el core (las dos máquinas, la
unidad de disco, la Exelmémoire y la ROM de voz); `sd/README.md` explica cómo se ha
generado, con el origen y el CRC de cada parte. Las instrucciones paso a paso están en
`docs/GUIA_DE_USO.md`.

## Cómo funciona

**Dos procesadores que hablan por un buzón.** El TMS7020 nunca toca el teclado ni el
sonido: manda órdenes al TMS7041 por un par de latches y recibe las respuestas con
interrupciones. El core mantiene ese reparto tal cual, así que es el firmware original
de E/S el que hace el trabajo: decodificar el teclado infrarrojo, tocar la melodía de
arranque en el TMS5220 o enviar el juego de caracteres a la CPU principal al arrancar.

**El procesador de E/S del Exeltel que falta.** Nadie ha volcado nunca el TMS7042 del
Exeltel, y el fichero que circula con ese nombre es el TMS7041 del EXL 100 con dos
bloques de 1 KB intercambiados (por eso MAME se queda con la pantalla en negro). El core
lo reconstruye a partir del TMS7041 bueno, parcheado orden a orden según lo que espera la
ROM de sistema del Exeltel. Con él, el Amper llega a sus menús, responde al teclado y
habla. Ver `docs/EXELTEL.md`.

**Memoria.** En la SiDi, la Calypso y la MiST, el cartucho, la RAM y la ROM de la unidad
de disco, la Exelmémoire y la ROM de sistema del Exeltel van en la SDRAM, con un árbitro
que solo detiene la CPU cuando de verdad necesita el dato. La Poseidon lo tiene todo en
block RAM.

**Pruebas.** La máquina entera funciona en un banco de pruebas de Verilator con las ROMs
reales: arranque del Exelbasic, tecleo, carga de cintas y discos, ExelDOS, la
Exelmémoire, la voz y los menús del Exeltel. Las notas de desarrollo están en `docs/`.

## Estado

En desarrollo. Limitaciones conocidas: la ROM de voz española del Amper no está volcada,
así que el Exeltel habla en francés; la Exelmémoire de 64 KB no está emulada (la de 16 KB
sí); la parte analógica V.23 del módem se sustituye por un enlace serie, sin marcación.

## Compilación

Ejecuta `build_all.bat` (Windows) o `build_all.sh` (Linux) para compilar todas las
placas, o abre en Quartus el proyecto de tu placa (`poseidon/`, `sidi/`, `calypso/`,
`mist/`) y compila: Quartus 13.1 para la MiST (Cyclone III) y 17.0 para el resto. GitHub
Actions compila las cuatro placas en cada push y publica una release con cada etiqueta
`v*`. Los bancos de pruebas se ejecutan con `make` en `test/`.

`common/` contiene una copia de los módulos de MiST, incluida como carpeta normal y no
como submódulo.

## Créditos

Este core se apoya en el trabajo de mucha gente. Gracias a todos.

**Código usado en el core**

- Sintetizador de voz **TMS5220** en VHDL: d18c7db
  ([TMS5220_FPGA](https://github.com/d18c7db/TMS5220_FPGA)). GPL v3 o posterior.
- Controladora de disquete **fdc1772** y modelo de disquete: Till Harbaum y Gyorgy
  Szombathelyi (gyurco), de [mist-devel](https://github.com/mist-devel). GPL v3 o
  posterior.
- **Módulos de MiST** (`user_io`, `data_io`, `mist_video`, OSD, scandoubler y
  relacionados): Till Harbaum, Gyorgy Szombathelyi (gyurco) y la comunidad de MiST. GPL
  v3 o posterior.
- Controlador de SDRAM: de los cores NewBrain y FP-1100 del mismo autor.

**Referencias e inspiración**

- Driver `exelv` de **MAME** (el equipo de MAME): mapa de memoria, protocolo del buzón y
  juegos de ROMs.
- **DCexel** y **DCexeltel** de Daniel Coulom (dcexel.free.fr): documentación, manuales,
  las ROMs de la unidad de disco y de la Exelmémoire, y el juego de caracteres del
  Exeltel.
- La web de **Exelvision** en ti99.com: esquemas del EXL 100, la EXL135 y el Exeltel, e
  historia de las máquinas.
- **TOSEC** (Exelvision EXL 100): cartuchos, cintas y discos.
- Gregory (Torlus), que volcó el TMS7041 en 2009.
- Texas Instruments: manual de la familia TMS7000 y hojas de datos del TMS3556 y el
  TMS5220.
- Los cores FP-1100, NewBrain y Aleste 520EX del mismo autor, cuya estructura sigue este
  core.

## Agradecimientos

Al **Retro-Wiki FPGA-dev Team**, especialmente a **Ron, Manuel (teiram), Somhi,
Roderick, Rampa, Kyp y Benito**, por su ayuda y su paciencia.

## Asistencia de IA y recursos

Partes de este core se han desarrollado con la ayuda de Claude (Anthropic), utilizado
para código, bancos de pruebas, simulación y documentación. El acceso a Claude lo ha
proporcionado Advanced Computer Trading, S.L. (actsl.com), que además autoriza la
publicación de este trabajo bajo la licencia indicada abajo. Todas las decisiones de
diseño, la integración, las pruebas en hardware real y la revisión final las ha
realizado el autor, Shaeon (Carlos Palmero).

## Licencia

Copyright (C) 2026 Shaeon (Carlos Palmero).

Este programa es software libre: puedes redistribuirlo y/o modificarlo según los
términos de la **Licencia Pública General GNU** publicada por la Free Software
Foundation, ya sea la **versión 3** de la Licencia o (a tu elección) cualquier versión
posterior. Ver [LICENSE](LICENSE).

Se requiere la versión 3 porque algunos de los módulos incluidos (los módulos de MiST,
fdc1772 y el TMS5220) tienen licencia GPL v3 o posterior. Los ficheros de terceros
conservan sus propios avisos de copyright y licencias. Las ROMs de `sd/` y `roms/` son
propiedad de sus respectivos titulares y no están cubiertas por esta licencia.

## Descargo de responsabilidad

Este proyecto se ofrece **"tal cual", sin garantía de ningún tipo**, expresa o
implícita, incluidas, entre otras, las garantías de comerciabilidad e idoneidad para un
fin determinado. En ningún caso los autores o colaboradores serán responsables de
ninguna reclamación, daño u otra responsabilidad derivada del uso de este software, del
hardware en el que se ejecuta o de cualquier equipo conectado. Úsalo bajo tu propia
responsabilidad.

Exelvision, EXL 100, Exeltel y Amper son marcas de sus respectivos propietarios. Este
proyecto no está afiliado a ellos ni cuenta con su respaldo.
