"""Approve one reviewed V220 input set, then freeze or check it."""
from pathlib import Path
import argparse,hashlib,json,subprocess,sys
P=Path(__file__).resolve().parent;R=P.parent.parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(R/'scripts'))
from reverify_release import inventory
from release_contract import load_plan,check_changes,check_feature_generation,check_historical_hosts,verify_versions
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
def verify_production_evidence(receipt):
 combined=receipt['combinedVerification'];report_path=R/combined['path']
 assert report_path.resolve().is_relative_to(R) and sha(report_path)==combined['sha256']
 report=read(report_path);generation=receipt['featureGeneration'];generation_path=R/generation['report']
 assert generation_path.resolve().is_relative_to(R) and sha(generation_path)==generation['sha256']
 assert report['status']=='passed' and report['sourceGenerationSha256']==generation['sha256']
 assert report['selectedClasses']==147 and report['generatedClasses']==146
def save(p,d):
 with p.open('x',encoding='utf-8',newline='\n') as stream:json.dump(d,stream,ensure_ascii=False,indent=2);stream.write('\n')
parser=argparse.ArgumentParser();mode=parser.add_mutually_exclusive_group(required=True)
for flag in ['approve','freeze','check']:mode.add_argument('--'+flag,action='store_true')
parser.add_argument('--review');parser.add_argument('--expected-review-sha256');args=parser.parse_args()
assert Path.cwd().resolve()==R and not sys.flags.optimize
if args.check:
 frozen=read(P/'FREEZE.json');assert frozen['frozen'] and frozen['revision']=='V2.0.20'
 assert inventory()==frozen['inputs']
 assert all(sha(R/path)==digest for path,digest in frozen['evidence'].items())
else:
 assert not (P/'FREEZE.json').exists()
 receipt=read(P/'production-verification.json');assert receipt['status']=='passed' and receipt['revision']=='V2.0.20'
 verify_production_evidence(receipt)
 assert sha(P/'RECEPTION.json')==receipt['receptionSha256'] and not receipt['runtimeVerified']
 _,plan,history=load_plan(ready=False);assert plan['enhancementRevision']=='V2.0.20'
 check_changes(plan,history);check_feature_generation(plan);check_historical_hosts(plan)
 verify_versions(plan,read(R/'metadata/aep.json'))
 if args.approve:
  assert args.review and args.expected_review_sha256 and not (P/'REVIEW-RECEIPT.json').exists() and not plan['reviewed']
  path=R/args.review;assert path.resolve().is_relative_to(R) and sha(path)==args.expected_review_sha256
  review=read(path);assert review['status']=='passed' and review['finalReleaseReview'] and review['revision']=='V2.0.20'
  assert inventory()==receipt['inputs']==review['inputs']
  assert review['productionVerificationSha256']==sha(P/'production-verification.json')
  for axis in ['standards','spec','tools']:
   assert review[axis]['status']=='passed' and review[axis]['findingCount']==0 and not review[axis]['findings']
  assert not set(review['artifacts'])&set(receipt['inputs'])
  assert all(sha(R/path)==digest for path,digest in review['artifacts'].items())
  plan['reviewed']=True
  (R/'metadata/release-plan.json').write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
  current=inventory();assert {p for p in current.keys()|receipt['inputs'].keys() if current.get(p)!=receipt['inputs'].get(p)}=={'metadata/release-plan.json'}
  save(P/'REVIEW-RECEIPT.json',dict(status='approved',inputs=current,review=dict(path=args.review,sha256=args.expected_review_sha256),
       productionVerificationSha256=sha(P/'production-verification.json'),artifacts=review['artifacts'],runtimeVerified=False))
  print(json.dumps(dict(status='approved',receiptSha256=sha(P/'REVIEW-RECEIPT.json'))));sys.exit(0)
 approval=read(P/'REVIEW-RECEIPT.json');assert approval['status']=='approved' and plan['reviewed'] and inventory()==approval['inputs']
 assert sha(P/'production-verification.json')==approval['productionVerificationSha256']
 assert sha(R/approval['review']['path'])==approval['review']['sha256']
 reviewed=read(R/approval['review']['path'])
 assert reviewed['productionVerificationSha256']==approval['productionVerificationSha256']
 assert all(sha(R/path)==digest for path,digest in approval['artifacts'].items())
 evidence={p.relative_to(R).as_posix():sha(p) for p in P.rglob('*') if p.is_file()}
 evidence.update(approval['artifacts']);evidence[approval['review']['path']]=approval['review']['sha256']
 values=inventory()
 frozen=dict(frozen=True,revision='V2.0.20',inputs=values,
   inputSetSha256=hashlib.sha256(json.dumps(values,sort_keys=True,separators=(',',':')).encode()).hexdigest(),
   sourceCommit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=R,text=True).strip(),evidence=evidence,
   rootOnlyWriter=True,sourceSwitchRepairIncluded=True,selectedRecoveryIncluded=True,pauseRepairIncluded=True,
   minimalNullDiagnosticsIncluded=True,runtimeVerified=False,fullBuildStarted=False,deviceDeploymentApproved=False)
 save(P/'FREEZE.json',frozen)
print(json.dumps(dict(status='passed' if args.check else 'frozen',freezeSha256=sha(P/'FREEZE.json'),inputs=len(frozen['inputs']))))
