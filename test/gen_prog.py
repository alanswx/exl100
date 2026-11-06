#!/usr/bin/env python3
"""Genera una imagen de 64K aleatoria para la prueba del TMS7000.
Vector de reset (FFFE) -> 0200. El resto, bytes aleatorios."""
import sys, random
semilla = int(sys.argv[2]) if len(sys.argv) > 2 else 1
random.seed(semilla)
m = bytearray(random.getrandbits(8) for _ in range(65536))
m[0xFFFE] = 0x02; m[0xFFFF] = 0x00
# que haya mas opcodes utiles que ilegales en la zona de arranque:
# sesgar hacia instrucciones documentadas
validos = [x for x in range(256) if not (
    (x >> 4 in (1,2,3,4,5,6,7) and x & 15 < 2) or x in (0x02,0x03,0x04,0x0c,0x0f,0x81,0x89,0x8f,0x90,0x99,0x9f,0xa0,0xa1,0xa9,0xaf))]
i = 0x200
while i < 0x8000:
    m[i] = random.choice(validos); i += 1
    for _ in range(random.randint(0, 3)):
        if i < 0x8000: m[i] = random.getrandbits(8); i += 1
open(sys.argv[1], "wb").write(m)
