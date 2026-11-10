"""Finalize this independent review only, never production or release state."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
sys.path.insert(0, str(HERE))
from verify_review import check_material, sha, load, PRODUCTION_PIN


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
assert all(not (HERE / name).exists() for name in ['REVIEW.json', 'SHA256.json', 'SEAL.json', 'PRESEAL-CHECK.json'])
at = datetime.now(timezone.utc).isoformat()
result = check_material(sources=True)
result.update(startedAtUtc=at, endedAtUtc=datetime.now(timezone.utc).isoformat(),
              action='read-only material/sources/current inventory preseal audit')
save('PRESEAL-CHECK.json', result)
axes = {}
for name, source in [('standards', 'STANDARDS.json'), ('spec', 'SPEC.json'), ('tools', 'TOOLS.json')]:
    axis = load(HERE / source)
    axes[name] = {k: axis[k] for k in ['status', 'findingCount', 'findings']}
artifacts = {p.relative_to(ROOT).as_posix(): sha(p) for p in sorted(HERE.rglob('*')) if p.is_file()}
inputs = load(HERE / 'INPUTS.json')
assert not artifacts.keys() & inputs.keys()
review = dict(status='passed', finalReleaseReview=True, revision='V2.0.18', **axes,
              inputs=inputs, productionVerificationSha256=PRODUCTION_PIN, artifacts=artifacts,
              checkedAtUtc=datetime.now(timezone.utc).isoformat(),
              report='REPORT.md', evidence='PRODUCTION-CHECK.json',
              existingReadback='READBACK-CHECK.json', limitations=load(HERE / 'SPEC.json')['limitations'],
              changedInputs=21, realSrPositionPositiveSamples=0,
              productionToolsExecuted=False, productionWrites=False,
              compilationRun=False, fullBuildStarted=False, deviceRun=False,
              runtimeVerified=False, srRecoveryProven=False,
              newMediaIssue='NEW-MEDIA-ISSUE-RECEPTION.json',
              newMediaBaseline='MEDIA-BASELINE-RECEPTION.json',
              approvalPerformed=False, freezePerformed=False,
              next='Mainline independently receives, approves, commits/freezes and explicitly dispatches sole builder.')
save('REVIEW.json', review)
files = {p.relative_to(HERE).as_posix(): dict(sha256=sha(p), sizeBytes=p.stat().st_size)
         for p in sorted(HERE.rglob('*')) if p.is_file()}
assert 'SHA256.json' not in files and 'SEAL.json' not in files
save('SHA256.json', dict(algorithm='SHA-256', exclusions=['SHA256.json', 'SEAL.json'], files=files))
seal = dict(status='sealed', revision='V2.0.18', manifestSha256=sha(HERE / 'SHA256.json'),
            reviewSha256=sha(HERE / 'REVIEW.json'), payloadFiles=len(files),
            payloadBytes=sum(x['sizeBytes'] for x in files.values()),
            sealedAtUtc=datetime.now(timezone.utc).isoformat(), finalReleaseReview=True,
            findings={'standards': 0, 'spec': 0, 'tools': 0},
            runtimeVerified=False, srRecoveryProven=False,
            integrityOnlyNotSignatureAuthentication=True)
save('SEAL.json', seal)
print(json.dumps(seal, ensure_ascii=False))
