"""Pin the existing OEM classes before generating the selected historical production sources."""
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
PROJECT=HERE.parents[1]
sys.path.insert(0,str(PROJECT/'scripts'))
from release_contract import require,sha
from smali_static_checks import definition
path=PROJECT/'metadata/feature-generation.json'
cfg=json.loads(path.read_text(encoding='utf-8'))
prefix='com/hozonauto/netahome/dockcard/media/'
require(prefix not in cfg['packagePrefixes'],'Already configured; do not repin unreviewed production')
snapshot=HERE/'before/metadata/feature-generation.json';snapshot.parent.mkdir(parents=True,exist_ok=True);snapshot.write_bytes(path.read_bytes())
cfg['packagePrefixes'].append(prefix)
baseline=json.loads((HERE/'baseline.json').read_text(encoding='utf-8'))['decoded']
hosts={item['path']:item for item in json.loads((HERE/'hosts.json').read_text(encoding='utf-8'))['hosts']}
preserved=[]
for p in sorted((PROJECT/'target/decoded/smali_classes3'/prefix).rglob('*.smali')):
    relative=p.relative_to(PROJECT/'target/decoded').as_posix()
    require(relative in baseline,'Unexpected new host before generation')
    expected=hosts[relative]['afterSha256'] if relative in hosts else baseline[relative]
    require(sha(p)==expected,'Unreviewed host change before pinning')
    preserved.append({'path':p.relative_to(PROJECT).as_posix(),'class':definition(p.read_bytes())['owner'],'sha256':sha(p)})
cfg['preservedHostClasses']=preserved
path.write_text(json.dumps(cfg,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'preservedOemClasses':len(preserved),'profile':'historical','configSha256':sha(path)}))
