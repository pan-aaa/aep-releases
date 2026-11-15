"""Bind this read-only evidence review and freshly verify its fixed local inputs."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib, json

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
def read(name):return json.loads((OUT/name).read_text(encoding='utf-8'))
def record(path):
    p=Path(path)
    b=p.read_bytes()
    try:name=p.relative_to(ROOT).as_posix()
    except ValueError:name=p.as_posix()
    return dict(path=name,bytes=len(b),sha256=hashlib.sha256(b).hexdigest())
def write(name,value):(OUT/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

inputs=read('INPUTS.json')
drift=[]
for row in inputs:
    p=Path(row['path'])
    actual=record(p if p.is_absolute() else ROOT/p)
    if actual!=row:drift.append(dict(expected=row,actual=actual))
sources=read('SOURCE-COMPARISON.json')
logs=read('LOCAL-LOG-SUMMARY.json')
paths={r['path'] for d in logs['datasets'] for r in d['files']}
checks=dict(inputHashDrift=drift,inputFiles=len(inputs),
    actualV223ApkHashMatches=sources['v223']['acceptedHashMatches'],
    recordedFinalVerificationExitCode=sources['v223']['recordedFinalVerificationExitCode'],
    recordedFinalVerificationApkHashMatches=sources['v223']['recordedFinalVerificationApkHashMatches'],
    retainedFinalClassComparisons=len(sources['v223']['selectedFinalClassComparisons']),
    retainedFinalClassComparisonsAllMatch=all(r['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for r in sources['v223']['selectedFinalClassComparisons']),
    car2CandidateFiles=len(sources['car2Candidate']),
    car2CandidateFilesAllEqualCurrentAndV223=all(r['equalCandidate'] and r['equalV223Frozen'] for r in sources['car2Candidate']),
    preservedMethodComparisons=len(sources['methodComparisons']),
    preservedMethodsAllEqualCombinedAndCrossApp=all(r['combinedEqualCurrent'] and r['crossAppEqualCurrent'] for r in sources['methodComparisons']),
    localLogFiles=len(paths),localLogBytes=sum((ROOT/p).stat().st_size for p in paths),
    applicableAgentsFound=read('AGENTS-CHECK.json')['found'],
    requiredDocumentsPresent=all((OUT/p).is_file() for p in ['REPORT.md','ACCEPTANCE.md']))
ok=not drift and checks['actualV223ApkHashMatches'] and checks['recordedFinalVerificationApkHashMatches'] and checks['retainedFinalClassComparisonsAllMatch'] and checks['car2CandidateFilesAllEqualCurrentAndV223'] and checks['preservedMethodsAllEqualCombinedAndCrossApp'] and checks['requiredDocumentsPresent']
write('VERIFICATION.json',dict(status='passed-local-evidence-integrity' if ok else 'failed-local-evidence-integrity',atUtc=datetime.now(timezone.utc).isoformat(),checks=checks,
    boundary='File integrity and static comparison only. No application, ART, device, playback, installation, network, unit tests, simulated events or fresh full APK verification.'))
result=dict(schema='v225-existing-behavior-evidence-v1',date='2026-11-15',
    status='local-evidence-review-complete-runtime-acceptance-open' if ok else 'local-evidence-integrity-failed',
    exclusiveDirectory=OUT.as_posix(),
    actualInputsManifest=record(OUT/'INPUTS.json'),actualInputCount=len(inputs),
    inputHashDriftCount=len(drift),actualV223Apk=sources['v223']['apkSha256'],
    findings=dict(newPureTimeoutPauseDefectProven=False,newCodeDefects=0,
      originalFiveSecondFixInV223=True,currentPreservesFiveSecondFix=True,
      combinedAndCrossAppPreservePauseCore=True,
      car2R2All10ApplicationPathsAlreadyInV223=True,netaControlsAlreadyInV223=True,
      repeatedImplementationRequired=False,completeV223NaturalPauseWindowFound=False,
      actualRepair38Rows=0,actualRepair39Rows=0,actualRepair40Rows=0,
      crossAppV223UniqueFrameRows=187,actualNetaControlRows=0,
      runtimePauseVerified=False,runtimeCar2ScrollVerified=False,runtimeNetaControlsVerified=False,
      srUserConfirmedNormal=True,srNewPackageRegressionRequired=True),
    acceptance=dict(existingV223CanCollectNaturalAcceptanceWithoutNewBusinessChange=True,
      car2CurrentInstalledVersionKnown=False,car2HistoricalVideoVersion='V2.0.20',
      combinedAndCrossAppFinalAcceptanceRequiresNewPackageInstalled=True,
      blocker='No retained complete V223 pause/document/retirement/display/resume window; no true neta control receipt chain; old car2 video predates V223.'),
    operations=dict(productionWritten=False,gitWritten=False,sharedLogsWritten=False,
      adbConnections=0,playbackControls=0,restarts=0,installs=0,fullPackagesBuilt=0,
      unitTestsRun=False,simulatedMediaOrVehicleEvents=0,rawSensitiveLogsCopied=False,subagentsSpawned=0),
    outputs=[record(OUT/name) for name in ['REPORT.md','ACCEPTANCE.md','SOURCE-COMPARISON.json','LOCAL-LOG-SUMMARY.json','MEDIA-INPUTS.json','AGENTS-CHECK.json','VERIFICATION.json','audit_local.py','finalize_local.py']])
write('RESULT.json',result)
print(json.dumps(dict(status=result['status'],inputs=len(inputs),inputDrift=len(drift),
    car2Paths=checks['car2CandidateFiles'],finalClassComparisons=checks['retainedFinalClassComparisons'],
    preservedMethods=checks['preservedMethodComparisons'],logFiles=checks['localLogFiles'],
    logBytes=checks['localLogBytes'],result=record(OUT/'RESULT.json')),ensure_ascii=False,indent=2))
if not ok:raise SystemExit(1)
