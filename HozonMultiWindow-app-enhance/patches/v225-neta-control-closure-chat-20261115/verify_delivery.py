"""Seal or recheck only this small static deliverable; never writes project inputs."""
from pathlib import Path
import hashlib
import json
import sys

BASE = Path(__file__).resolve().parent
assert BASE.name == 'v225-neta-control-closure-chat-20261115'
assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
assert not sys.flags.optimize
assert sys.argv[1:] in [['--create'], ['--check']]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(name, value):
    path = BASE / name
    assert not path.exists(), name
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


audit = json.loads((BASE / 'STATIC-RECHECK.json').read_bytes())
assert audit['status'] == 'passed-static-recheck-only'
assert audit['abiErrors'] == audit['unresolvedInheritedMembers'] == 0
assert audit['allExistingStrictReadbackEqual'] and not audit['sharedMethodDifferences']
assert not audit['runtimeVerified'] and not audit['productionChanged'] and not audit['unitTestsRun']
if sys.argv[1] == '--create':
    save('RESULT.json', dict(
        schema='neta-control-static-delivery-v1', date='2026-11-15', timezone='Asia/Shanghai',
        head=audit['head'], status='static-delivery-complete-runtime-open',
        productionPatchRequiredByCurrentEvidence=False, productionPatchFiles=[],
        confirmedCurrentControlContractErrors=[],
        coverageLimitations=[dict(id='S01',
            conclusion='Control metadata callback silence is outside delegated passive comparison.',
            classification='confirmed coverage limitation; no demonstrated current-contract violation',
            runtimeCauseProved=False, response='documented; no new polling, control broadcast or BrowserSession patch')],
        staticReport='REPORT.md', staticCheck='STATIC-RECHECK.json',
        freshSdkActualHostAbi='SDK-ACTUAL-HOST-ABI.json',
        retainedStrictReadbackRecheck='READBACK-RECHECK.json',
        sourceAndProtocolComparison='REVIEWED-COMPARISON.json',
        auditProcessExitCode=0, freshCompilerExecuted=False, freshD8Executed=False,
        freshAssemblyExecuted=False, freshDexDisassemblyExecuted=False,
        naturalRuntimeChainsAdded=0, current0010ApkAcquired=False,
        sourceAtomicExpectedSongContract=False, unobservedAbaRuledOut=False,
        productionChanged=False, gitOrIndexChanged=False, oldSealsChanged=False,
        fullBuildExecuted=False, deviceOperations=0, connectionRetries=0,
        unitTestsRun=False, applicationSimulation=False, runtimeVerified=False,
        remaining='User-provided future natural event window; V225 stays an unaccepted candidate.'))
    rows = [dict(path=p.relative_to(BASE).as_posix(), bytes=p.stat().st_size, sha256=sha(p))
            for p in sorted(BASE.rglob('*')) if p.is_file() and p.name not in ['MANIFEST.json', 'SEAL.json']]
    save('MANIFEST.json', dict(schema='neta-control-static-manifest-v1', files=rows))
    save('SEAL.json', dict(schema='neta-control-static-seal-v1', date='2026-11-15',
                          manifestSha256=sha(BASE / 'MANIFEST.json'), files=len(rows),
                          bytes=sum(row['bytes'] for row in rows), runtimeVerified=False))

manifest = json.loads((BASE / 'MANIFEST.json').read_bytes())
seal = json.loads((BASE / 'SEAL.json').read_bytes())
assert sha(BASE / 'MANIFEST.json') == seal['manifestSha256']
assert len(manifest['files']) == seal['files']
assert sum(row['bytes'] for row in manifest['files']) == seal['bytes']
for row in manifest['files']:
    path = (BASE / row['path']).resolve()
    assert path.is_relative_to(BASE) and path.stat().st_size == row['bytes'] and sha(path) == row['sha256']
inputs = json.loads((BASE / 'INPUTS.json').read_bytes())
snapshots = [row for row in inputs['files'] if 'snapshot' in row]
for row in snapshots:
    assert sha(Path(row['path'])) == row['sha256'], 'Current scoped Java drift: ' + row['path']
    assert sha(BASE / row['snapshot']) == row['sha256']
print(json.dumps(dict(status='passed', files=seal['files'], bytes=seal['bytes'],
                      sourceSnapshotsRechecked=len(snapshots), manifestSha256=seal['manifestSha256'],
                      sealSha256=sha(BASE / 'SEAL.json'), runtimeVerified=False), ensure_ascii=False))
