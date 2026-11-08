"""Review the generated logger delta, install it, and add the exact compile-only ABI."""
from pathlib import Path
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'scripts'))
from release_contract import read_json, sha, require, load_normalizer, canonical_class
tools=read_json(ROOT/'metadata/local-tools.json')
sys.path.insert(0,str(ROOT/tools['toolRoot']/'scripts'))
from aep_runtime import canonical_smali

def write_json(path,value):
    reference=HERE/'before-production'/path.relative_to(ROOT)
    old=reference.read_bytes() if reference.exists() else path.read_bytes()
    newline='\r\n' if b'\r\n' in old else '\n'
    path.write_bytes((json.dumps(value,ensure_ascii=False,indent=2)+'\n').replace('\n',newline).encode('utf-8'))

directory=ROOT/'.work/logging-generation-izjrresr'
report=read_json(directory/'report.json')
require(report['inputs_unchanged'] and not report['stub_in_dex']
        and all(c['exit_code']==0 for c in report['commands']),'Logger generation failed')
require(not report['added_classes_vs_manifest'] and not report['removed_classes_vs_manifest'],'Logger closure changed')
normal=load_normalizer(read_json(ROOT/'metadata/build-baseline.json'),canonical_smali)
deps=read_json(ROOT/'metadata/logging-generation-dependencies.json')
comparisons=[]
for item in deps['generated_smali']:
    current=ROOT/item['path']
    require(sha(current)==item['sha256'],'Previous logger changed')
    generated=directory/'smali/classes'/current.relative_to(ROOT/'target/decoded/smali_classes2')
    old=canonical_class(current.read_bytes(),normal,canonical_smali)
    new=canonical_class(generated.read_bytes(),normal,canonical_smali)
    changed=[signature for signature in old[2].keys()|new[2].keys() if old[2].get(signature)!=new[2].get(signature)]
    expected={'ssLog(Ljava/lang/String;Ljava/lang/String;)V','ssDiagnosticCounters()[J'} if current.name=='RoadTestLog.smali' else set()
    require(set(changed)==expected,'Unexpected logger behavior change: '+str(changed))
    if not expected:
        require(old==new,'Non-logger field change')
    else:
        require(new[1].replace('.field private static sDiagnosticRotations:J\n','')==old[1], 'Unexpected logger field delta')
    comparisons.append({'path':item['path'],'beforeSha256':sha(current),'afterSha256':sha(generated),'semanticMethods':sorted(changed)})
    item['sha256']=sha(generated)
# Check every delta before writing any generated class.
for item in deps['generated_smali']:
    current=ROOT/item['path'];generated=directory/'smali/classes'/current.relative_to(ROOT/'target/decoded/smali_classes2')
    current.write_bytes(generated.read_bytes())
write_json(ROOT/'metadata/logging-generation-dependencies.json',deps)
stub=HERE/'compile-only/RoadTestLog.java'
host=ROOT/'target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestLog.smali'
feature=read_json(ROOT/'metadata/feature-generation.json')
require(not feature['compileOnlyStubs'],'Unexpected existing feature ABI stubs')
feature['compileOnlyStubs']=[{'path':stub.relative_to(ROOT).as_posix(),'sha256':sha(stub),
    'hostPath':host.relative_to(ROOT).as_posix(),'hostSha256':sha(host),
    'class':'Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;',
    'methods':['ssDiagnosticCounters()[J','ssLog(Ljava/lang/String;Ljava/lang/String;)V'],'fields':[]}]
write_json(ROOT/'metadata/feature-generation.json',feature)
# Preserve the existing JSON line-ending convention after the bounded source thaw.
for name in ['aep.json','release-plan.json']:
    p=ROOT/'metadata'/name;write_json(p,read_json(p))
receipt={'status':'logger_installed_requires_same_bytes_confirmation','report':directory.relative_to(ROOT).as_posix()+'/report.json',
    'reportSha256':sha(directory/'report.json'),'comparisons':comparisons,'unitTestsRun':False,'runtimeVerified':False}
(HERE/'logger-installation.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(receipt,ensure_ascii=False))
