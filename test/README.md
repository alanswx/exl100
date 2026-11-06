# Pruebas del TMS7000

- `make cpus`  : 20 programas aleatorios (`gen_prog.py`) ejecutados en el core (`tb_tms7000.v`,
                 Icarus) y en el modelo de referencia Python (`tms7000_ref.py`, semantica de MAME);
                 `compara.py` contrasta PC, A, B, ST, SP y ciclos de cada instruccion y la RAM final.
                 El fichero de perifericos sale al bus (PF_EXTERNO=1) para que ambos vean la misma memoria.
- `tb_perif.v` : test dirigido de perifericos con un programa en la ROM interna (`gen_perif.py`):
                 puertos B/C con DDR, memoria externa, timer 1 -> INT2 (80 ciclos), INT1 por
                 pulsos y por nivel (70x0 reinterrumpe, 70x2 no).
- `tb_exl100.v`: EXL 100 minimo: 7020 + 7041 con sus ROMs reales, mailbox 74LS374, SRAM 2K,
                 cartucho Exelbasic, TMS5220 de pega (solo INT/estado) y VDP de pega (registra
                 escrituras). Arranca: jingle, programacion del TMS3556, carga de los tres
                 generadores de caracteres por el mailbox (3x1271 bytes, funcion 07) y entra en
                 el bucle principal del BASIC. ~5M ciclos de estado (2 s de maquina).
                 Hacen falta `roms/exl100in.hex`, `roms/exl100_7041.hex`, `roms/exelbasic.hex`
                 (hex, un byte por linea; no se incluyen).

    python3 gen_perif.py && mkdir -p build && iverilog -g2012 -o build/tb_perif tb_perif.v ../rtl/tms7000.v && vvp -n build/tb_perif
    iverilog -g2012 -o build/tb_exl100 tb_exl100.v ../rtl/tms7000.v && vvp -n build/tb_exl100 +N=5000000

## Sistema completo en Verilator (recomendado, ~6 s por millon de ciclos)

    make sistema
    ./obj_sis/Vtb_sistema +N=9600000 +CUADRO=9400000 +TINI=5500000 "+TECLAS=PRINT 2|"
    python3 -c "from PIL import Image; Image.open('build/cuadro.ppm').save('build/cuadro.png')"

`tb_sistema.sv` instancia `rtl/exl100.v` tal cual. Teclas: letras
mayusculas, cifras, espacio, `|` = ENTER; con `+NUMERICO=1` la cadena son
pares hexadecimales de canal (p. ej. `310d` = P R). `+CUADRO` es el ciclo de
CPU a partir del cual se vuelca un cuadro completo (464x313) a
`build/cuadro.ppm`; al acabar se vuelca la VRAM en `build/vram.bin`.
Los `.hex` de `roms/` llevan un byte por linea y salto de linea final
(Verilator pierde la ultima linea si falta).

### Disco
`+DISCO=1` monta `discos/disco.hex` (una imagen .fd en hexadecimal, un byte
por linea) como unidad A y activa el EXL135; el banco hace de tarjeta SD.
`+TRAZA=n` imprime los saltos del 7020 entre zonas de memoria a partir del
ciclo n. La carga de ExelDOS 1.4 tarda ~17M ciclos (la rotacion del disco se
simula), unos 4 minutos de simulacion.

### Cinta
`+CINTA=1 +K7LEN=n` carga `discos/cinta.hex` (un .k7 en hexadecimal) y
`+PLAY=ciclo` pulsa play. Ejemplo (LOAD "1.TOUP", ESC):

    T=3a21182f06201d141b2421293120 1d3b0c   (sin el espacio)
    ./obj_sis/Vtb_sistema +N=17000000 +TINI=4800000 +NUMERICO=1 +KPULSA=110000 +KPAUSA=150000 "+TECLAS=$T" +CINTA=1 +K7LEN=808 +PLAY=9000000

El banco corre ahora con un reloj de 14,5 MHz (la mitad que la placa); los
tiempos de tecla son ciclos de CPU.

### Sintetizador de voz (TMS5220)
El TMS5220 es VHDL; para simularlo con Verilator se convierte con GHDL:

    ghdl -a --std=08 -fsynopsys ../rtl/TMS5220.vhd
    ghdl --synth --std=08 -fsynopsys --out=verilog TMS5220 > tms5220_synth.v

- `tb_vsp.sv`: el TMS5220 solo, con la melodia de arranque del 7041
  (`vsp_datos_melodia.hex`) y el protocolo del 7041 (WS/RS, /READY, /INT).
  Debe acabar con "FIN: TS=0 tras 32 bytes, 3 interrupciones".
- `make sistema_voz`: la maquina completa con el TMS5220 (lento).
