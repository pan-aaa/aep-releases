"""Prepare an exact text-only commit manifest after completed static integration."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
G = R.parent


def read(path):
    return json.loads(path.read_bytes())


def git(*args):
    return subprocess.check_output(['git', '-c', 'core.longpaths=true', *args], cwd=G)


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert git('symbolic-ref', '--short', 'HEAD').strip() == b'main'
assert git('rev-parse', 'HEAD').strip() == b'df3d80e6ec317ab7bb4b5dff181265e61124fd05'
assert not git('diff', '--cached', '--name-only', '-z')
integration = read(P / 'INTEGRATION.json')
assert integration['status'] == 'closed_binding_recovery_static_integration_verified'
assert not integration['reviewed'] and not integration['runtimeVerified'] and not integration['fullApkBuilt']
production = set(integration['changedProductionInputs'])
assert len(production) == 3
prefix = R.name + '/'
actual = {p.decode('utf-8').removeprefix(prefix) for p in git('diff', '--name-only', '-z', '--',
    prefix + 'target', prefix + 'scripts', prefix + 'metadata').split(b'\0') if p}
assert actual == production, (actual, production)
plan = read(R / 'metadata/release-plan.json')
assert plan['reviewed'] is False and plan['featureGeneration']['sha256'] == integration['generation']['sha256']
names = set(production)
names.update([integration['generation']['path'], 'docs/app-enhance-work-log.md',
    'docs/media-static-recovery-20261118.md',
    'patches/pause-boundary-mainline-20261115/STATIC-CHECKPOINT.json',
    'patches/pause-boundary-mainline-20261115/COMMIT-PATHS.json'])
for name in ['PLAN.md', 'STATUS.md', 'verify_checkpoint.py', 'CHECKPOINT-RECEPTION.json',
             'receive_source_reviews.py', 'SOURCE-REVIEW-RECEPTION.json', 'apply_candidate.py',
             'APPLICATION.json', 'generate.py', 'PRODUCTION-GENERATION-EXECUTION.json',
             'production-generation.stdout.txt', 'production-generation.stderr.txt',
             'inspect_generated.py', 'GENERATED-DELTAS.json', 'validate_production.py',
             'PRODUCTION-VALIDATION-DRIVER.json', 'finalize_production.py',
             'receive_generated_reviews.py', 'GENERATED-REVIEW-RECEPTION.json', 'PRODUCTION-INPUTS-FINAL.json',
             'INTEGRATION.json', 'prepare_commit.py', 'COMMIT-PATHS.json',
             'before/ExternalLyrics.java', 'before/release-plan.json',
             'before/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/ExternalLyrics.smali',
             'validation-candidate/REPORT.json', 'validation-candidate/SDK-ACTUAL-HOST-ABI.json',
             'validation-candidate/ACTUAL-HOST-INPUTS.json', 'validation-candidate/READBACK-MISMATCHES.json']:
    names.add(P.relative_to(R).as_posix() + '/' + name)
author = 'patches/retry-lifecycle-static-20261118/'
for name in ['RESULT.json', 'REPORT.md', 'INPUTS.json', 'CANDIDATE.json', 'DELIVERY.json',
             'ExternalLyrics.closed-binding.diff', 'candidate/ExternalLyrics.java', 'freeze_evidence.py']:
    names.add(author + name)
for axis in ['standards', 'spec']:
    base = 'patches/closed-binding-' + axis + '-review-20261118/'
    for name in ['RESULT.json', 'REPORT.md', 'TOOLS-FINALIZATION-REVIEW.json', 'GENERATED-RECEPTION.json']:
        names.add(base + name)
names.add('patches/closed-binding-standards-review-20261118/ExternalLyrics.before.java')
names.add('patches/closed-binding-standards-review-20261118/TOOLS-IMPORT-REVIEW.json')
names.add('patches/closed-binding-standards-review-20261118/COMMIT-TOOLS-REVIEW.json')
names.add('patches/closed-binding-spec-review-20261118/GENERATED-PRELIMINARY-CHECK.json')
manifest = P / 'COMMIT-PATHS.json'
assert not manifest.exists()
for name in names:
    path = R / name
    assert path.resolve().is_relative_to(R.resolve()), name
    assert path == manifest or path.is_file(), name
    assert path.suffix in {'.java', '.smali', '.json', '.md', '.py', '.txt', '.diff'}, name
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
for name, row in preserved['unrelatedFiles'].items():
    data = (R / name).read_bytes()
    assert hashlib.sha256(data).hexdigest() == row['sha256'] and len(data) == row['bytes'], name
receipt = dict(scope='closed-binding-reviewed-static-integration',
    sourceCommit=git('rev-parse', 'HEAD').decode().strip(),
    paths=sorted(prefix + name for name in names), productionPaths=sorted(production),
    noBinaryArtifacts=True, unrelatedFilesPreserved=3, reviewed=False, runtimeVerified=False)
with manifest.open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(paths=len(names), manifest=manifest.relative_to(R).as_posix(),
    manifestSha256=hashlib.sha256(manifest.read_bytes()).hexdigest()), ensure_ascii=False))
