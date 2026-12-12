"""Check links, official evidence, arithmetic and public input hashes; seal study files only."""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
import ast,hashlib,json,re
from decimal import Decimal,ROUND_HALF_UP
from datetime import datetime,timezone,timedelta

ROOT=Path(__file__).resolve().parent
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
if (ROOT/'RESEARCH-DELIVERY.json').exists():raise ValueError('Preserve earlier seal')
report=(ROOT/'RESULT.md').read_text(encoding='utf-8')
missing=[]
for target in re.findall(r'\]\(([^)]+)\)',report):
    if not target.startswith(('https://','http://','#')) and not (ROOT/target).exists():missing.append(target)
if missing:raise ValueError('Missing report links: '+str(missing))
sources=json.loads((ROOT/'SOURCES.json').read_bytes())
for source in sources['sources']:
    records=json.loads((ROOT/source['receipt']).read_bytes())
    evidence=next(item for item in records if item['id']==source['id'])
    if evidence.get('httpStatus')!=200 or not evidence.get('excerpts') or source['responseBodySha256']!=evidence['bodySha256']:
        raise ValueError('Unbound source: '+source['id'])
    if '404' in str(evidence.get('title','')):raise ValueError('Soft404 source')
local=json.loads((ROOT/'LOCAL-INPUTS-RECHECK.json').read_bytes())
for item in local['checks']:
    if sha(Path(item['path']))!=item['expected']:raise ValueError('Public local input drift')
cost=json.loads((ROOT/'COST-MODEL-VERIFIED.json').read_bytes())
for case in cost['scenarios']:
    size=Decimal(cost['aepBytes'])/case['billedUnitBytes']
    actual=size*20*Decimal('0.12')+size*case['downloads']*Decimal('0.50')+Decimal(120000+case['downloads'])/10000*Decimal('0.01')
    rounded=str(actual.quantize(Decimal('0.01'),rounding=ROUND_HALF_UP))
    if rounded!=case['totalCnyNoFreeQuota']:raise ValueError('Cost arithmetic differs')
for name in ['fetch_official_sources.py','finish_research.py','seal_research.py']:
    ast.parse((ROOT/name).read_text(encoding='utf-8'))
files=['RESULT.md','CHECKPOINT.md','SOURCES.json','COST-MODEL-VERIFIED.json','COST-MODEL.json',
       'LOCAL-INPUTS.json','LOCAL-INPUTS-RECHECK.json','OSS-PRICE-CONTEXT.json',
       'fetch_official_sources.py','finish_research.py','seal_research.py']
files += [p.name for p in sorted(ROOT.glob('OFFICIAL-SOURCE-RECEIPTS*.json'))]
artifacts=[{'path':name,'sha256':sha(ROOT/name),'bytes':(ROOT/name).stat().st_size} for name in files]
receipt={'sealedAt':datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds'),
   'status':'research-delivered','officialSourcesBound':len(sources['sources']),'publicLocalInputsUnchanged':len(local['checks']),
   'costCasesChecked':len(cost['scenarios']),'reportLocalLinksChecked':True,'artifacts':artifacts,
   'productionIntegrated':False,'updaterImplemented':False,'remoteResourcesCreated':False,
   'uploadExecuted':False,'deviceOperationsExecuted':False,'unitTestsRun':False,
   'limits':'Research and implementation proposal only. Existing screenshots/music evidence in sibling files are excluded from this research delivery.'}
(ROOT/'RESEARCH-DELIVERY.json').write_bytes((json.dumps(receipt,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
print(json.dumps({k:v for k,v in receipt.items() if k!='artifacts'},ensure_ascii=False))
