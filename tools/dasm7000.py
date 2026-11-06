#!/usr/bin/env python3
"""Desensamblador lineal de TMS7000 (variante Exelvision: D7 = LVDP).
Uso: dasm7000.py fichero.bin direccion_base [desde hasta]"""
import sys
ALU = {2:"MOV",3:"AND",4:"OR",5:"XOR",6:"BTJO",7:"BTJZ",8:"ADD",9:"ADC",10:"SUB",11:"SBB",12:"MPY",13:"CMP",14:"DAC",15:"DSB"}
UNO = {2:"DEC",3:"INC",4:"INV",5:"CLR",6:"XCHB",7:"SWAP",8:"PUSH",9:"POP",10:"DJNZ",11:"DECD",12:"RR",13:"RRC",14:"RL",15:"RLC"}
JMP = ["JMP","JN","JZ","JC","JP","JPZ","JNZ","JNC"]
MISC = {0:"NOP",1:"IDLE",5:"EINT",6:"DINT",7:"SETC",8:"POP ST",9:"STSP",10:"RETS",11:"RETI",13:"LDSP",14:"PUSH ST"}
EXT = {8:"MOVD",10:"LDA",11:"STA",12:"BR",13:"CMPA",14:"CALL"}
def dis(m, pc, base):
    b = lambda i: m[pc - base + i] if 0 <= pc-base+i < len(m) else 0
    op = b(0); g, k = op >> 4, op & 15
    rel = lambda o, n: "$%04X" % ((pc + n + (o - 256 if o > 127 else o)) & 0xFFFF)
    if g == 0: return 1, MISC.get(k, "DB >%02X" % op)
    if 1 <= g <= 7 and k >= 2:
        mn = ALU[k]
        src = {1:"R%d"%b(1), 2:"%%>%02X"%b(1), 3:"R%d"%b(1), 4:"R%d"%b(1), 5:"%%>%02X"%b(1), 6:"B", 7:"%%>%02X"%b(1)}[g]
        n = 1 if g == 6 else 2
        if g in (4, 7): dst = "R%d" % b(2); n = 3
        else: dst = "A" if g in (1, 2, 6) else "B"
        s = "%s %s,%s" % (mn, src, dst)
        if k in (6, 7): s += "," + rel(b(n), n + 1); n += 1
        return n, s
    if g in (8, 9, 10):
        if g == 8 and k == 0: return 2, "MOVP P%d,A" % b(1)
        if g == 9 and k == 1: return 2, "MOVP P%d,B" % b(1)
        if 2 <= k <= 7:
            mn = ALU[k] + "P"
            if g == 8: s, n = "%s A,P%d" % (mn, b(1)), 2
            elif g == 9: s, n = "%s B,P%d" % (mn, b(1)), 2
            else: s, n = "%s %%>%02X,P%d" % (mn, b(1), b(2)), 3
            if k in (6, 7): s += "," + rel(b(n), n + 1); n += 1
            return n, s
        if k in EXT:
            if g == 8: a, n = "@>%04X" % (b(1) << 8 | b(2)), 3
            elif g == 9: a, n = "*R%d" % b(1), 2
            else: a, n = "@>%04X(B)" % (b(1) << 8 | b(2)), 3
            if k == 8: return n + 1, "MOVD %s,R%d" % (a.replace("@", "%"), b(n))
            return n, "%s %s" % (EXT[k], a)
        return 1, "DB >%02X" % op
    if g in (11, 12, 13):
        r = {11:"A", 12:"B"}.get(g); n = 1
        if g == 13:
            if op == 0xD7: return 2, "LVDP"
            r = "R%d" % b(1); n = 2
        if k == 0: return n, "MOV A,%s" % r
        if k == 1: return n, "MOV B,%s" % r
        s = "%s %s" % (UNO[k], r)
        if k == 10: s += "," + rel(b(n), n + 1); n += 1
        return n, s
    if g == 14 and k < 8: return 2, "%s %s" % (JMP[k], rel(b(1), 2))
    return 1, "TRAP %d" % (op & 0x1F ^ 0x1F) if op >= 0xE8 else "DB >%02X" % op
if __name__ == "__main__":
    m = open(sys.argv[1], "rb").read(); base = int(sys.argv[2], 16)
    pc = int(sys.argv[3], 16) if len(sys.argv) > 3 else base
    fin = int(sys.argv[4], 16) if len(sys.argv) > 4 else base + len(m)
    while pc < fin:
        n, s = dis(m, pc, base)
        print("%04X  %-12s %s" % (pc, " ".join("%02X" % m[pc - base + i] for i in range(n) if pc-base+i < len(m)), s))
        pc += n
