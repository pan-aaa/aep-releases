"""Read-only production Standards evidence; no builds, Git, device or tests."""
from pathlib import Path
import datetime
import hashlib
import json
import re
import subprocess
import sys

sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
INTEGRATION=ROOT/'patches/v218-mainline-integration-20261110'
R2=ROOT/'patches/sr-position-observer-candidate-20261110-r2'
REVIEW=ROOT/'patches/sr-position-observer-independent-review-20261110-r2'
OLD=ROOT/'patches/v217-mainline-integration-20261110'
PINS={'production-verification.json':'d00ace1a5153ec31b46e6b52ea8393fdbe9bdf2953c91a4565907d81554060e3',
      'RECEPTION.json':'c77e70576ea5f3732eb7bd434af6aae660c0f6ed3ec138098d75ddcc3b777297',
      'TOOLS-PREPARATION.json':'e28e58dce537f3800008d49b308eaaff46eee59a6a2b3cb280e59b173051b7b7'}
PYTHON=Path('E:/WorkBuddy/resources/vendor/python/python.exe')

def sha(raw):return hashlib.sha256(raw).hexdigest()
def load(path):return json.loads(path.read_text(encoding='utf-8-sig'))
def save(name,value):
    path=HERE/name;path.parent.mkdir(parents=True,exist_ok=True)
    with path.open('x',encoding='utf-8',newline='\n') as out:
        json.dump(value,out,ensure_ascii=False,indent=2);out.write('\n')
def copy(source,relative):
    raw=source.read_bytes();target=HERE/'sources'/relative
    target.parent.mkdir(parents=True,exist_ok=True)
    with target.open('xb') as out:out.write(raw)
    return dict(source=str(source),copy=target.relative_to(HERE).as_posix(),bytes=len(raw),sha256=sha(raw))

def prepare():
    rows=[]
    for name,pin in PINS.items():
        assert sha((INTEGRATION/name).read_bytes())==pin,name
    initial=[INTEGRATION/name for name in [*PINS,'INPUTS-BEFORE.json','verification.json','DELIVERY-DRAFT.md',
             'apply_reviewed.py','prepare_tools.py','verify_combined.py','finalize_production.py','freeze_inputs.py']]
    initial += [OLD/name for name in ['FREEZE.json','RECEPTION.json','verify_combined.py','finalize_production.py','freeze_inputs.py']]
    initial += [ROOT/'metadata'/name for name in ['feature-generation.json','release-plan.json','aep.json']]
    initial += [R2/name for name in ['SHA256.json','INTEGRATION.json','EDITS.json','SCHEMA.json','READING.md']]
    initial += [REVIEW/name for name in ['SHA256.json','REVIEW.json','CLOSURE.json','REPORT.md']]
    for path in initial:rows.append(copy(path,Path(path.relative_to(ROOT))))
    docs=[Path('E:/muwindown/specs/enhancement-roadmap/spec.md'),
          Path('C:/Users/W/.agents/skills/code-review/SKILL.md'),
          Path('C:/Users/W/.agents/skills/app-enhance/SKILL.md'),
          Path('C:/Users/W/.agents/skills/app-enhance/references/sop.md'),
          Path('C:/Users/W/.agents/skills/app-enhance/references/smali.md')]
    for number,path in enumerate(docs):rows.append(copy(path,Path('standards')/(str(number)+'-'+path.name)))
    receipt=load(INTEGRATION/'RECEPTION.json');production=load(INTEGRATION/'production-verification.json')
    tool=load(INTEGRATION/'TOOLS-PREPARATION.json')
    save('INITIAL-SOURCES.json',dict(pins=PINS,files=rows))
    projection=dict(productionKeys=list(production),receptionKeys=list(receipt),tools=tool,
       targets=receipt['targets'],preservedHosts=receipt['preservedNewPackageHosts'],
       changedProductionFiles=production['changedProductionFiles'],
       generation=production['featureGeneration'],combined=production['combinedVerification'])
    save('SCOPE-PROJECTION.json',projection)
    print(json.dumps(dict(productionKeys=list(production),receptionKeys=list(receipt),
         tools=tool,targets=receipt['targets'],preservedHostCount=len(receipt['preservedNewPackageHosts']),
         changedProductionFiles=production['changedProductionFiles'],generation=production['featureGeneration'],
         combined=production['combinedVerification']),ensure_ascii=False))

def record(label,argv,expected=0):
    destination=HERE/'commands'/label;destination.mkdir(parents=True)
    row=dict(argv=list(map(str,argv)),cwd=str(HERE),expectedExit=expected,
       start=datetime.datetime.now(datetime.timezone.utc).isoformat())
    p=subprocess.run(row['argv'],cwd=HERE,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
    row.update(end=datetime.datetime.now(datetime.timezone.utc).isoformat(),exit=p.returncode,expectedResult=p.returncode==expected)
    for name in ('stdout','stderr'):
        raw=getattr(p,name);(destination/(name+'.txt')).write_bytes(raw)
        row[name]=dict(path=(destination/(name+'.txt')).relative_to(HERE).as_posix(),bytes=len(raw),sha256=sha(raw))
    save(destination/'COMMAND.json',row)
    print(json.dumps(dict(label=label,exit=p.returncode,expectedResult=row['expectedResult'])))
    if not row['expectedResult']:
        print(p.stdout.decode('utf-8','replace')[:2500]);print(p.stderr.decode('utf-8','replace')[:2500]);raise SystemExit(1)

if __name__=='__main__':
    if sys.argv[1]=='prepare':prepare()
    elif sys.argv[1]=='python':record(sys.argv[2],[PYTHON,'-X','utf8','-B',*sys.argv[3:]])
    else:raise SystemExit('unknown review action')
