from pathlib import Path
import hashlib,json,ast,shutil
root=Path(__file__).resolve().parents[2]
here=Path(__file__).parent
candidate=root/'patches/v222-same-artifact-recovery-review-20261112'
pins={'PREPARATION-MANIFEST.json':'9ecfc67fd8c34b75f16567bd4f55458bbcb8bdd9e53ddc13ed7c9da8b2867ea1',
 'SEAL.json':'41ade564fe6f05624181dcb9c41c9f927a1b63128a33e80ca9dbf2974d9a7e7c',
 'RECEPTION-CONTRACT.json':'47692dc58519d454681eac83a086ab2fb04876e95d1e863969a5a028fe9763bd',
 'recovery_driver.py':'598b6912348166b4000b0bfad4a3d67df7878118e780611f7ed0c6b9f55891ca'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_bytes())
for name,expected in pins.items():assert sha(candidate/name)==expected,name
m=read(candidate/'PREPARATION-MANIFEST.json');s=read(candidate/'SEAL.json')
assert not m['continuationExecuted'] and not m['fullBuildExecuted']
assert s['manifestSha256']==pins['PREPARATION-MANIFEST.json'] and s['files']==11 and s['bytes']==9839149
assert {p.relative_to(candidate).as_posix() for p in candidate.rglob('*') if p.is_file()}==set(m['files'])|{'SEAL.json','PREPARATION-MANIFEST.json'}
for name,row in m['files'].items():
 p=(candidate/name).resolve();assert candidate.resolve() in p.parents
 assert p.stat().st_size==row['size'] and sha(p)==row['sha256'],name
c=read(candidate/'RECEPTION-CONTRACT.json')
assert c['scope']=='v222-only-same-artifact-recovery' and c['allowedProductionDelta']==[]
assert c['originalEntryExitCode'] is None and c['originalFinalVerificationExitCode'] is None
assert c['productionFreeze']['sha256']=='b7809ef7a9bfe4662951b8b9613969213cf5c8e194d6d8b74136f08efe8619d6'
assert len(c['artifacts'])==len(c['v221Artifacts'])==4
assert c['originalProtectedCount']==14682 and c['originalAuditFileCount']==31372
assert c['v221Comparison']['allowedNonSignatureChanges']==['classes3.dex']
for name in ('scripts/build_release.py','scripts/verify_release.py','scripts/reverify_release.py'):
 assert sha(root/name)==c['sourcePins'][name]['sha256'],name
tree=ast.parse((candidate/'recovery_driver.py').read_text(encoding='utf-8'))
compile(tree,str(candidate/'recovery_driver.py'),'exec')
calls=[n for n in ast.walk(tree) if isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=='capture']
assert [n.args[1].value for n in calls]==['freeze-precheck','verify','freeze-postcheck']
assert not any(isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id in ('eval','exec') for n in ast.walk(tree))
assert shutil.disk_usage(root).free>=c['minimumFreeBytes']
report={'status':'passed-root-preparation-reception','pins':pins,'files':11,'bytes':9839149,
 'driverReadAndReviewed':True,'unchangedOriginalVerifier':True,'originalUnknownExitCodesPreserved':True,
 'baseline':'V2.0.21','recoveryExecuted':False,'fullBuildAuthorized':False,'releaseAccepted':False}
with (here/'PREPARATION-RECEPTION.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
auth={'scope':'authorized-v222-same-artifact-recovery','sourceThreadId':'01a1b16b-8c6a-7ee3-92f2-d395f939e163',
 'builderThreadId':'01a1b52c-b023-7ea1-a393-445e36c96569','explicitStartAuthorized':True,'spaceRecovered':True,
 'originalBuildTerminal':True,'buildId':c['buildId'],'productionFreeze':c['productionFreeze'],
 'preparationManifestSha256':pins['PREPARATION-MANIFEST.json'],'contractSha256':pins['RECEPTION-CONTRACT.json'],
 'fullBuildAuthorized':False,'deviceOperationAuthorized':False,'gitOperationAuthorized':False,'remoteOperationAuthorized':False,
 'executionLimit':'One same-artifact recovery; no automatic retry; preserve original missing result files and unknown exit codes.'}
authpath=here/'START-AUTHORIZATION.json'
with authpath.open('x',encoding='utf-8') as f:json.dump(auth,f,ensure_ascii=False,indent=2)
print(json.dumps({'status':report['status'],'authorization':authpath.relative_to(root).as_posix(),
 'authorizationSha256':sha(authpath),'preparationSha256':pins['PREPARATION-MANIFEST.json'],
 'contractSha256':pins['RECEPTION-CONTRACT.json'],'freeBytesE':shutil.disk_usage(root).free},ensure_ascii=False))
