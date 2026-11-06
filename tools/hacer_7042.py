#!/usr/bin/env python3
"""Firmware del TMS7042 (CPU de E/S del Exeltel/Amper) construido a partir de la
ROM del TMS7041 del EXL 100 (exl100_7041.bin, CRC 38f6fc7a), porque nadie ha
volcado la del 7042 real.

Nota: la ROM que MAME llama exeltel_7042.bin (CRC a0163507, marcada como mal
volcada; es tambien "TMS-7041 WX227" en el TOSEC) es ESTE MISMO 7041 con el
segundo y el tercer bloque de 1K intercambiados (lineas de direccion cruzadas
al volcarla). No es un 7042.

Cada parche esta justificado por lo que pide el sistema del Exeltel (ver la
cabecera de MAME src/mame/ti/exelv.cpp, lista de ordenes "EXELTEL only").

Uso: hacer_7042.py exl100_7041.bin salida.bin [salida.hex]"""
import sys

class Ensamblador:
    """Lo justo para los manejadores: bytes, etiquetas, saltos relativos y CALL."""
    def __init__(self, org): self.org, self.codigo, self.etiquetas, self.pend = org, bytearray(), {}, []
    def pc(self): return self.org + len(self.codigo)
    def et(self, n): self.etiquetas[n] = self.pc()
    def b(self, *v): self.codigo.extend(v)
    def rel(self, *op, dest):            # op + desplazamiento de 1 byte al final
        self.codigo.extend(op); self.codigo.append(0); self.pend.append(("rel", len(self.codigo) - 1, dest))
    def call(self, dest):
        self.codigo.extend([0x8E, 0, 0]); self.pend.append(("abs", len(self.codigo) - 2, dest))
    def resuelve(self):
        for tipo, i, d in self.pend:
            a = self.etiquetas[d]
            if tipo == "rel":
                dd = a - (self.org + i + 1); assert -128 <= dd < 128; self.codigo[i] = dd & 0xFF
            else: self.codigo[i], self.codigo[i + 1] = a >> 8, a & 0xFF

def parchea(r):
    r = bytearray(r)
    def tabla(orden, destino):            # tabla de ordenes del mailbox en F1E5
        o = 0x1E5 + 2 * orden
        r[o], r[o + 1] = destino >> 8, destino & 0xFF
    # 01: en el Exeltel va SIN parametro y significa "reactiva el teclado y los
    # mandos" (la manda la CPU principal tras cada clic de tecla). En el 7041
    # lleva un byte cuyo bit 0 activa (1) o desactiva (0) esas interrupciones,
    # y como el Exeltel no lo manda, se tragaba la orden siguiente. Se cambia
    # la espera y lectura del parametro (F361-F367) por MOV %>01,B y NOPs: el
    # resto del manejador del 7041 queda igual.
    assert r[0x361:0x368] == bytes([0xA7, 0x04, 0x04, 0xFC, 0x8E, 0xF1, 0x77]), "no es el 7041 esperado"
    r[0x361:0x368] = bytes([0x52, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00])
    # 0B (juego de caracteres): el sistema del Exeltel comprueba que la "A"
    # llega en el desplazamiento 0x280 (la compara con su copia en la ROM de
    # sistema y, si no coincide, reinicia la CPU de E/S con la orden 40 y lo
    # vuelve a pedir). En el 7041 la "A" esta en 0x28A desde F722: el 7042
    # envia desde F72C, un caracter mas adelante.
    assert r[0x2EB:0x2EF] == bytes([0x88, 0xF7, 0x22, 0x11]), "no es el 7041 esperado"
    r[0x2ED] = 0x2C                        # MOVD %>F722,R17 -> MOVD %>F72C,R17
    # 3) Tres caracteres de la fuente son distintos en el Exeltel: los toma
    #    DCexeltel (D. Coulom, dcexel.free.fr), que lleva la fuente dentro y la
    #    envia exactamente desde la misma posicion (lo que confirma el parche 2):
    #    el 126 es el (c) de "(c) 1987 EXELVISION" (en el 7041 es un grafico),
    #    el 27 una u con acento agudo (en el 7041, grave) y el 19 la c cedilla.
    fuente_exeltel = {19: bytes.fromhex('18081e2020221c000000'), 27: bytes.fromhex('00001a26222222000c10'), 126: bytes.fromhex('003c4299a1a199423c00')}
    for c, g in fuente_exeltel.items():
        r[0x72C + 10 * c: 0x72C + 10 * c + 10] = g

    # 4) Ordenes propias del Exeltel (00-17). El espacio del logotipo del
    #    EXL 100 (FC18-FFED, orden 0D del 7041) queda libre: alli va una tabla
    #    de 24 entradas y los manejadores nuevos. Rutinas del 7041 que se usan:
    #    F177 = leer el siguiente byte del mailbox en B, F1A1 = enviar B,
    #    F1C7 = RETS. Respuestas que espera el 7040 (su tabla en F701):
    #    0E + 1 byte -> R14 y fin de espera; 0F + 16K -> volcado de la ROM de voz.
    TABLA, CODIGO = 0xFC18, 0xFC48
    def en(addr, b): r[addr - 0xF000: addr - 0xF000 + len(b)] = b
    rets, f177, f1a1 = 0xF1C7, 0xF177, 0xF1A1
    c = lambda a: [0x8E, a >> 8, a & 0xFF]           # CALL @a
    PAIS = 0x00                                        # codigo de pais: sin datos todavia
    h = {}
    cod = bytearray(); base = CODIGO
    def manejador(nombre, b):
        h[nombre] = base + len(cod); cod.extend(b)
    # LEE: espera a que la CPU principal deje el byte (REV2, A2 = 1) y lo lee
    # con F177. F177 lee en el acto: el 7041 siempre espera A2 antes (como en
    # su orden 01). Sin esto se leian datos viejos y se rompia el handshake.
    manejador("LEE", [0xA7, 0x04, 0x04, 0xFC, 0x8C, 0xF1, 0x77])   # BTJZP %>04,P4,$; BR @F177
    f177 = h["LEE"]
    # 0C (CRC de la CPU de E/S): responde 0E 00 para que el 7040 no espere
    manejador("0C", [0x52, 0x0E] + c(f1a1) + [0xC5] + c(f1a1) + [0x0A])
    # 13 (prueba del mailbox): devuelve el byte recibido por 0E
    manejador("13", c(f177) + [0xC8, 0x52, 0x0E] + c(f1a1) + [0xC9] + c(f1a1) + [0x0A])
    # 15 (codigo de pais de la ROM de voz): 0E + codigo
    manejador("15", [0x52, 0x0E] + c(f1a1) + [0x52, PAIS] + c(f1a1) + [0x0A])
    # --- ROM de voz (paso 2): reproductor en los puertos 0120-0123 (exl_vsm.v)
    #     0120/0121 = direccion o frase, 0122 = orden (1 hablar direccion,
    #     2 hablar frase, 3 colocarse para leer) / estado b0 ocupado, 0123 = leer
    asm = Ensamblador(base + len(cod))
    # HABLA: A = orden; R28:R29 = direccion/frase. Espera a que acabe.
    asm.et("HABLA"); asm.b(0xB8, 0x12, 0x1C, 0x8B, 0x01, 0x20, 0x12, 0x1D, 0x8B, 0x01, 0x21, 0xB9, 0x8B, 0x01, 0x22)
    asm.et("ESP");   asm.b(0x8A, 0x01, 0x22); asm.rel(0x26, 0x01, dest="ESP"); asm.b(0x0A)
    # 17: dos bytes de direccion, hablar desde ella, 04
    asm.et("H17"); asm.b(*c(f177), 0xD1, 0x1C, *c(f177), 0xD1, 0x1D, 0x22, 0x01); asm.call("HABLA")
    asm.b(0x52, 0x04, *c(f1a1), 0x0A)
    # 0D: 24 bytes de descriptor (pares de 16 bits = numero de frase; FF = fin).
    #     Se guardan los 8 primeros en R20-R27 y se dicen las frases; luego 04.
    asm.et("H0D"); asm.b(0xD5, 0x1E)                                     # CLR R30
    asm.et("L0D"); asm.b(*c(f177), 0x62, 0x32, 0x1E, 0x5D, 0x08)         # B=byte; A=B; B=R30; CMP 8,B
    asm.rel(0xE3, dest="S0D"); asm.b(0xAB, 0x00, 0x14)                   # JC S0D; STA @>0014(B)
    asm.et("S0D"); asm.b(0xD3, 0x1E, 0x7D, 0x18, 0x1E); asm.rel(0xE6, dest="L0D")   # INC R30; CMP 24,R30; JNZ
    asm.b(0xD5, 0x1E)                                                    # CLR R30
    asm.et("P0D"); asm.b(0x32, 0x1E, 0x5D, 0x08); asm.rel(0xE3, dest="F0D")          # B=R30; CMP 8,B; JC fin
    asm.b(0xAA, 0x00, 0x14, 0x2D, 0xFF); asm.rel(0xE2, dest="F0D")       # LDA R20+B; CMP FF; JZ fin
    asm.b(0xD0, 0x1C, 0xC3, 0xAA, 0x00, 0x14, 0xD0, 0x1D, 0x22, 0x02)    # R28=A; INC B; R29=..; A=2
    asm.call("HABLA"); asm.b(0xD3, 0x1E, 0xD3, 0x1E); asm.rel(0xE0, dest="P0D")      # INC R30 x2; JMP
    asm.et("F0D"); asm.b(0x52, 0x04, *c(f1a1), 0x0A)                     # 04 = fin de voz
    # 07: parametro; 0F + los 16K de la ROM de voz
    asm.et("H07"); asm.b(*c(f177), 0x52, 0x0F, *c(f1a1))
    asm.b(0x22, 0x00, 0x8B, 0x01, 0x20, 0x8B, 0x01, 0x21, 0x22, 0x03, 0x8B, 0x01, 0x22)
    asm.b(0x88, 0x3F, 0xFF, 0x1D)                                        # MOVD %>3FFF,R29
    asm.et("L07"); asm.b(0x8A, 0x01, 0x23, 0xC0, *c(f1a1), 0xDB, 0x1D); asm.rel(0xE3, dest="L07")
    asm.b(0x0A)
    asm.resuelve()
    for k in ("H17", "H0D", "H07"): h[k[1:]] = asm.etiquetas[k]
    cod.extend(asm.codigo)
    en(CODIGO, bytes(cod))
    assert CODIGO + len(cod) <= 0xFFEE
    viejo = [r[0x1E5 + 2 * i] << 8 | r[0x1E6 + 2 * i] for i in range(14)]
    nueva = viejo + [rets] * 10                        # 0E-17: por defecto, nada
    nueva[0x07] = h["07"]
    nueva[0x0C] = h["0C"]
    nueva[0x0D] = h["0D"]                              # 0D = decir frases de la ROM de voz
    nueva[0x0E] = viejo[0x0A]                          # 0E = como 0A (mas datos de voz)
    nueva[0x13] = h["13"]; nueva[0x15] = h["15"]; nueva[0x17] = h["17"]
    en(TABLA, bytes(b for v in nueva for b in (v >> 8, v & 0xFF)))
    # el despachador (F1D0-F1DF) usa la tabla nueva y admite hasta 17
    assert r[0x1D0:0x1D2] == bytes([0x5D, 0x0E]) and r[0x1D8:0x1DB] == bytes([0xAA, 0xF1, 0xE5])
    r[0x1D1] = 0x18
    r[0x1D9:0x1DB] = bytes([TABLA >> 8, TABLA & 0xFF])
    r[0x1DE:0x1E0] = bytes([(TABLA + 1) >> 8, (TABLA + 1) & 0xFF])

    # 5) Caracteres espanoles del Amper (su 7042 llevaba un teclado espanol que
    #    no esta volcado). Glifos hechos con las letras de la propia fuente:
    #    n~ N~ !~ ?~ en las posiciones de la norma ISO 646 espanola (| \ [ ]) y
    #    a/i/o con tilde y u con dieresis en lugar de las francesas a^ e^ e" i".
    #    Se teclean con CTL + tecla (entradas libres, 'Z', de la tabla de CTL).
    FUENTE = 0x72C
    def filas(code):                     # de arriba abajo, 8 columnas
        b = r[FUENTE + (code - 1) * 10: FUENTE + (code - 1) * 10 + 10][::-1]
        return ["".join("#" if (v >> (7 - k)) & 1 else "." for k in range(8)) for v in b]
    def pon(code, fl):
        b = bytes(int(s.replace(".", "0").replace("#", "1"), 2) for s in fl)[::-1]
        r[FUENTE + (code - 1) * 10: FUENTE + (code - 1) * 10 + 10] = b
    agudo, dieresis = filas(0x11)[0:2], filas(0x15)[0:2]       # de la e acentuada y la e con dieresis
    tilde = ["...##.#.", "..#.##.."]
    N = filas(ord("N"))
    nuevos = {
        0x0F: agudo + filas(ord("a"))[2:],                      # a con tilde
        0x12: agudo + ["........"] + filas(ord("i"))[3:],      # i con tilde (sin el punto)
        0x15: agudo + filas(ord("o"))[2:],                      # o con tilde
        0x1A: dieresis + filas(ord("u"))[2:],                   # u con dieresis
        0x7C: tilde + filas(ord("n"))[2:],                      # n con tilde (ISO 646-ES: |)
        0x5C: tilde + ["........"] + [N[1], N[3], N[4], N[5], N[7]] + ["........", "........"],  # N con tilde (\)
        0x5D: ["." + s[::-1][:-1] for s in filas(ord("?"))[::-1]],   # interrogacion de apertura (])
        0x1C: agudo + filas(ord("u"))[2:],                      # u con tilde (en el 7041, u con acento grave)
        0x5B: filas(ord("!"))[::-1],                            # admiracion de apertura ([)
    }
    for code, fl in nuevos.items():
        pon(code, fl)
    # CTL + tecla (canal del MC14497) -> caracter espanol
    CTL_TABLA = 0x662
    ctl = {7: 0x7C, 11: 0x5C, 19: 0x5B, 14: 0x5D, 27: 0x0F, 31: 0x12, 45: 0x15, 6: 0x1C, 25: 0x1A}
    for canal, code in ctl.items():
        assert r[CTL_TABLA + canal] == 0x5A, "canal %d de CTL ocupado" % canal
        r[CTL_TABLA + canal] = code
    return r

if __name__ == "__main__":
    r = parchea(open(sys.argv[1], "rb").read())
    open(sys.argv[2], "wb").write(r)
    if len(sys.argv) > 3:
        open(sys.argv[3], "w").write("".join("%02x\n" % b for b in r))
    print("firmware 7042: %d bytes" % len(r))
