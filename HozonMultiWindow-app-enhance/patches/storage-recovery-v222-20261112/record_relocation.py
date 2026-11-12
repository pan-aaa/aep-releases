from pathlib import Path
import hashlib,json,shutil
root=Path(__file__).resolve().parents[2]
archive=Path('C:/Users/W/.codex/build-cache/muwindown-aep-payloads-20261112')
here=Path(__file__).parent
rows=[]
for marker in sorted(archive.glob('*.verified.json')):
 data=json.loads(marker.read_bytes())
 manifest=marker.with_name(marker.name.replace('.verified.json','.json'))
 assert data['verified'] and hashlib.sha256(manifest.read_bytes()).hexdigest()==data['manifestSha256']
 m=json.loads(manifest.read_bytes());src=Path(m['source']);dst=Path(m['destination'])
 assert src.is_junction() and src.resolve()==dst.resolve()
 assert src.parent.parent==root/'.work' and archive.resolve() in dst.resolve().parents
 for p in (manifest,marker):
  target=here/p.name
  assert not target.exists()
  shutil.copy2(p,target)
 rows.append({'source':m['source'],'destination':m['destination'],'files':len(m['files']),
              'bytes':data['bytes'],'manifest':manifest.name,'manifestSha256':data['manifestSha256']})
assert len(rows)==12
report={'status':'completed-verified-relocation','relocations':rows,'files':sum(r['files'] for r in rows),
 'bytesRelocated':sum(r['bytes'] for r in rows),'freeBytesE':shutil.disk_usage(root).free,
 'currentFailedBuildMoved':False,'productionOrOutModified':False,'oldPathsPreservedByJunction':True,
 'initialAttempt':'Full cache prehash was stopped before copy or mutation; archive remained empty. Switched to 13-file payload directories.'}
with (here/'RESULT.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
print(json.dumps({k:v for k,v in report.items() if k!='relocations'},ensure_ascii=False))
