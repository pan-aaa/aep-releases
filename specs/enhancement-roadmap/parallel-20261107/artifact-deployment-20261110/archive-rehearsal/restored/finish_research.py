"""Finish the read-only storage study from retrieved official documentation and public local receipts."""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
import json,hashlib,ast,re
from decimal import Decimal,ROUND_HALF_UP
from datetime import datetime,timezone,timedelta

ROOT=Path(__file__).resolve().parent
PROJECT=Path('E:/muwindown/HozonMultiWindow-app-enhance')
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
write=lambda path,obj:path.write_bytes((json.dumps(obj,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
now=lambda:datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds')
if (ROOT/'SOURCES.json').exists():raise ValueError('Keep earlier research output')
all_records=[]
for path in sorted(ROOT.glob('OFFICIAL-SOURCE-RECEIPTS*.json')):
    for record in json.loads(path.read_bytes()):all_records.append((path.name,record))
selected=['github-releases','github-assets','gitee-release-create','oss-pricing-details',
          'oss-get-request-price','oss-traffic','oss-requests','oss-getobject','oss-conditional-write',
          'cos-pricing-decoded','cos-traffic','cos-requests','cos-getobject-decoded','cos-presign-validity',
          'oss-presign-validity-verified']
sources=[]
for key in selected:
    filename,item=next(x for x in all_records if x[1]['id']==key)
    if item.get('httpStatus')!=200 or not item.get('excerpts') or '404' in str(item.get('title','')):
        raise ValueError('Source did not contain intended evidence: '+key)
    sources.append({'id':key,'url':item['finalUrl'],'retrievedAt':item['checkedAt'],
         'receipt':filename,'responseBodySha256':item['bodySha256'],'title':item.get('title')})
write(ROOT/'SOURCES.json',{'checkedAt':now(),'scope':'official public documentation, unauthenticated',
     'sources':sources,'excluded':[
         {'id':'gitee-limits','reason':'HTTP404; not evidence'},
         {'id':'cos-overview','reason':'redirect rejected; not evidence'},
         {'id':'cos-overview-decoded','reason':'redirect rejected; not evidence'},
         {'id':'oss-presign','reason':'soft404 page; HTTP200 alone is insufficient'},
         {'id':'oss-presign-validity','reason':'soft404 page; HTTP200 alone is insufficient'},
         {'id':'cos-pricing','reason':'initial parser did not decode gzip; use cos-pricing-decoded'},
         {'id':'cos-getobject','reason':'initial parser did not decode gzip; use cos-getobject-decoded'}],
     'notes':['Web search/open returned no usable source handles in this thread. Facts are bound to direct official HTTP response receipts; earlier opaque chat citation handles are not evidence.',
              'oss-presign-validity-verified is an iOS SDK authorization page; only its general credential-expiry/URL authorization facts are used, not a Python/Android implementation contract.',
              'Cloud prices vary by region, storage redundancy/type, account, time and discounts. Public table/example is not an account quote.']})
local=json.loads((ROOT/'LOCAL-INPUTS.json').read_bytes())
inputs=[]
for item in local['readOnlySources']:
    path=Path(item['path']);inputs.append({'path':str(path),'expected':item['sha256'],'current':sha(path)})
artifact=Path(local['currentAep']['path'])
inputs.append({'path':str(artifact),'expected':local['currentAep']['sha256'],'current':sha(artifact)})
if any(x['expected']!=x['current'] for x in inputs):raise ValueError('Public release input drift')
size=Decimal(local['currentAep']['bytes'])
money=lambda n:str(n.quantize(Decimal('0.01'),rounding=ROUND_HALF_UP))
scenarios=[]
for unit in [1024**3,10**9]:
    package=size/unit
    for downloads in [100,1000,10000]:
        stored=package*20;traffic=package*downloads;requests=120000+downloads
        storage=stored*Decimal('0.12');egress=traffic*Decimal('0.50');request=Decimal(requests)/10000*Decimal('0.01')
        scenarios.append({'billedUnitBytes':unit,'downloads':downloads,'storedUnits':str(stored),
          'outboundUnits':str(traffic),'requestsIncluding120000Polls':requests,
          'storageCny':money(storage),'egressCny':money(egress),'requestCnyNoFreeQuota':money(request),
          'totalCnyNoFreeQuota':money(storage+egress+request),
          'totalCnyIfRequestsFitApplicableFreeQuota':money(storage+egress)})
write(ROOT/'COST-MODEL-VERIFIED.json',{'checkedAt':now(),'status':'parameter-model-not-account-quote',
  'supersedes':'COST-MODEL.json for interpretation; original illustrative model retained',
  'aepBytes':int(size),'retainedVersions':20,'pollingAssumption':{'devices':1000,'pollsPerDay':4,'days':30},
  'rateParametersCny':{'storagePerGBMonth':'0.12','egressPerGB':'0.50','getPer10000WithoutQuota':'0.01'},
  'officialContext':{'ossStandardStorage':'public mainland LRS table 0.12/GB/month',
   'ossEgress':'public mainland table shows 00:00-08:00 0.25 and 08:00-24:00 0.50 per GB; example uses busy rate for all bytes',
   'ossRequests':'public table standard GET row shows 0-20 million/month/region free then 0.01 per 10000; account eligibility/other usage not queried',
   'cosStandardStorage':'official Guangzhou example uses 0.118/GB/month and 0.01/10000 requests; example context, not a current quote',
   'cosEgress':'official calculation example uses 0.5/GB; region/account quote remains unqueried',
   'unit':'COS traffic doc explicitly uses 1024 conversion. Two unit sensitivities are shown; do not conflate GB label and GiB.'},
  'omitted':['index and manifest response bytes','retry and interrupted transfers','upload and HEAD requests',
             'noncurrent version storage','signed-URL issuer service','CDN/EdgeOne and origin traffic',
             'domain/certificate and account tax/discount differences'],
  'scenarios':scenarios})
write(ROOT/'LOCAL-INPUTS-RECHECK.json',{'checkedAt':now(),'status':'passed','checks':inputs,
  'candidateSourceChangesExpectedElsewhere':True,'productionWrittenByThisStudy':False})
print(json.dumps({'sourcesVerified':len(sources),'publicInputsRechecked':len(inputs),
  'costCases':len(scenarios),'scenarios':[(x['billedUnitBytes'],x['downloads'],x['totalCnyNoFreeQuota']) for x in scenarios]},ensure_ascii=False))
