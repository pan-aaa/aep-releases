"""Publish the actual consecutive-version comparison after same-artifact recovery."""
from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[2]
here=Path(__file__).parent
receipt=root/'patches/v222-same-artifact-root-reception-20261112/FINAL-RECEPTION.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(receipt)=='f8526078e5e588472408d1073a0f313d46f5e963586b474e5e3aa3cee35729d4'
r=json.loads(receipt.read_bytes())
assert r['status']=='accepted-local-same-artifact-recovery' and r['baselineRevision']=='V2.0.21'
audit=Path(r['audit'])
e=r['evidence']['V221-FINAL-ZIP-COMPARISON.json']
p=audit/'V221-FINAL-ZIP-COMPARISON.json'
assert p.stat().st_size==e['size'] and sha(p)==e['sha256']
c=json.loads(p.read_bytes())
assert c['status']=='passed' and c['baselineBuildId']=='multiwindow-05.33.33-20261112-162212652'
assert c['newBuildId']==r['buildId'] and set(c['delta'])==set(r['changedArchiveEntries'])
assert c['nonSignatureChanges']==['classes3.dex'] and c['manifestResourcesAndNativeLibrariesByteEqual']
c['rootReceipt']={'path':receipt.relative_to(root).as_posix(),'sha256':sha(receipt)}
c['recoveryResultSha256']=r['recoveryResultSha256']
c['originalEntryExitCode']=None
c['originalFinalVerificationExitCode']=None
c['originalFullBuildInvocations']=1
c['newFullBuildInvocations']=0
c['sameArtifactAttempts']=1
c['runtimeVerified']=False
c['legacyComparatorExecuted']=False
c['comparisonPreparationNote']='Initial comparator required the uninterrupted-entry receipt; preserved unused. This receipt accepts only the separately verified same-artifact recovery.'
with (here/'FINAL-ARTIFACT-COMPARISON.json').open('x',encoding='utf-8') as f:json.dump(c,f,ensure_ascii=False,indent=2)
print(json.dumps({'status':c['status'],'baseline':c['baselineBuildId'],'new':c['newBuildId'],'changed':list(c['delta']),
 'sha256':sha(here/'FINAL-ARTIFACT-COMPARISON.json')},ensure_ascii=False))
