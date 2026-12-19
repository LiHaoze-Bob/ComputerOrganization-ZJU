"""Populate the existing Typst course report from summary.py output."""
from pathlib import Path
import csv
base=Path(__file__).resolve().parents[1]
rows=list(csv.reader((base/'evidence/implementation.tsv').open(),delimiter='\t'))[1:]
assert len(rows)==4
typ=base.parent/'typ' if (base.parent/'typ/lab5.typ').is_file() else base/'report-source'
target=typ/'assets/lab5/timing.typ'
target.write_text('''#table(columns:(1fr,1fr,1fr,1fr,1.2fr,1.2fr), inset:(x:5pt,y:4pt),
  stroke:(x:none,y:0.45pt+luma(185)), fill:(_,y)=>if y==0 {rgb("#edf2f3")},
  [工程],[LUT],[寄存器],[BRAM],[WNS / ns],[WHS / ns],
'''+''.join('  '+','.join('['+x.replace('Lab','')+']' for x in row)+',\n' for row in rows)+''')
时序统计针对已约束的内部路径。课程引脚文件未给出全部外部输入输出延迟。DRC 还提示配置电压属性缺失，以及异步复位可能影响 RAM 地址或控制信号。时序余量不能证明外部接口或复位瞬间一定可靠。
''')
