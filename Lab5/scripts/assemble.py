"""Regenerate course images and the two short test programs. Python 3 only."""
import re
from pathlib import Path
base = Path(__file__).resolve().parents[1] / 'programs'

def encode(line, pc, labels):
    if line == 'nop':
        return 0x13
    op, *args = re.split(r'[,\s()]+', line.rstrip(')'))
    def reg(s):
        assert re.fullmatch(r'x([0-9]|[12][0-9]|3[01])', s)
        return int(s[1:])
    d = reg(args[0])
    if op in ('lw','sw'):
        imm = int(args[1]) & 4095
        a = reg(args[2])
        if op == 'lw':
            return imm<<20 | a<<15 | 2<<12 | d<<7 | 3
        return (imm>>5)<<25 | d<<20 | a<<15 | 2<<12 | (imm&31)<<7 | 0x23
    if op == 'jal':
        off = labels[args[1]]-pc
        return ((off>>20)&1)<<31 | ((off>>1)&1023)<<21 | ((off>>11)&1)<<20 | (off&0xff000) | d<<7 | 0x6f
    a = reg(args[1])
    if op in ('beq','bne'):
        off = labels[args[2]]-pc
        return ((off>>12)&1)<<31 | ((off>>5)&63)<<25 | a<<20 | d<<15 | (op=='bne')<<12 | ((off>>1)&15)<<8 | ((off>>11)&1)<<7 | 0x63
    if op in ('addi','slli','srli'):
        return (int(args[2])&4095)<<20 | a<<15 | {'addi':0,'slli':1,'srli':5}[op]<<12 | d<<7 | 0x13
    return (op=='sub')<<30 | reg(args[2])<<20 | a<<15 | {'add':0,'sub':0,'slt':2,'xor':4}[op]<<12 | d<<7 | 0x33

def assemble(path):
    labels, lines = {}, []
    for raw in path.read_text().splitlines():
        line = raw.split('#')[0].strip()
        if line.endswith(':'):
            labels[line[:-1]] = len(lines)*4
        elif line:
            lines.append(line)
    return [encode(line,4*i,labels) for i,line in enumerate(lines)]

for f in sorted(base.glob('*.coe')) + sorted(base.glob('*.S')):
    if f.suffix=='.coe':
        body=f.read_text().split('vector=')[1].strip().rstrip(';')
        words=[int(x.strip(),16) for x in body.split(',')]
    else:
        words=assemble(f)
    assert 0<len(words)<=1024
    f.with_suffix('.mem').write_text(''.join(f'{w:08X}\n' for w in words+[0x13]*(1024-len(words))))
