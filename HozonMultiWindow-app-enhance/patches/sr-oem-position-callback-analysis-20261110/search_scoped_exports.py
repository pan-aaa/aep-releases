"""Bounded search of already collected framework text exports, no DEX parsing."""
from pathlib import Path
import hashlib,json,subprocess
ROOT=Path(__file__).resolve().parent
APP=ROOT.parents[1]
scopes=[APP/'.work/car1-sr-framework-20261110T122639',
 APP/'patches/v216-sr-display-isolated-20261110/framework-supplement',
 APP/'patches/sr-desktop-clip-analysis-20261110',
 APP/'patches/sr-position-recovery-analysis-20261110',
 APP/'patches/v217-production-independent-review-recovery-20261110/evidence/supplement']
scopes=[p for p in scopes if p.is_dir()]
argv=['rg','-l','-uu','-F','-e','Landroid/view/SurfaceView$1;','-e','android.view.SurfaceView$1',
 '-g','*.smali','-g','*.java','-g','*.txt','-g','*.json','-g','*.tsv','-g','*.md',*map(str,scopes)]
p=subprocess.run(argv,capture_output=True);assert p.returncode in [0,1]
rows=[]
for path in sorted({Path(s).resolve() for s in p.stdout.decode('utf-8-sig').splitlines()},key=str):
 raw=path.read_bytes();lines=raw.decode('utf-8-sig').splitlines();hits=[]
 for i,line in enumerate(lines,1):
  if 'Landroid/view/SurfaceView$1;' in line or 'android.view.SurfaceView$1' in line:
   hits.append(dict(line=i,text=line if len(line)<=2000 else None,characters=len(line)))
 rows.append(dict(path=str(path),bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest(),hits=hits))
out=dict(argv=argv,exitCode=p.returncode,stderr=p.stderr.decode('utf-8','replace'),scopes=list(map(str,scopes)),files=rows,
 boundary='Bounded existing framework-related text exports only; no target binary parsing or claim about every local archive.')
(ROOT/'evidence/scoped-text-search.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='searched',filesWithIdentity=len(rows),hits=sum(len(r['hits']) for r in rows),longLines=sum(h['text'] is None for r in rows for h in r['hits']))))
