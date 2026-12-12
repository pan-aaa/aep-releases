from pathlib import Path
import json,shutil
P=Path(__file__).resolve().parent
rows=[]
for d in sorted((P/'generation').iterdir()):
    if d.is_dir():rows.append(dict(path=d.name,bytes=sum(p.stat().st_size for p in d.rglob('*') if p.is_file())))
value=dict(generationChildren=rows,totalBytes=sum(r['bytes'] for r in rows),freeEBytes=shutil.disk_usage(P).free,
           physicalRoot=str(P.resolve()),largeApkCopied=False,fullDecodeCreated=False)
(P/'SPACE-AUDIT.json').write_text(json.dumps(value,indent=2)+'\n')
print(json.dumps(value))
