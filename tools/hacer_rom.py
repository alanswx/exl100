#!/usr/bin/env python3
"""Monta sd/EXL100.ROM (la que el firmware carga sola de la raiz de la SD) y los
.hex de precarga de roms/, a partir de las ROMs originales.

  python3 hacer_rom.py <carpeta_con_las_roms> [sistema_exeltel]

En la carpeta: exl100in.bin, exl100_7041.bin, exeltel_7040.bin (romsets
exl100/exeltel de MAME), exelbasic (EXELBASIC.ROM), exeldisk_200.rom,
exelmemoire_16k.rom (dcexel.free.fr) y la ROM de sistema del Exeltel:
amper.bin (por defecto) o exeltel14.bin.

Mapa de EXL100.ROM (0x1F600 bytes, 0x23600 con la ROM de voz):
  00000-007FF TMS7020        00800-017FF TMS7041
  01800-095FF Exelbasic      09600-0B5FF bootstrap del EXL135
  0B600-0D5FF CROS (Exelmemoire)
  0D600-0E5FF TMS7040        0E600-0F5FF TMS7042 (reconstruido, hacer_7042.py)
  0F600-1F5FF ROM de sistema del Exeltel/Amper (64K)
  1F600-235FF ROM de voz del Exeltel (TMS6100, cm62312.bin), si esta"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hacer_7042 import parchea

def lee(d, *nombres):
    for n in nombres:
        p = os.path.join(d, n)
        if os.path.exists(p): return open(p, "rb").read()
    raise SystemExit("falta %s en %s" % (" o ".join(nombres), d))

def hexf(nombre, datos):
    open(nombre, "w").write("".join("%02x\n" % b for b in datos))

def main():
    d = sys.argv[1]
    sis = sys.argv[2] if len(sys.argv) > 2 else "amper.bin"
    r7020 = lee(d, "exl100in.bin", "exl100_7020.rom"); r7041 = lee(d, "exl100_7041.bin")
    r7040 = lee(d, "exeltel_7040.bin", "exeltel_7040.rom"); r7042 = bytes(parchea(r7041))
    basic = lee(d, "EXELBASIC.ROM", "exelbasic.rom"); disco = lee(d, "exeldisk_200.rom", "EXELDISK.ROM")
    cros = lee(d, "exelmemoire_16k.rom", "EXELMEMOIRE.ROM"); sistema = lee(d, sis)
    assert len(r7020) == 2048 and len(r7041) == 4096 and len(r7040) == 4096 and len(sistema) == 65536
    rom = (r7020 + r7041 + basic.ljust(0x7E00, b"\xff") + disco.ljust(0x2000, b"\xff") +
           cros.ljust(0x2000, b"\xff") + r7040 + r7042 + sistema)
    assert len(rom) == 0x1F600
    # ROM de voz del Exeltel (TMS6100, 16K): 1F600-235FF, si esta en la carpeta
    voz = None
    for n in ("cm62312.bin", "vozrom.bin"):
        if os.path.exists(os.path.join(d, n)): voz = open(os.path.join(d, n), "rb").read()
    if voz is not None:
        assert len(voz) == 16384
        rom += voz
    base = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
    salida = os.path.join(base, "roms")
    open(os.path.join(base, "sd", "EXL100.ROM"), "wb").write(rom)
    # precarga: CPU principal 8K = banco 0 (7020 en la mitad alta) + banco 1 (7040)
    hexf(os.path.join(salida, "tms7020_7040.hex"), b"\xff" * 2048 + r7020 + r7040)
    hexf(os.path.join(salida, "tms7041_7042.hex"), r7041 + r7042)
    hexf(os.path.join(salida, "sistema_exeltel.hex"), sistema)
    if voz is not None: hexf(os.path.join(salida, "vozrom.hex"), voz)
    open(os.path.join(salida, "TMS7042.ROM"), "wb").write(r7042)
    print("EXL100.ROM: %d bytes (sistema del Exeltel: %s)" % (len(rom), sis))

if __name__ == "__main__":
    main()
