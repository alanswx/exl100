#!/usr/bin/env python3
"""Lista los bloques de cintas .K7 del EXL 100 (nombre para LOAD "1.NOMBRE").
Uso: k7_info.py fichero.k7 [mas ficheros]"""
import sys
for f in sys.argv[1:]:
    d = open(f, "rb").read(); i = 0; print(f)
    while i < len(d):
        while i < len(d) and d[i] == 0x55: i += 1
        if i + 10 > len(d): break
        h = d[i+1:i+10]; fin = h[6] << 8 | h[5]; ini = h[8] << 8 | h[7]
        nom = bytes(c & 0x7F for c in h[3::-1]).decode("latin1")
        tipo = "parametros" if ini == 0xC02A else "datos %04X-%04X" % (ini, fin)
        print("   %-4s  %s" % (nom, tipo))
        i += 10 + fin - ini + 3
