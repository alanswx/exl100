#!/usr/bin/env python3
"""Modelo de referencia del TMS7000 (sin perifericos) para contrastar el core.

Reproduce la semantica de MAME src/devices/cpu/tms7000 (hap, Tim Lindner):
registros, flags, pila y ciclos. La memoria es un unico espacio de 64K;
el fichero de perifericos (0100-01FF) se trata como RAM normal.

Uso: tms7000_ref.py programa.bin inicio_pc num_instrucciones [semilla]
Escribe por stdout una linea por instruccion: PC A B ST SP CICLOS
(estado DESPUES de ejecutarla), y al final "RAM <hex de 0000-00FF>".
"""
import sys

class TMS7000:
    def __init__(self, mem, lvdp=True):
        self.m = mem          # bytearray 64K
        self.pc = 0; self.sp = 0xFF; self.st = 0
        self.icount = 0
        self.lvdp = lvdp
        self.idle = False

    # --- memoria
    def r8(self, a): return self.m[a & 0xFFFF]
    ROM_BASE = 0xF800
    def w8(self, a, v):
        if (a & 0xFFFF) >= self.ROM_BASE: return     # la ROM interna no se escribe
        self.m[a & 0xFFFF] = v & 0xFF
    def rr(self, r): return self.m[r & 0xFF]
    def wr(self, r, v): self.m[r & 0xFF] = v & 0xFF
    def rr16(self, r): return (self.m[(r - 1) & 0xFF] << 8) | self.m[r & 0xFF]
    def wr16(self, r, v): self.m[(r - 1) & 0xFF] = (v >> 8) & 0xFF; self.m[r & 0xFF] = v & 0xFF
    def rp(self, p): return self.m[0x100 + (p & 0xFF)]
    def wp(self, p, v): self.m[0x100 + (p & 0xFF)] = v & 0xFF
    def r16(self, a): return (self.r8(a) << 8) | self.r8(a + 1)
    def imm8(self):
        v = self.r8(self.pc); self.pc = (self.pc + 1) & 0xFFFF; return v
    def imm16(self):
        h = self.imm8(); return (h << 8) | self.imm8()
    def push8(self, v): self.sp = (self.sp + 1) & 0xFF; self.wr(self.sp, v)
    def pull8(self): v = self.rr(self.sp); self.sp = (self.sp - 1) & 0xFF; return v
    def push16(self, v): self.push8(v >> 8); self.push8(v & 0xFF)
    def pull16(self):
        lo = self.pull8(); return lo | (self.pull8() << 8)

    # --- flags
    def set_nz(self, x): self.st = (self.st & 0x9F) | ((x >> 1) & 0x40) | (0 if (x & 0xFF) else 0x20)
    def set_c(self, x): self.st = (self.st & 0x7F) | ((x >> 1) & 0x80)
    def set_cnz(self, x): self.st = (self.st & 0x1F) | ((x >> 1) & 0xC0) | (0 if (x & 0xFF) else 0x20)
    @property
    def C(self): return (self.st >> 7) & 1

    # --- operaciones de dos operandos: devuelven resultado o None (sin escritura)
    def op2(self, k, p1, p2):
        if k == 2:   t = p2; self.set_cnz(t); return t
        if k == 3:   t = p1 & p2; self.set_cnz(t); return t
        if k == 4:   t = p1 | p2; self.set_cnz(t); return t
        if k == 5:   t = p1 ^ p2; self.set_cnz(t); return t
        if k == 6:   t = p1 & p2; self.set_cnz(t); self.shortbranch(t != 0); return None
        if k == 7:   t = (~p1 & p2) & 0xFF; self.set_cnz(t); self.shortbranch(t != 0); return None
        if k == 8:   t = p1 + p2; self.set_cnz(t); return t & 0xFF
        if k == 9:   t = p1 + p2 + self.C; self.set_cnz(t); return t & 0xFF
        if k == 10:  t = (p1 - p2) & 0xFFFF; self.set_nz(t); self.set_c(~t & 0xFFFF); return t & 0xFF
        if k == 11:  t = (p1 - p2 - (1 - self.C)) & 0xFFFF; self.set_nz(t); self.set_c(~t & 0xFFFF); return t & 0xFF
        if k == 12:
            self.icount += 39
            t = p1 * p2; self.set_cnz(t >> 8); self.wr16(1, t); return None
        if k == 13:  t = (p1 - p2) & 0xFFFF; self.set_nz(t); self.set_c(~t & 0xFFFF); return None
        if k == 14:  return self.dac(p1, p2)
        if k == 15:  return self.dsb(p1, p2)
        raise ValueError(k)

    LUT = [0x00, 0x06, 0x00, 0x66, 0x60, 0x66]
    def dac(self, p1, p2):
        self.icount += 2
        c = self.C
        h1, l1, h2, l2 = p1 >> 4, p1 & 15, p2 >> 4, p2 & 15
        d = 0 if (l1 + l2 + c) < 10 else 1
        if h1 + h2 == 9: d |= 2
        elif h1 + h2 > 9: d |= 4
        t = (p1 + p2 + c + self.LUT[d]) & 0xFF
        self.set_cnz(t)
        if d > 2: self.st |= 0x80
        return t
    def dsb(self, p1, p2):
        self.icount += 2
        c = 1 - self.C
        h1, l1, h2, l2 = p1 >> 4, p1 & 15, p2 >> 4, p2 & 15
        d = 0 if (l1 - c) >= l2 else 1
        if h1 == h2: d |= 2
        elif h1 < h2: d |= 4
        t = (p1 - p2 - c - self.LUT[d]) & 0xFF
        self.set_cnz(t)
        if d <= 2: self.st |= 0x80
        return t

    def shortbranch(self, cond):
        self.icount += 2
        d = self.imm8()
        if d & 0x80: d -= 256
        if cond:
            self.pc = (self.pc + d) & 0xFFFF
            self.icount += 2

    # --- un operando
    def op1(self, k, p):
        if k == 2:  t = (p - 1) & 0xFFFF; self.set_nz(t); self.set_c(~t & 0xFFFF); return t & 0xFF
        if k == 3:  t = p + 1; self.set_cnz(t); return t & 0xFF
        if k == 4:  t = ~p & 0xFF; self.set_cnz(t); return t
        if k == 5:  self.set_cnz(0); return 0
        if k == 7:  self.icount += 3; t = (p >> 4) | (p << 4); self.set_cnz(t); return t & 0xFF
        if k == 12: t = (p >> 1) | (p << 8) | ((p << 7) & 0x80); self.set_cnz(t); return t & 0xFF
        if k == 13: t = (p >> 1) | (p << 8) | (self.C << 7); self.set_cnz(t); return t & 0xFF
        if k == 14: t = (p << 1) | (p >> 7); self.set_cnz(t); return t & 0xFF
        if k == 15: t = (p << 1) | self.C; self.set_cnz(t); return t & 0xFF
        if k == 10: t = (p - 1) & 0xFF; self.shortbranch(t != 0); return t
        raise ValueError(k)

    def uno(self, op, r, cyc):
        """Bx/Cx/Dx: r = registro (0=A, 1=B, n), cyc = ciclos base."""
        k = op & 15
        self.icount += cyc
        if k == 6:   # xchb
            self.icount += 1
            p = self.rr(r); t = self.rr(1); self.set_cnz(t); self.wr(1, p); self.wr(r, t); return
        if k == 8:   # push
            self.icount += 1; t = self.rr(r); self.push8(t); self.set_cnz(t); return
        if k == 9:   # pop
            self.icount += 1; t = self.pull8(); self.wr(r, t); self.set_cnz(t); return
        if k == 11:  # decd
            self.icount += 4
            t = (self.rr16(r) - 1) & 0xFFFFFFFF
            self.wr16(r, t); self.set_nz(t >> 8); self.set_c(~(t >> 8) & 0xFFFFFF); return
        res = self.op1(k, self.rr(r))
        self.wr(r, res)

    def step(self):
        self.icount = 0
        op = self.imm8()
        self.op = op
        g, k = op >> 4, op & 15
        if g == 0:
            if op == 0x00: self.icount = 5
            elif op == 0x01: self.icount = 6; self.pc = (self.pc - 1) & 0xFFFF; self.idle = True
            elif op == 0x05: self.icount = 5; self.st |= 0xF0
            elif op == 0x06: self.icount = 5; self.st &= 0x0F
            elif op == 0x07: self.icount = 5; self.st = (self.st & ~0x40) | 0x80 | 0x20
            elif op == 0x08: self.icount = 6; self.st = self.pull8() & 0xF0
            elif op == 0x09: self.icount = 6; self.wr(1, self.sp)
            elif op == 0x0a: self.icount = 7; self.pc = self.pull16()
            elif op == 0x0b: self.icount = 9; self.pc = self.pull16(); self.st = self.pull8() & 0xF0
            elif op == 0x0d: self.icount = 5; self.sp = self.rr(1)
            elif op == 0x0e: self.icount = 6; self.push8(self.st)
            else: self.icount = 5
            return
        if 1 <= g <= 7:
            if k < 2: self.icount = 5; return   # ilegal
            if g == 1: self.icount = 8;  p2 = self.rr(self.imm8()); r = 0
            elif g == 2: self.icount = 7; p2 = self.imm8(); r = 0
            elif g == 3: self.icount = 8; p2 = self.rr(self.imm8()); r = 1
            elif g == 4: self.icount = 10; p2 = self.rr(self.imm8()); r = self.imm8()
            elif g == 5: self.icount = 7; p2 = self.imm8(); r = 1
            elif g == 6: self.icount = 5; p2 = self.rr(1); r = 0
            else: self.icount = 9; p2 = self.imm8(); r = self.imm8()
            res = self.op2(k, self.rr(r), p2)
            if res is not None: self.wr(r, res)
            return
        if g in (8, 9, 0xA):
            if g == 8 and k == 0:
                self.icount = 9; res = self.op2(2, self.rr(0), self.rp(self.imm8())); self.wr(0, res); return
            if g == 9 and k == 1:
                self.icount = 8; res = self.op2(2, self.rr(1), self.rp(self.imm8())); self.wr(1, res); return
            if 2 <= k <= 7:
                if g == 8:   self.icount = 10; p = self.imm8(); res = self.op2(k, self.rp(p), self.rr(0))
                elif g == 9: self.icount = 9;  p = self.imm8(); res = self.op2(k, self.rp(p), self.rr(1))
                else:        self.icount = 11; v = self.imm8(); p = self.imm8(); res = self.op2(k, self.rp(p), v)
                if res is not None: self.wp(p, res)
                return
            if k in (8, 0xa, 0xb, 0xc, 0xd, 0xe):
                base = {8: (15, 14, 17), 0xa: (11, 10, 13), 0xb: (11, 10, 13), 0xc: (10, 9, 12),
                        0xd: (12, 11, 14), 0xe: (14, 13, 16)}[k]
                if g == 8:   self.icount = base[0]; ea = self.imm16()
                elif g == 9: self.icount = base[1]; ea = self.rr16(self.imm8())
                else:        self.icount = base[2]; ea = (self.imm16() + self.rr(1)) & 0xFFFF
                if k == 8:
                    rd = self.imm8(); self.wr16(rd, ea); self.set_cnz(ea >> 8)
                elif k == 0xa:
                    t = self.r8(ea); self.wr(0, t); self.set_cnz(t)
                elif k == 0xb:
                    t = self.rr(0); self.w8(ea, t); self.set_cnz(t)
                elif k == 0xc:
                    self.pc = ea
                elif k == 0xd:
                    t = (self.rr(0) - self.r8(ea)) & 0xFFFF; self.set_nz(t); self.set_c(~t & 0xFFFF)
                else:
                    self.push16(self.pc); self.pc = ea
                return
            self.icount = 5; return   # ilegal
        if g in (0xB, 0xC, 0xD):
            if g == 0xB: r = 0; cyc = 5
            elif g == 0xC: r = 1; cyc = 5
            else:
                if self.lvdp and op == 0xD7:
                    self.icount = 10; self.imm8(); self.rp(0x28); t = self.rp(0x24); self.wr(0, t); self.set_cnz(t); return
                r = self.imm8(); cyc = 7
            if k == 0:   # mov A,X
                self.icount = 8 if g == 0xD else 6
                t = self.rr(0); self.set_cnz(t); self.wr(r, t); return
            if k == 1:   # mov B,X
                self.icount = {0xB: 5, 0xC: 6, 0xD: 7}[g]
                t = self.rr(1); self.set_cnz(t); self.wr(r, t); return
            self.uno(op, r, cyc); return
        if g == 0xE and k < 8:
            self.icount = 3
            N, Z, C = (self.st >> 6) & 1, (self.st >> 5) & 1, (self.st >> 7) & 1
            cond = [True, N, Z, C, not (Z or N), not N, not Z, not C][k]
            self.shortbranch(cond); return
        # trap
        self.icount = 14
        self.push16(self.pc); self.pc = self.r16(0xFF00 | ((op << 1) & 0xFF))


def main():
    prog = open(sys.argv[1], "rb").read()
    TMS7000.ROM_BASE = int(sys.argv[2], 0)     # base de la ROM interna (no se escribe)
    n = int(sys.argv[3])
    mem = bytearray(65536)
    mem[0:len(prog)] = prog
    cpu = TMS7000(mem)
    # reset: como MAME, TRAP 0 con PC=0 apilado en R0/R1
    cpu.sp = 0xFF; cpu.st = 0
    cpu.push16(0); cpu.pc = cpu.r16(0xFFFE)
    for i in range(n):
        cpu.step()
        print("%04X %02X %02X %02X %02X %d" % (cpu.pc, mem[0], mem[1], cpu.st, cpu.sp, cpu.icount))
        if cpu.idle: break
    print("RAM " + mem[0:256].hex())

if __name__ == "__main__":
    main()
