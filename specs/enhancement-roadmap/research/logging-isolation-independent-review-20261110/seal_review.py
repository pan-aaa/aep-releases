"""Seal or audit the formal failed B review without mutating any source."""
from pathlib import Path
import argparse
import hashlib
import json
import sys
sys.dont_write_bytecode=True
R=Path(__file__).resolve().parent
EXCLUDED={'SHA256.json','SEAL-RECEIPT.json'}
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text(encoding='utf-8-sig'))
def payload():
    result={}
    for p in sorted(R.rglob('*')):
        assert not p.is_symlink() and p.resolve().is_relative_to(R.resolve())
        rel=p.relative_to(R).as_posix()
        if p.is_file() and rel not in EXCLUDED: result[rel]={'size_bytes':p.stat().st_size,'sha256':sha(p)}
    return result
parser=argparse.ArgumentParser()
parser.add_argument('mode',choices=['seal','audit'])
parser.add_argument('--sources',action='store_true')
args=parser.parse_args()
assert not sys.flags.optimize
review=read(R/'REVIEW.json')
assert review['status']=='failed' and review['standards']['findingCount']==0 and review['spec']['findingCount']==1
for rel,digest in review['evidence'].items(): assert sha(R/rel)==digest
count=0
if args.sources or args.mode=='seal':
    bindings=read(R/'SOURCE-BINDINGS.json'); C=Path(bindings['candidate'])
    assert sha(C/'SHA256.json')==bindings['candidateSealSha256'] and sha(C/'RECEIPT.json')==bindings['candidateReceiptSha256']
    for item in bindings['copies']:
        assert sha(C/item['candidateRelative'])==item['sha256']==sha(R/item['copy'])
        count+=1
rows=payload()
if args.mode=='seal':
    assert not (R/'SHA256.json').exists() and not (R/'SEAL-RECEIPT.json').exists()
    seal={'schema':1,'scope':'formal failed independent B tool review','files':rows,'reviewSha256':sha(R/'REVIEW.json'),'candidateOriginalsIntegrity':'six originals/full candidate set accepted independently by mainline; source audit below binds consumed candidate bytes only'}
    with (R/'SHA256.json').open('x',encoding='utf-8') as stream: json.dump(seal,stream,ensure_ascii=False,indent=2); stream.write('\n')
else:
    seal=read(R/'SHA256.json'); assert seal['files']==rows and seal['reviewSha256']==sha(R/'REVIEW.json')
    assert read(R/'SEAL-RECEIPT.json')['sealSha256']==sha(R/'SHA256.json')
result={'status':'passed-review-integrity','independentReview':'failed','standardsFindings':0,'specFindings':1,'payloadFiles':len(rows),'payloadBytes':sum(x['size_bytes'] for x in rows.values()),'consumedSourceCopiesChecked':count,'reviewSha256':sha(R/'REVIEW.json'),'sealSha256':sha(R/'SHA256.json'),'actualCliCalls':10,'runtimeRuns':0,'timingSamples':0,'productionWrites':False,'readOnly':args.mode=='audit'}
if args.mode=='seal':
    with (R/'SEAL-RECEIPT.json').open('x',encoding='utf-8') as stream: json.dump(result,stream,ensure_ascii=False,indent=2); stream.write('\n')
print(json.dumps(result))
