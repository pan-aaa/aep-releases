"""Independently receive sealed JNI evidence; no source app or native execution."""
from pathlib import Path
from datetime import datetime
import hashlib
import json

REPO=Path(__file__).resolve().parents[3]
SOURCE=REPO/'specs/enhancement-roadmap/parallel-20261107/lyrics/netease-instance-clock-20261109'
OUTPUT=Path(__file__).with_name('netease-clock-20261109-receipt.json')
def read(path):return json.loads(path.read_text('utf-8-sig'))
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def require(ok,message):
    if not ok:raise ValueError(message)

require(not OUTPUT.exists(),'Preserve prior reception')
manifest_path=SOURCE/'MANIFEST.json'
require(sha(manifest_path)=='9a52c3f7808b7e481fad47d1550b46130e4f0c986533673162eb01df7e877c7b','Unexpected delivery seal')
manifest=read(manifest_path)
require(manifest['fileCount']==len(manifest['files'])==169,'Unexpected output count')
for row in manifest['files']:
    path=(SOURCE/row['path']).resolve()
    require(path.is_relative_to(SOURCE),'Output path escapes candidate')
    require(sha(path)==row['sha256'] and path.stat().st_size==row['size'],'Sealed file changed: '+row['path'])
inputs=read(SOURCE/'INPUTS.json')
require(inputs['inputCount']==len(inputs['inputs'])==756,'Unexpected input count')
for path,expected in inputs['inputs'].items():
    require(sha(Path(path))==expected,'Bound input changed: '+path)
pointer=read(SOURCE/'verification.json')
require(sha(Path(pointer['report']))==pointer['sha256'],'Verification changed')
report=read(Path(pointer['report']))
require(report['status']=='passed' and report['inputsUnchanged'] and report['productionInputsUnchanged'],'Candidate verification failed')
require(len(report['commands'])==9 and all(c['exitCode']==0 for c in report['commands']),'Verification commands failed')
require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'],'SDK/OEM ABI errors')
for flag in ['unitTestsRun','applicationExecuted','deviceAccess','sourceCaptureImplemented','strictPlaybackSnapshotImplemented','productionIntegrated','playerApkBuilt','runtimeVerified']:
    require(report[flag] is False,'Unsupported claim: '+flag)
jni=read(SOURCE/'native-evidence/JNI-CONTRACT-CHECK.json')
require(jni['javaNativeDeclarationCount']==jni['registeredJniMethodCount']==61,'JNI count differs')
require(not jni['unregisteredJavaDeclarations'] and not jni['undeclaredJniRegistrations'],'JNI mismatch')
require([r['status'] for r in inputs['attempts']]==['failed']*4+['passed'],'Failed attempts were altered')
receipt={'status':'passed','at':datetime.now().astimezone().isoformat(),'manifestSha256':sha(manifest_path),
    'sealedFilesRehashed':169,'boundInputsRehashed':756,'jniJavaMethodsMatched':61,'passedCommands':9,'preservedFailedAttempts':4,
    'finalVerificationSha256':pointer['sha256'],'strictPlaybackSnapshotImplemented':False,'diagnosticCandidateOnly':True,
    'runtimeVerified':False,'productionIntegrated':False,'deviceOperatedByReception':False,'unitTestsRun':False,
    'nextBoundary':'A source-owned immutable playback/seek snapshot remains missing; do not treat songId or successive state/position getters as playback identity. Existing V212 deployed diagnostics remain the priority for external-source failures.'}
OUTPUT.write_bytes((json.dumps(receipt,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
print(json.dumps(receipt,ensure_ascii=False))
