"""Seal this Spec review only; never execute integration tools or application code."""
from pathlib import Path
import hashlib
import json
import re

O=Path(__file__).resolve().parent
R=O.parent.parent
A=R/'patches/v225-pause-closure-chat-20261115'
T=R/'patches/pause-boundary-mainline-20261115'

def pin(path):
    data=path.read_bytes()
    return dict(path=path.relative_to(R).as_posix(),bytes=len(data),sha256=hashlib.sha256(data).hexdigest())

def read(path):
    return json.loads(path.read_bytes())

def save(path,value):
    path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

e=read(O/'STATIC-EVIDENCE.json'); t=read(O/'TOOLING-EVIDENCE.json'); inputs=read(O/'REVIEW-INPUTS.json')
assert e['status']=='passed' and t['status']=='passed_static_review_not_executed'
assert pin(A/'FROZEN-SEAL.json')['sha256']==e['frozenSealSha256']=='91d91de35bf62dba0946b3ae8e31410744d0e3e661c8674159952a9dd0f557c7'
assert pin(A/'FROZEN-MANIFEST.json')['sha256']==e['frozenManifestSha256']=='1c3a2ee448c3743b22a40bb32e24295f9673476463d80c8db6917f356d782336'
for name,expected in t['fourTools'].items():
    actual=pin(T/name)
    assert actual['sha256']==expected['sha256'] and actual['bytes']==expected['bytes']
for change in e['productionDeltas']:
    assert pin(A/'candidate/project'/change['path'])['sha256']==change['after']
    path=R/change['path']
    assert (pin(path)['sha256'] if path.exists() else None)==change['before']
assert pin(T/'APPLICATION-CONTRACT.json')['sha256']==t['preparedContract']['sha256']
assert not (T/'APPLICATION.json').exists()
report=(O/'REPORT.md').read_text('utf-8')
chinese=len(re.findall(r'[\u3400-\u9fff]',report))
assert chinese<=400, chinese
assert inputs['fileCount']==len(inputs['files'])
changed_argv=sum(len(c['changedArgumentIndexes']) for c in e['generationCommands'])
assert changed_argv==420,changed_argv
result=dict(schema='pause-boundary-spec-review-result-v1',date='2026-11-15',axis='Spec',
    status='approved_for_static_integration',fixedHead='bd8b81a8cb022682099614eaf35b9a4fbb418585',
    candidateRoot=A.relative_to(R).as_posix(),candidateSealSha256=e['frozenSealSha256'],candidateManifestSha256=e['frozenManifestSha256'],
    frozenFiles=1918,frozenBytes=54178638,
    P1=[],P2=[],P3=[],counts=dict(P1=0,P2=0,P3=0),openP1P2=0,
    missingRequirements=[],unrequestedBehavior=[],incorrectImplementation=[],
    approvedForStaticIntegration=True,
    tooling=dict(status=t['status'],P1=[],P2=[],P3=[],approvedForStaticIntegration=True,executed=False,pins=t['fourTools']),
    facts=dict(orderedObserveLeaves=13,orderedRetirementLeaves=31,phase2Prerequisites=3,
        sourceFiles=48,generatedClasses=209,rawGeneratedDeltas=19,canonicalGeneratedDeltas=6,
        equivalentShortenedArguments=420,strictReadbackClassesIndependentlyCompared=209,
        actualHostInputPinsRechecked=11312,sdkDefinitionsFromPinnedReceipt=6270,
        oldRealOutputPairsByteEqual=38,realV10Rows=0),
    verification=dict(originalVerifyFrozenProductionExitCode=0,independentStaticAuditExitCode=0,toolingReadOnlyAuditExitCode=0,
        reviewerCompiled=False,reviewerBuiltFullPackage=False,unitTestsRun=False,syntheticSamples=False,networkCalls=False,
        deviceOperations=0,productionWrites=False,gitWrites=False),
    productionAppliedAtReview=False,releaseApproved=False,runtimeVerified=False,businessRootCauseConfirmed=False,
    openItems=['User incident root cause','Visible pixels and continuous pause behavior','Real-car acceptance','Actual v10 runtime rows'],
    evidenceBoundary='Frozen candidate static Spec review and read-only mainline tool review only. Integrity-only host hashes do not imply full repository semantic review. No replayed compile, application, unit tests, synthetic rows or device actions.',
    reportChineseCharacters=chinese,reviewInputFiles=inputs['fileCount'],reviewInputBytes=inputs['totalBytes'],
    artifacts={name:pin(O/name) for name in ['REPORT.md','EVIDENCE.md','REVIEW-INPUTS.json','STATIC-EVIDENCE.json','TOOLING-EVIDENCE.json','CANONICAL-DELTAS.json','SOURCE-DIFFS.txt','CANONICAL-DIFFS.txt','ATTEMPTS.md']})
save(O/'RESULT.json',result)
outputs={path.name:pin(path) for path in sorted(O.iterdir()) if path.is_file() and path.name not in ['REVIEW-MANIFEST.json','REVIEW-SEAL.json']}
save(O/'REVIEW-MANIFEST.json',dict(schema='pause-boundary-spec-review-artifacts-v1',files=outputs))
save(O/'REVIEW-SEAL.json',dict(schema='pause-boundary-spec-review-seal-v1',frozen=True,
    candidateSealSha256=e['frozenSealSha256'],candidateManifestSha256=e['frozenManifestSha256'],
    manifest=pin(O/'REVIEW-MANIFEST.json'),result=pin(O/'RESULT.json'),inputs=pin(O/'REVIEW-INPUTS.json'),
    approvedForStaticIntegration=True,releaseApproved=False,runtimeVerified=False))
print(json.dumps(dict(status=result['status'],reportChineseCharacters=chinese,reviewInputFiles=inputs['fileCount'],
    result=pin(O/'RESULT.json'),inputs=pin(O/'REVIEW-INPUTS.json'),seal=pin(O/'REVIEW-SEAL.json')),ensure_ascii=False))
