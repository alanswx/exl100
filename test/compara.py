import sys
ref=[l.upper().split() for l in open(sys.argv[1]) if l.strip()]
dut=[l.upper().split() for l in open(sys.argv[2]) if l.strip()]
sem=sys.argv[3]
avisos=[l for l in dut if l[0] in ("CICLOS:","BLOQUEO","RESET:")]
for a in avisos: print("semilla %s: %s"%(sem," ".join(a)))
dut=[l for l in dut if l[0] not in ("CICLOS:","BLOQUEO","RESET:")]
r=[l for l in ref if l[0]!="RAM"]; d=[l for l in dut if l[0]!="RAM"]
n=min(len(r),len(d))
for i in range(n):
    if r[i]!=d[i]:
        print("semilla %s: DIFERENCIA en la instruccion %d"%(sem,i+1))
        for j in range(max(0,i-3),i+1):
            print("   ref %s\n   dut %s"%(" ".join(r[j])," ".join(d[j])))
        sys.exit(1)
rr=[l for l in ref if l[0]=="RAM"]; dr=[l for l in dut if l[0]=="RAM"]
if rr and dr and rr[0][1]!=dr[0][1]:
    a,b=rr[0][1],dr[0][1]
    dif=[k for k in range(256) if a[2*k:2*k+2]!=b[2*k:2*k+2]]
    print("semilla %s: RAM distinta en %s"%(sem,["%02X"%k for k in dif][:16])); sys.exit(1)
print("semilla %s: OK, %d instrucciones iguales%s"%(sem,n,"" if len(r)==len(d) else " (ref %d, dut %d)"%(len(r),len(d))))
