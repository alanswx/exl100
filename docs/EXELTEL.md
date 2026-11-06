# Exeltel / Amper (Exeltel-VX): notas de trabajo

## Hardware (respecto al EXL 100)
- CPU principal TMS7040 (ROM interna de 4K en F000-FFFF, `exeltel_7040.bin`),
  9,8304 MHz / 4 = 2,4576 MHz: el mismo ritmo que el 7020 del EXL 100.
- ROM de sistema de 64K (`exeltel14.bin` frances, `amper.bin` espanol) vista
  por 0200-7FFF en paginas de 32K. Bit 0 de pagina = B2 del 7040 (MAME);
  los bits 1-2 (P56/P57, habilitados por P64 bit 6) aun no se tratan.
- CPU de E/S TMS7042: **no existe volcado**. Ver abajo.
- TMS3556, mailbox, teclado IR: como el EXL 100. Voz TMS5220 + ROM TMS6100
  (`cm62312.bin`), modem V.23: pendientes.

## La ROM del "7042" de MAME es un 7041 mal volcado
`exeltel_7042.bin` (CRC a0163507, BAD_DUMP en MAME; "TMS-7041 WX227" en el
TOSEC) es el 7041 del EXL 100 (`exl100_7041.bin`, 38f6fc7a) con el segundo y el
tercer bloque de 1K intercambiados. No es un 7042: por eso MAME se queda en
negro.

## Firmware del 7042: `tools/hacer_7042.py`
Se construye a partir del 7041 bueno, parcheando lo que pide el Exeltel:
1. Orden `01`: en el Exeltel va sin parametro y significa "reactiva el teclado
   y los mandos" (la CPU principal la manda tras el clic de cada tecla). En el
   7041 lleva un byte (bit 0 = activar) y se tragaba la orden siguiente. Se
   sustituye la lectura del parametro por MOV %>01,B (F361). Primero la deje
   como NOP y el teclado se apagaba tras la primera tecla.
2. Orden `0B` (juego de caracteres): el sistema comprueba la "A" en el
   desplazamiento 0x280 de lo recibido contra su copia en la ROM de sistema
   (Amper: B95F, pagina 1); si no coincide manda `40` (reinicia la CPU de E/S)
   y repite. El 7042 envia la fuente un caracter mas adelante: desde F72C.

3. Tres caracteres de la fuente distintos en el Exeltel (el (c), una u con
   acento agudo y la c cedilla), tomados de DCexeltel.

Confirmacion independiente: el emulador **DCexeltel** de Daniel Coulom
(dcexel.free.fr, `dcexeltel_sdl.2010.02.zip`, ejecutable comprimido con UPX)
emula la CPU de E/S en C y lleva dentro la fuente que envia: es la del 7041
empezando en F72C (lo mismo que el parche 2) con esos tres caracteres cambiados.
Tambien lleva la ROM interna del 7040, pero no la ROM de sistema ni un 7042.

Con eso el Amper llega a su pantalla de presentacion ("EXELTEL-VX, TERMINAL
VIDEOTEX MULTINORMA, (c) 1987 EXELVISION, P.Duplouy, J.B.Martin"), y configura
el puerto serie (orden `06`).

Ordenes propias del Exeltel segun MAME, aun sin hacer (`0C`-`17`): bufer de voz,
ROM de voz, CRC, codigo de pais, modo de reposo... Hoy el 7041 se reinicia con
cualquier orden mayor que `0D`.

## Documentacion
Manuales de dcexel.free.fr (DjVu): Exeltel VX (el Amper), Guide de l'Exeltel,
Exeltel VS, Exelmemoire 16K, CMOS RAM (la ROM CROS) y Exelbasic+.

## En el core
OSD "Machine: EXL 100 / Exeltel/Amper" (reinicia). Las dos maquinas estan en la
misma sintesis: las ROMs internas tienen dos bancos (7020 en la mitad alta del
banco 0 y 7040 en el 1; 7041 y 7042), y en modo Exeltel la ventana 0200-7FFF es la
ROM de sistema (BRAM en la Poseidon; SDRAM en 40000 en las demas). Con el EXL 100,
F000-F7FF sigue leyendo FF (lo usa el DOS para distinguirlas).

## Simulacion
`make sistema` y `+EXELTEL=1` (la ROM de sistema es roms/sistema_exeltel.hex).

## El Amper exige la Exelmemoire (y ya llega al menu)
Tras la presentacion, la ROM de sistema (pagina 1, B301-B34E) busca la CROS:
firma `55 AA` en D002 y tipo en EFF4 (`A` = CROS 16K, que llama a D01F; otro
distinto de FF = CROS 64K, que llama a 7CB2). Si no hay, pone en pantalla
"APAGUE SU EXELVISION E INTRODUZCA LA EXELMEMORIA" (texto en 71AA) y se para
en un bucle. Con la Exelmemoire (vale la de 16K) aparece el menu principal,
igual que en la captura de un Amper real de ti99.com
(`amper_real_ti99com.png`): CONEXION, IBERTEX, TELETEL, PRESTEL, ASCII,
CONTESTADOR, FUNCIONES (`pantalla_amper_menu.png`).
=> En el modo Exeltel la Exelmemoire deberia ir conectada siempre.

## Volcados con lineas de direccion cruzadas
- 7041: el de Gregory (Torlus), 23/09/2009, publicado en ti99.com
  (`telechargement/7041b.bin`), en el TOSEC como "TMS-7041 WX227" y en MAME
  como exeltel_7042.bin (a0163507): bloques de 1K 1 y 2 intercambiados.
- CROS de la Exelmemoire 64K del TOSEC ("Exelmemoria 64K", 5e38a0eb): es la de
  DCexel (exelmemoire_64k.rom, 3ef11a05) con las dos mitades de 4K
  intercambiadas. La buena es la de DCexel: empieza por la firma D0 D9 55 AA.

## Otras fuentes revisadas
- github.com/yo5ptd/exeltel: placa de cartucho para 27C256 (EXL 100); sin ROMs.
- ti99.com/exelvision (espejo p7398.webmo.fr): el Amper lleva ROM de sistema y
  ROM de voz propias en espanol (EPROM en zocalo) y teclado reasignado con los
  caracteres espanoles.

## Menus y teclado (5/11/2026)
Con la orden `01` bien hecha, el teclado funciona: el sistema hace un clic de
voz por tecla (orden `09` con datos LPC; el 7041 contesta `04` al acabar y la
CPU principal manda `01`). FUNCIONES abre su submenu: REPERTORIO, PAGINAS,
PERIFERICOS, TECLAS, CLAVE DE ACCESO, IDENTIFICATIVO
(`pantalla_amper_funciones.png`).

## Paso 1: ordenes propias del 7042 (5/11/2026)
Lista de MAME (cabecera de exelv.cpp) cruzada con lo que usan de verdad la ROM
de sistema del Amper (01, 14) y la del 7040 (07, 0C, 0D, 0E, 13, 15).
Respuestas que entiende el 7040 (tabla de entrada en F701): `0E` + byte -> R14
y fin de espera; `0F` + 16384 bytes -> volcado de la ROM de voz; `0C` -> pide
mas datos de voz (como `03` del EXL 100).
La voz del Exeltel tiene dos protocolos equivalentes: `09`/`0A`/`03` (como el
EXL 100) y `0D`/`0E`/`0C`.
Firmware (`hacer_7042.py`, parche 4): la tabla de ordenes pasa a 24 entradas y,
con los manejadores nuevos, va al hueco del logotipo del EXL 100 (FC18-FFED):
- `0D`, `0E`: los mismos manejadores que `09`, `0A` (24 y 8 bytes de datos).
- `13`: eco por `0E`. `15`: codigo de pais por `0E` (00 de momento).
- `07`: `0F` + 16K (a cero hasta tener la ROM de voz). `0C`: `0E 00`.
- `17`: lee sus 2 bytes y contesta `04`. `0F`-`12`, `14`, `16`: nada.
Antes, cualquier orden mayor que `0D` reiniciaba la CPU de E/S.
Comprobado: el Amper arranca y se navega igual que antes (regresion).

## Pendiente
2. ROM de voz (TMS6100, `cm62312.bin`): ordenes 07/17 y voz desde la ROM.
   El Amper llevaba una ROM de voz propia en espanol que no esta volcada.
4. Paginacion completa (0138/0139). 5. Modem.

## Paso 3: teclado espanol (5/11/2026)
- Tablas de teclado del 7041 (64 canales): F6A2 (minusculas/simbolos), F6E2
  (mayusculas/cifras), F662 (CTL). Sin LOCK la tecla sola usa F6E2 y con SHIFT
  F6A2; LOCK lo invierte (F5DF-F648). Con CTL, F662 ('Z' = sin codigo).
- La ROM de sistema del Amper no usa letras acentuadas ni n~ (todo en mayusculas),
  asi que no hay codigos "oficiales": se siguen la norma ISO 646 espanola para
  n~ N~ !~ ?~ (7C 5C 5B 5D) y se ponen a' i' o' u' u" en lugar de las francesas
  a^ e^ e" u` i" (0F 12 15 1C 1A). Glifos hechos con las letras de la fuente.
  Se teclean con CTL + canal (7, 11, 19, 14, 27, 31, 45, 6, 25): parche 5.
- Capa PS/2 (exl_ps2.v): mapa por caracter para un teclado espanol de PC, con
  teclas muertas y seguimiento de LOCK; opcion OSD "Keyboard".
- Comprobado: CTL + canal 7 en el Amper hace que el 7042 envie 01 7C.

## Paginacion completa de 0200-7FFF (5/11/2026)
Rutina F2F4 de la ROM del 7040 (pagina 0-7 en A): bit 0 = B2 (invertido),
bit 1 = leer 0138 pone / escribir quita, bit 2 = lo mismo con 0139, y el bit 6
de 0140 (copia en C0C9) habilita los bits 1-2 (lo pone si la pagina es 2-7).
F00A/F00D/F007 llaman, leen o saltan a otra pagina y vuelven.
Busqueda de arranque del 7040 (tabla en FE56-FE74): pagina 1 C800 (A5),
pagina 6 7FFC, pagina 4 7FFC, pagina 2 7FFC (AA/55), pagina 6 8000; si no hay
nada, pantalla de color y bucle (FDFF). Antes arrancaba por casualidad: sin
paginacion, la pagina 6 mostraba la ROM de sistema.
Reparto en el core: paginas 0-1 y 4-5 = ROM de sistema (la par es la mitad alta,
con la entrada en 7FFD); pagina 6 = ranura de cartucho (OSD "Exeltel cartridge
slot"; por defecto vacia porque el core siempre lleva Exelbasic); 2-3 y 7 = nada.
Con firma 99 en 7FFC el sistema usa el cartucho como extension: llama a su 0200
al arrancar y a su 0203 periodicamente (B262-B27D, B403). Con AA/55, el cartucho
arranca en lugar del sistema.
Comprobado con un cartucho de prueba (firma 99): el sistema arranca desde la
pagina 4, ejecuta 0200 y luego 0203 en bucle, y sale el menu; sin cartucho, igual.

## Paso 2: voz desde la ROM (TMS6100) (5/11/2026)
Hecho por la otra conversacion y terminado aqui:
- `rtl/exl_vsm.v`: ROM de voz (cm62312.bin, al final de EXL100.ROM) y un
  reproductor que, a peticion del 7042 (puertos 0120-0123), busca la frase en la
  tabla de la ROM y se la da al TMS5220 en modo Speak External hasta que acaba
  (mismo resultado que la lectura por el VSM, sin emular su interfaz serie).
- Firmware del 7042: 0D = decir frases (pares de 16 bits, FF = fin) y luego 04;
  17 = hablar desde una direccion; 07 = volcado de la ROM por 0F.
- Por que no sonaba: (1) el banco de pruebas no conectaba voz_activa (el
  reproductor veia la voz apagada y terminaba en el acto); (2) la prueba usaba un
  netlist del TMS5220 de antes de la correccion del bit TS (tms5220_ghdl.v), y la
  CPU de E/S se quedaba en la melodia de arranque. Ahora se usa tms5220_synth.v,
  regenerado del VHDL actual.
- Comprobado: el Amper (con un parche de prueba que pide la frase 8 tras la
  presentacion) busca la frase en 02D2, la dice entera (~1,5 s) y el 7042
  contesta 04; la maquina sigue en su menu. Audio en amper_frase8.wav.
- La ROM de voz es la francesa del Exeltel: el Amper llevaba una espanola que no
  esta volcada, asi que hablara en frances.

## Modem (5/11/2026)
Hardware (hoja 6 del esquema): matriz CF34021 "TACH06" en el bus del 7040,
ACIA MC68A50 detras de ella, EEPROM serie ER5911 (64x16) y la parte analogica
V.23 (1200/75). Lo maneja la CPU principal, no la de E/S.
- 013B = indice de registro; 013A = registro 1 (control de la TACH06, copia en
  C359: b3 elige control/estado o dato del ACIA, b1-0 modo, b2/b4 lineas del
  modem, b5-b7 EEPROM) o registro 0 (el ACIA).
- Controlador del Amper: despachador en 5E5B, tabla de 27 funciones en 5E86
  (00 iniciar, 02 reset del ACIA, 0C control, 0E estado, 10 leer dato,
  12 enviar dato, 18 portadora por el bit 3 del puerto A del 7040...). El envio
  (630D) espera TDRE; la recepcion va por la INT3 del 7040, que llama al
  manejador que el sistema instala en C00C.
- En el core (`rtl/exl_modem.v`): la TACH06 y un 6850 completo (control,
  estado, IRQ a INT3), y en lugar de la parte V.23 un enlace serie TTL 8N1 a
  velocidad fija (OSD "Exeltel modem link": 1200/4800/9600/19200) con DCD de
  entrada y "descolgado" (b2 del registro 1) de salida. Pensado para un
  ESP8266/ESP32 pasarela a un servidor Minitel/Videotex o para un PC.
  Pines con la macro PUERTO_MODEM (comentados en los .qsf).
- Comprobado: prueba unitaria en bucle (envio, recepcion con IRQ) y el Amper
  arranca igual. Sin probar aun: una conexion real desde los menus (CONEXION ->
  AUTOMATICA marca el numero del repertorio, que esta vacio); la marcacion por
  impulsos y la EEPROM no se emulan.
