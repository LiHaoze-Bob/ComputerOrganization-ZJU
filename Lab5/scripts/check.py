"""Compare every WB write and store to two loops of an independent RV32I interpreter."""
from pathlib import Path
import sys

root=Path(__file__).resolve().parents[1]
def sx(x,n):
    return (x ^ (1<<(n-1))) - (1<<(n-1))

def reference(name):
    mem=[int(w,16) for w in (root/'board/data.mem').read_text().split()]
    code=[int(w,16) for w in (root/'programs'/f'{name}.mem').read_text().split()]
    r=[0]*32
    pc=loops=0
    writes,stores,trace=[],[],[]
    while loops<2:
        assert pc%4==0 and 0<=pc<4096 and len(trace)<300
        w=code[pc//4]
        trace.append((pc,w))
        op,fun,rd=w&127,(w>>12)&7,(w>>7)&31
        a,b=r[(w>>15)&31],r[(w>>20)&31]
        imm=sx(w>>20,12)
        nxt=pc+4
        v=None
        if op in (0x13,0x33):
            if op==0x13:
                b=imm & 0xffffffff
            v={0:a-b if op==0x33 and w>>30 else a+b,1:a<<(b%32),
               2:int(sx(a,32)<sx(b,32)),4:a^b,5:a>>(b%32),6:a|b,7:a&b}[fun]
        elif op==3:
            v=mem[(a+imm)//4]
        elif op==0x23:
            addr=a+sx((w>>25)<<5|rd,12)
            mem[addr//4]=b
            stores.append((addr,b))
        elif op==0x63:
            if (a==b)==(fun==0):
                nxt=pc+sx((w>>31)<<12|(rd&1)<<11|((w>>25)&63)<<5|(rd&30),13)
        elif op==0x6f:
            v=pc+4
            nxt=pc+sx((w>>31)<<20|(w&0xff000)|((w>>20)&1)<<11|((w>>21)&1023)<<1,21)
        else:
            raise ValueError(hex(w))
        if v is not None and rd:
            r[rd]=v&0xffffffff
            writes.append((rd,r[rd]))
        pc=nxt
        if pc==0: loops+=1
    return writes,stores,trace

def check(n,name,path):
    lines=path.read_text().splitlines()
    def events(key,base):
        return [(int(a,base),int(b,16)) for k,t,a,b in
                (l.split() for l in lines if l.startswith(key+' '))]
    writes=events('W',10)
    stores=events('S',16)
    trace=events('RET',16)
    done=next(l for l in lines if l.startswith('DONE '))
    w,s,t=reference(name)
    if n<4 and name=='h':
        first=next(v for d,v in writes if d==6)
        assert first==1 and (21,2) in writes and (23,3) in writes and (25,1) in writes
        print(f'EXPECTED HAZARD Lab5-{n} h: first x6={first:08x}, wrong-path x21/x23/x25; {done}')
        return
    assert stores==s,(name,'stores',stores,s)
    assert writes==w,(name,'writes',writes,w)
    if n==4:
        assert trace==t,(name,'retire',trace,t)
        expected={'P':(0,6),'h':(8,18),'signed':(0,18),'hazards':(44,42)}[name]
        assert done.endswith('raw=%d control=%d'%expected),done
    print(f'PASS Lab5-{n} {name}: {len(w)} writes, {len(s)} stores, {len(trace)} tracked PCs; {done}')

if __name__=='__main__':
    for n in map(int,sys.argv[1:] or range(1,5)):
        for name in ['P','h','signed']+(['hazards'] if n==4 else []):
            check(n,name,root/f'results/cpu{n}/{name}.log')
