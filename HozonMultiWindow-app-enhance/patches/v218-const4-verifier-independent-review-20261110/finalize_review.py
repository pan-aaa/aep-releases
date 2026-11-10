"""Issue the reviewed receipt, verify it, then seal this directory without overwrites."""
from pathlib import Path
import datetime
import hashlib
import json
import subprocess
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
TARGET=ROOT/'patches/v218-final-method-mismatch-independent-20261110'
PYTHON=Path('E:/WorkBuddy/resources/vendor/python/python.exe')


def sha(raw):return hashlib.sha256(raw).hexdigest()


def load(path):return json.loads(path.read_bytes())


def emit(name,raw):
    assert not (HERE/'SEAL.json').exists()
    p=HERE/name
    assert p.resolve().is_relative_to(HERE)
    with p.open('xb') as f:f.write(raw)


def save(name,value):emit(name,(json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))


def main():
    assert sys.dont_write_bytecode and not sys.flags.optimize and Path(sys.executable).resolve()==PYTHON.resolve()
    assert not (HERE/'SEAL.json').exists() and not (HERE/'REVIEW-RECEIPT.json').exists()
    for name in ['REAL-METHOD-REVIEW.json','INDEPENDENT-DEX-REVIEW.json','INDEPENDENT-AUDIT-TREE.json',
                 'INDEPENDENT-INVENTORY.json','INDEPENDENT-ORIGINAL-ARTIFACTS.json','OLD-BRANCH-PRESERVATION.json']:
        assert load(HERE/name)['status'].startswith('passed')
    assert load(HERE/'REAL-CLASS-AND-CONST4-SHAPES.json')['status']=='passed-real-materials'
    artifacts={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(HERE.rglob('*')) if p.is_file()}
    for name in ['SHA256.json','SEAL.json','CANDIDATE-r2.json','candidate-r2/scripts/verify_release.py',
                 'candidate-r2/scripts/reverify_release.py','diffs-r2/verify_release.py.diff','diffs-r2/reverify_release.py.diff',
                 'CANDIDATE-VERIFICATION-r2.json','PROJECTED-INPUTS.json','REVIEW-CONTRACT.json','INTEGRATION.md',
                 'DEX-METHODS.json','DEX-TERMINAL.json']:
        p=TARGET/name
        artifacts[p.relative_to(ROOT).as_posix()]=sha(p.read_bytes())
    for name in ['ORIGINAL-AUDIT-TREE.json','ORIGINAL-AUDIT-FILES.json']:
        p=ROOT/'patches/v218-sr-position-diagnostics-release-20261110'/name
        artifacts[p.relative_to(ROOT).as_posix()]=sha(p.read_bytes())
    contract=load(TARGET/'REVIEW-CONTRACT.json')
    receipt=dict(contract['expectedExactFields'])
    receipt.update(status='passed',inputs=load(TARGET/'PROJECTED-INPUTS.json'),artifacts=dict(sorted(artifacts.items())),
        reviewedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
        reviewScope='Independent review of fixed r2 verification-only candidate, not full verification or device acceptance.',
        candidateSealSha256='229a153ca176c6416b69bbaab92d52c93f67d9ea84a98774af543465d02e9756',
        candidateReceiptSha256='17c465ebec413bf49e38dad718387f01b125dd8c45dfcb454b942a8a3d53aacb',
        originalAudit='.work/release-20261110T204757016',
        originalAuditTree=dict(sha256='a287a12d751d62580451b19c026b6689e487208e06dfb92e3cada8448bd5c903',files=22505),
        validateV218Executed=False,fullVerificationResumed=False,runtimeVerified=False,
        productionChanged=False,unitTestsRun=0,buildsRun=0,androidCompilationsRun=0,deviceCommandsRun=0,gitCommandsRun=0,newAgents=0)
    for axis in ('standards','spec','tools'):receipt[axis]=dict(status='passed',findingCount=0,findings=[])
    assert not (set(artifacts)&receipt['inputs'].keys())
    save('REVIEW-RECEIPT.json',receipt)
    command=[str(PYTHON),'-X','utf8','-B',str(HERE/'verify_review.py')]
    p=subprocess.run(command,cwd=ROOT,capture_output=True,check=False)
    emit('commands/final-review-schema.stdout.txt',p.stdout)
    emit('commands/final-review-schema.stderr.txt',p.stderr)
    save('commands/final-review-schema.json',dict(command=command,exitCode=p.returncode,
        stdoutSha256=sha(p.stdout),stderrSha256=sha(p.stderr)))
    assert p.returncode==0 and not p.stderr,(p.returncode,p.stderr.decode('utf-8','replace'))
    files={p.relative_to(HERE).as_posix():sha(p.read_bytes()) for p in sorted(HERE.rglob('*')) if p.is_file()}
    save('SHA256.json',dict(algorithm='SHA-256',exclusions=['SHA256.json','SEAL.json'],files=files))
    digest=sha((HERE/'SHA256.json').read_bytes())
    receipt_digest=sha((HERE/'REVIEW-RECEIPT.json').read_bytes())
    save('SEAL.json',dict(manifestSha256=digest,files=len(files),receipt='REVIEW-RECEIPT.json',
        receiptSha256=receipt_digest,candidateSealSha256=receipt['candidateSealSha256'],
        sealedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
        axesStatus='passed',fullVerificationResumed=False,postSealWritesAllowed=False))
    print(json.dumps(dict(status='SEALED',manifestSha256=digest,receiptSha256=receipt_digest,
        files=len(files),reviewInputs=len(receipt['inputs']),reviewArtifacts=len(artifacts),presealExitCode=p.returncode,
        fullVerificationResumed=False),ensure_ascii=False))


if __name__=='__main__':main()
