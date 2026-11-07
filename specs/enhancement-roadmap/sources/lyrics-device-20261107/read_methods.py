from pathlib import Path
import re, sys
root=Path(__file__).resolve().parent
p=root/sys.argv[1]
pattern=re.compile(sys.argv[2])
print('FILE '+str(p.relative_to(root)))
lines=p.read_text(encoding='utf-8').splitlines()
show=False; annotation=False
for i,line in enumerate(lines,1):
    if line.startswith('.method'): show=bool(pattern.search(line))
    if line.strip().startswith('.annotation'): annotation=True
    if show and not annotation and line.strip() and not line.strip().startswith(('.line','.local','.end local','.restart local')):
        print(str(i)+': '+line)
    if line.strip()=='.end annotation': annotation=False
    if line=='.end method': show=False
