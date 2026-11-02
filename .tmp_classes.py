from pathlib import Path
import re
for lab in ['ep32','ep40']:
 t=Path('.tmp_'+lab+'.strings.txt').read_text(errors='ignore')
 vals=sorted(set(re.findall(r'L(?:com|org|android)/[^\s;]{8,}',t)))
 Path('.tmp_'+lab+'.classes.txt').write_text('\n'.join(vals))
 print(lab,len(vals))
 for k in ['Dock','Music','Media','Nnp','NNP','Split','Launcher','Navigation','Route','Sr','Input','Window','Theme','Persist','Error','Fallback','Gesture','Touch','Home','Phone','Call','Map']:
  h=[x for x in vals if k.lower() in x.lower()]
  print(k,len(h),' | '.join(h[:20]))
