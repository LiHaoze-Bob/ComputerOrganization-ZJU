"""Draw cycle-sampled bus values from the XSim monitor, not analog timing."""
from pathlib import Path
from xml.sax.saxutils import escape
root=Path(__file__).resolve().parents[1]
typ=root.parent/'typ' if (root.parent/'typ/lab5.typ').is_file() else root/'report-source'
out=typ/'assets/lab5'
out.mkdir(exist_ok=True,parents=True)
def draw(n,prog,start,end,file):
    events={}
    for row in (root/f'results/cpu{n}/{prog}.log').read_text().splitlines():
        a=row.split()
        if a and a[0]=='C':
            _,k,pc,dp,inst,ep,d,c,t=a
            events[int(k)]=[pc[-2:],dp[-2:],inst,ep[-2:],d,c,t,'-']
        if a and a[0]=='W':
            events[int(a[1])][-1]='x'+a[2]
    labels=['PC IF','PC ID','Inst ID','PC EX','NOP IDEX','NOP IFID','PCSrc','WB rd']
    ink='#182c3b'; accent='#005c6b'; grid='#d0d9df'
    w=1080; x0=146; dx=(w-x0-4)/(end-start+1); dy=35
    svg=[f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="328">']
    def text(x,y,s,color=ink,pos='middle'):
        svg.append(f'<text x="{x}" y="{y}" text-anchor="{pos}" fill="{color}" font-size="19" font-family="Menlo">{escape(s)}</text>')
    def line(x,y,X,Y,c=grid,lw=1):
        svg.append(f'<path d="M{x} {y}L{X} {Y}" stroke="{c}" stroke-width="{lw}"/>')
    text(4,24,'Cycle',ink,'start')
    for k in range(start,end+1):
        x=x0+dx*(k-start)
        vals=events[k]
        if '1' in vals[4:6]:
            color='#def1f1' if vals[4]=='1' else '#f9eddb'
            svg.append(f'<rect x="{x}" width="{dx}" y="0" height="320" fill="{color}"/>')
        line(x,0,x,320)
        text(x+dx/2,24,str(k))
        for i,v in enumerate(vals):
            y=56+dy*i
            if i in (4,5,6):
                yy=y+(9 if v=='0' else -9)
                line(x,yy,x+dx,yy,accent,2.5)
                if k>start and events[k-1][i]!=v: line(x,y-9,x,y+9,accent,2.5)
            else:
                text(x+dx/2,y+6,v,accent if v!='-' else grid)
    for i,v in enumerate(labels):
        text(4,62+dy*i,v,ink,'start')
        line(0,38+dy*i,w,38+dy*i)
    svg.append('</svg>')
    (out/file).write_text('\n'.join(svg))
draw(4,'h',6,13,'raw.svg')
draw(4,'h',18,25,'branch.svg')
draw(4,'hazards',11,18,'fallthrough.svg')
