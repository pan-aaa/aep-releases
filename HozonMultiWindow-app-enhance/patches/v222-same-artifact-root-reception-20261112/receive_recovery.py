"""Receive an actual successful recovery; preserve the interrupted original entry."""
from pathlib import Path
import hashlib,json,sys,zipfile
root=Path(__file__).resolve().parents[2]
here=Path(__file__).parent
audit=root/'.work/reverify-v222-recovery-20261112T195225251417-44604'
candidate=root/'patches/v222-same-artifact-recovery-review-20261112'
def sha(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  for b in iter(lambda:f.read(1048576),b''):h.update(b)
 return h.hexdigest()
def read(p):return json.loads(p.read_bytes())
assert len(sys.argv)==2 and len(sys.argv[1])==64
recovery=audit/'RECOVERY-RESULT.json'
assert sha(recovery)==sys.argv[1]
r=read(recovery);final=read(audit/'final-verification.json');entry=read(audit/'entry-result.json')
c=read(candidate/'RECEPTION-CONTRACT.json')
assert sha(candidate/'RECEPTION-CONTRACT.json')=='47692dc58519d454681eac83a086ab2fb04876e95d1e863969a5a028fe9763bd'
assert r['status']=='passed-same-artifact-recovery' and r['exitCode']==0 and not r['errors']
assert entry==dict(r,mode='verify-existing-artifact-recovery')
assert r['originalEntryExitCode'] is None and r['originalFinalVerificationExitCode'] is None
assert r['originalBuildExitCode']==0 and r['originalFullBuildInvocations']==1 and r['newFullBuildInvocations']==0
assert r['sameArtifactAttempts']==1 and not r['automaticRetry'] and not r['fullBuildStarted']
for k in ('freezePrecheckExitCode','finalVerificationExitCode','freezePostcheckExitCode','aepIndependentStructureExitCode'):
 assert r[k]==0,k
for k in ('originalFailurePreserved','allOutSizesMtimesUnchanged','originalFourArtifactsUnchanged','v221ZipComparisonPassed'):
 assert r[k],k
assert not r['runtimeVerified'] and not r['releaseAccepted']
assert r['artifacts']==c['artifacts'] and r['productionFreeze']==c['productionFreeze']
for relative in c['absentOriginalResults']:assert not (root/relative).exists(),relative
old=root/c['originalAudit']
assert sha(old/'invocation.json')==c['originalInvocation']['sha256']
assert sha(old/'build-result.json')==c['originalBuildResult']['sha256']
assert final['exitCode']==final['independentStructureExitCode']==0 and not final['runtimeVerified']
assert len(final['finalFeatureClasses'])==171 and len(final['exactAllowedInputChanges'])==212
assert not final['finalFeatureStaticChecks']['errors'] and len(final['allDexExtracted'])==3
assert final['historicalOutUnchanged'] and final['identityAndCompatibilityUnchanged']
assert final['historicalSixHostSnapshotsUnchanged']
structure=read(audit/'aep-structure.stdout.json')
assert structure==final['independentStructure'] and structure['headerVerified'] and structure['loaderSchemaVerified']
assert not structure['payloadVerified'] and not structure['envelopeVerified'] and not structure['apkSignatureVerified']
for artifact in c['artifacts']+c['v221Artifacts']:
 p=Path(artifact['path']);assert p.stat().st_size==artifact['size'] and sha(p)==artifact['sha256'],str(p)
def inventory(p):
 with zipfile.ZipFile(p) as z:
  assert len(z.namelist())==len(set(z.namelist()))
  return {i.filename:hashlib.sha256(z.read(i)).hexdigest() for i in z.infolist() if not i.is_dir()}
oldrecord=read(root/'out/multiwindow-05.33.33-20261112-162212652.json')
newrecord=read(root/('out/'+r['buildId']+'.json'))
a=inventory(root/'out'/oldrecord['apk']);b=inventory(root/'out'/newrecord['apk'])
changes={n:{'old':a.get(n),'new':b.get(n)} for n in sorted(a.keys()|b.keys()) if a.get(n)!=b.get(n)}
assert [n for n in changes if not n.startswith('META-INF/')]==['classes3.dex']
for field in ('enhancementId','authorKeyFingerprint','activationMode','hostMinVersionCode','authorProfileSha256','platformPublicKeySha256','platformConfigSha256'):
 assert oldrecord['aep'][field]==newrecord['aep'][field],field
comparison=read(audit/'V221-FINAL-ZIP-COMPARISON.json')
assert comparison['status']=='passed' and comparison['baselineRevision']=='V2.0.21'
assert set(comparison['delta'])==set(changes) and comparison['nonSignatureChanges']==['classes3.dex']
assert comparison['manifestResourcesAndNativeLibrariesByteEqual']
evidence_names=['RECOVERY-RESULT.json','entry-result.json','final-verification.json','V221-FINAL-ZIP-COMPARISON.json',
 'freeze-precheck.result.json','verify.result.json','freeze-postcheck.result.json','invocation.json',
 'aep-structure.stdout.json','aep-structure.stderr.txt','OUT-BEFORE.json','OUT-AFTER.json']
evidence={n:{'size':(audit/n).stat().st_size,'sha256':sha(audit/n)} for n in evidence_names}
report={'status':'accepted-local-same-artifact-recovery','buildId':r['buildId'],'audit':str(audit),
 'recoveryResultSha256':sys.argv[1],'originalEntryExitCode':None,'originalFinalVerificationExitCode':None,
 'originalFullBuildInvocations':1,'newFullBuildInvocations':0,'sameArtifactAttempts':1,
 'baselineRevision':'V2.0.21','newRevision':'V2.0.22','changedArchiveEntries':changes,
 'manifestResourcesNativeLibrariesUnchanged':True,'identityUnchanged':True,'artifacts':c['artifacts'],
 'evidence':evidence,'runtimeVerified':False,'deployed':False,'published':False,
 'boundary':'Full original verifier passed in a separate recovery audit. Original interrupted entry remains unknown; ZIP comparison is against V221, historical cumulative code gate remains 1857. No full AEP envelope decryption or vehicle validation.'}
with (here/'FINAL-RECEPTION.json').open('x',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,indent=2)
print(json.dumps({k:v for k,v in report.items() if k not in ('evidence','artifacts','changedArchiveEntries')},ensure_ascii=False))
print(json.dumps({'changedArchiveEntries':list(changes),'receiptSha256':sha(here/'FINAL-RECEPTION.json')},ensure_ascii=False))
