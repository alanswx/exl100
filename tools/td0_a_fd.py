#!/usr/bin/env python3
"""Convierte imagenes Teledisk (.td0, sin compresion avanzada) del EXL 100 a
.fd crudo: 80 pistas x 2 caras x 16 sectores x 256 bytes = 655360 bytes,
orden pista 0 cara 0, pista 0 cara 1, pista 1 cara 0... sectores 0..15.

Uso: td0_a_fd.py entrada.td0 [salida.fd]   (-v para listar el contenido)"""
import sys, struct

def leer_td0(d):
    if d[:2] == b"td":
        raise SystemExit("compresion avanzada (LZH) no soportada: descomprimela con td02imd/teledisk")
    if d[:2] != b"TD": raise SystemExit("no es un fichero Teledisk")
    pos = 12
    if d[7] & 0x80:                     # bloque de comentario
        n = struct.unpack_from("<H", d, 14)[0]
        pos = 12 + 10 + n
    pistas = []
    while pos < len(d):
        nsec, cil, cara = d[pos], d[pos+1], d[pos+2]
        pos += 4
        if nsec == 0xFF: break
        secs = []
        for _ in range(nsec):
            c, h, s, tam, flags = d[pos:pos+5]; pos += 6
            datos = None
            if not (flags & 0x30) and tam < 8:
                ln, cod = struct.unpack_from("<HB", d, pos); bloque = d[pos+3:pos+2+ln]; pos += 2 + ln
                n = 128 << tam
                if cod == 0: datos = bloque[:n]
                elif cod == 1:
                    rep = struct.unpack_from("<H", bloque, 0)[0]; datos = bloque[2:4] * rep
                elif cod == 2:
                    out = bytearray(); i = 0
                    while len(out) < n and i < len(bloque):
                        t = bloque[i]
                        if t == 0: l = bloque[i+1]; out += bloque[i+2:i+2+l]; i += 2 + l
                        else:
                            rep = bloque[i+1]; l = 1 << t; out += bloque[i+2:i+2+l] * rep; i += 2 + l
                    datos = bytes(out)
                datos = (datos or b"")[:n].ljust(n, b"\xE5")
            secs.append((c, h, s, tam, datos))
        pistas.append((cil, cara, secs))
    return pistas

def main():
    args = [a for a in sys.argv[1:] if a != "-v"]
    pistas = leer_td0(open(args[0], "rb").read())
    if "-v" in sys.argv:
        for cil, cara, secs in pistas[:4]:
            print("pista %d cara %d: sectores %s, tam %s" % (cil, cara, [s[2] for s in secs], sorted({128 << s[3] for s in secs})))
        print("... %d pistas" % len(pistas))
    img = bytearray(b"\xE5" * 655360)
    for cil, cara, secs in pistas:
        for c, h, s, tam, datos in secs:
            if datos is None or not (0 <= s <= 15) or c >= 80 or h > 1: continue
            off = ((c * 2 + h) * 16 + s) * 256
            img[off:off+256] = datos[:256]
    if len(args) > 1: open(args[1], "wb").write(img)
    return img

if __name__ == "__main__":
    main()
