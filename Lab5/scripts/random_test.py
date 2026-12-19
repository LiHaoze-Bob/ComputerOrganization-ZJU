"""Generate 80 short RV32I programs and verify two laps of each using Icarus."""
import os,random,shutil,subprocess,tempfile
from pathlib import Path
import check

base=Path(__file__).resolve().parents[1]
temporary=tempfile.TemporaryDirectory()
work=Path(temporary.name)
check.root=work
(work/'programs').mkdir()
(work/'board').mkdir()
for path in (work/'data.mem',work/'board/data.mem'):
    shutil.copyfile(base/'board/data.mem',path)
subprocess.run(['iverilog','-g2012','-DINTERLOCK','-s','tb_cpu','-o',work/'core',
    *sorted(base.glob('rtl/*.v')),base/'board/ROM_D.v',base/'sim/RAM_B.v',
    base/'sim/tb_cpu.sv'],check=True)
random.seed(int(os.environ.get("LAB5_SEED", "5")))
wtotal=stotal=rtotal=0
for trial in range(80):
    code=[]
    for pc in range(50):
        d,a,b=[random.randrange(10) for _ in range(3)]
        choice=random.randrange(10)
        if choice<3:
            f=random.choice([0,1,2,4,5,6,7])
            ins=(random.randrange(2) if f==0 else 0)<<30 | b<<20 | a<<15 | f<<12 | d<<7 | 51
        elif choice<6:
            f=random.choice([0,1,2,4,5,6,7])
            imm=random.randrange(32 if f in (1,5) else 4096)
            ins=imm<<20 | a<<15 | f<<12 | d<<7 | 19
        elif choice==6:
            ins=random.randrange(8)*4<<20|2<<12|d<<7|3
        elif choice==7:
            ins=b<<20|2<<12|random.randrange(8)*4<<7|35
        elif choice==8 and pc<47:
            ins=b<<20|a<<15|random.randrange(2)<<12|random.choice([8,12,16])<<7|99
        elif pc<47:
            ins=random.choice([8,12,16])<<20|d<<7|111
        else: ins=19
        code.append(ins)
    off=-len(code)*4
    code.append(((off>>20)&1)<<31|((off>>1)&1023)<<21|((off>>11)&1)<<20|(off&0xff000)|111)
    for path in ['program.mem','programs/custom.mem']:
        (work/path).write_text(''.join(f'{v:08x}\n' for v in code+[19]*(1024-len(code))))
    w,s,t=check.reference('custom')
    log=subprocess.check_output(['vvp','./core','+CASE=3'],text=True,cwd=work).splitlines()
    def events(key,base):
        return [(int(a,base),int(b,16)) for k,cycle,a,b in (l.split() for l in log if l.startswith(key+' '))]
    if events('W',10)!=w or events('S',16)!=s or events('RET',16)!=t:
        raise AssertionError(f"Mismatch in random case {trial}")
    rtotal+=len(t);wtotal+=len(w);stotal+=len(s)
print('PASS 80 seeded programs',rtotal,'retirements',wtotal,'writes',stotal,'stores')
