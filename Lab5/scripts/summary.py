"""Collect results from completed runs. Stop on a missing or failing check."""
from pathlib import Path
from hashlib import sha256
import re,sys
from check import reference

base=Path(__file__).resolve().parents[1]
out=base/'evidence'
out.mkdir(exist_ok=True)
rows=[]
hashes=[]
report=[]
stages=list(map(int,sys.argv[1:])) or list(range(1,5))
def require(path,pattern):
    lines=[l for l in path.read_text().splitlines() if re.search(pattern,l)]
    if not lines:
        raise RuntimeError(f'{path}: missing {pattern}')
    return lines[-1]

for n in stages:
    lab=f'Lab5-{n}'
    e=out/lab
    timing=(e/'CSSTE_timing_summary_routed.rpt').read_text()
    util=(e/'CSSTE_utilization_placed.rpt').read_text()
    raw=timing.split('WNS(ns)',1)[1].splitlines()[2].split()
    wns,whs=raw[0],raw[4]
    assert all(float(raw[i])>=0 for i in (0,4,8))
    assert 'unconstrained_internal_endpoints (0)' in timing
    require(e/'CSSTE_route_status.rpt',r'nets with routing errors.*:\s+0\s*:\s*$')
    def count(tag):
        return re.search(r'\| '+tag+r' +\|\s+(\d+)',util)[1]
    lut,ff,ram=map(count,['Slice LUTs','Slice Registers','Block RAM Tile'])
    rows.append([lab,lut,ff,ram,wns,whs])
    bit=base/'bitstreams'/f'{lab}.bit'
    assert bit.stat().st_size>3000000
    hashes.append(f'{sha256(bit.read_bytes()).hexdigest()}  {lab}.bit')
    soc=base/f'results/soc{n}/soc.log'
    report.append(require(soc,f'^PASS SOC stage={n} '))
    writes=[(int(l.split()[2]),int(l.split()[3],16)) for l in soc.read_text().splitlines() if l.startswith('W ')]
    assert writes==reference('h' if n==4 else 'P')[0],lab
    console=base/f'testgui{n}.console'
    if not console.is_file(): console=e/'gui.txt'
    report.append(require(console,f'^STATUS {lab} write_bitstream Complete! refresh=0'))
    report.append('Project '+require(console,f'^PASS SOC stage={n} '))
    print(lab,lut,ff,ram,wns,whs)
report.append(require(base/'results/vga/frame.log','^PASS VGA'))
report.append(require(base/'results/step/step.log','^PASS STEP'))
if len(stages)==4:
    (base/'bitstreams/SHA256SUMS').write_text('\n'.join(hashes)+'\n')
    (out/'implementation.tsv').write_text('Project\tLUT\tFF\tBRAM\tWNS(ns)\tWHS(ns)\n'+''.join('\t'.join(row)+'\n' for row in rows))
    (out/'soc.txt').write_text('\n'.join(report)+'\n')
    print('\n'.join(report))
