"""Search existing local text exports for the exact OEM listener identity."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parent
APP = ROOT.parents[1]
argv = ['rg', '-l', '-uu', '-F', '-e', 'Landroid/view/SurfaceView$1;', '-e', 'android.view.SurfaceView$1',
    '-g', '*.smali', '-g', '*.java', '-g', '*.txt', '-g', '*.json', '-g', '*.tsv', '-g', '*.md',
    '-g', '!sr-oem-position-callback-analysis-20261110/**', str(APP/'.work'), str(APP/'patches')]
p = subprocess.run(argv, capture_output=True)
assert p.returncode in [0,1]
paths = sorted({Path(s).resolve() for s in p.stdout.decode('utf-8-sig').splitlines() if s.strip() and not Path(s).resolve().is_relative_to(ROOT)}, key=str)
rows = []
for path in paths:
    raw = path.read_bytes()
    lines = raw.decode('utf-8-sig').splitlines()
    hits = []
    for index,line in enumerate(lines,1):
        if 'Landroid/view/SurfaceView$1;' in line or 'android.view.SurfaceView$1' in line:
            hits.append(dict(line=index, text=line if len(line)<=2000 else None, characters=len(line), longLineSha256=hashlib.sha256(line.encode('utf-8')).hexdigest() if len(line)>2000 else None))
    rows.append(dict(path=str(path), bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest(), hits=hits))
out = dict(argv=argv, exitCode=p.returncode, stdoutBytes=len(p.stdout), stderr=p.stderr.decode('utf-8', errors='replace'),
    files=rows, scope='Existing .work and patches text files, hidden/ignored included. This output directory is excluded. Archives/binaries are not text searched.')
(ROOT/'evidence/text-export-search.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(dict(status='searched', filesWithIdentity=len(rows), totalHits=sum(len(r['hits']) for r in rows), longLines=sum(h['text'] is None for r in rows for h in r['hits']))))
