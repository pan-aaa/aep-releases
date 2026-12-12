"""Freeze actual small inputs and create the D1-only source shadow. No production writes."""
from pathlib import Path
import hashlib, json, shutil
from datetime import datetime, timezone, timedelta
P=Path(__file__).resolve().parent
R=P.parents[1]
assert R.name=='HozonMultiWindow-app-enhance'
assert not (P/'BASELINE.json').exists()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
cfg=json.loads((R/'metadata/feature-generation.json').read_bytes())
names={p.relative_to(R).as_posix() for p in (R/'target/java').rglob('*.java')}
names.update('scripts/'+n for n in ['regenerate_features.py','regenerate_logging.py','release_contract.py','smali_static_checks.py','snapshot_log_methods.py'])
names.update(['metadata/local-tools.json','metadata/feature-generation.json','metadata/release-plan.json','.tools/app-enhance/scripts/RuntimeDex.java'])
for item in cfg['compileOnlyStubs']: names.update([item['path'],item['hostPath']])
for item in cfg.get('preservedHostClasses',[]): names.add(item['path'])
hosts=['target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$2.smali','target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$5.smali']
names.update(hosts)
manifest=[]
for name in sorted(names):
    src=R/name
    dst=P/'before'/name
    dst.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(src,dst)
    manifest.append({'path':name,'sha256':sha(src),'bytes':src.stat().st_size})
    if name.startswith('target/java/') or name in hosts:
        dst=P/'candidate'/name
        dst.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(src,dst)
(P/'generation').mkdir()
(P/'BASELINE.json').write_text(json.dumps({'schema':'media-follow-D1-baseline-v1','capturedAt':datetime.now(timezone(timedelta(hours=8))).isoformat(),'root':str(R),'files':manifest,'hostFiles':hosts,'productionWrites':False},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'files':len(manifest),'sourceFiles':len(list((P/'candidate/target/java').rglob('*.java'))),'productionWrites':False}))
