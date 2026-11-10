"""Verify and seal this delivery; refuse all overwrites and all post-seal changes."""
from pathlib import Path
import datetime
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
PYTHON = Path('E:/WorkBuddy/resources/vendor/python/python.exe')


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def emit(name, raw):
    assert not (ROOT / 'SEAL.json').exists()
    path = ROOT / name
    assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(raw)


def main():
    assert sys.dont_write_bytecode
    assert Path(sys.executable).resolve() == PYTHON.resolve()
    assert not (ROOT / 'SHA256.json').exists() and not (ROOT / 'SEAL.json').exists()
    command = [str(PYTHON), '-X', 'utf8', '-B', str(ROOT / 'verify_delivery.py')]
    result = subprocess.run(command, cwd='E:/muwindown', capture_output=True, check=False)
    emit('commands/preseal-verification.stdout.txt', result.stdout)
    emit('commands/preseal-verification.stderr.txt', result.stderr)
    record = dict(command=command, cwd='E:/muwindown', exitCode=result.returncode,
                  stdout='commands/preseal-verification.stdout.txt', stderr='commands/preseal-verification.stderr.txt',
                  stdoutSha256=sha(result.stdout), stderrSha256=sha(result.stderr),
                  result=json.loads(result.stdout) if result.returncode == 0 else None)
    emit('commands/preseal-verification.json', (json.dumps(record, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    assert result.returncode == 0 and not result.stderr
    files = {p.relative_to(ROOT).as_posix(): sha(p.read_bytes())
             for p in sorted(ROOT.rglob('*')) if p.is_file()}
    manifest = (json.dumps(dict(algorithm='SHA-256', exclusions=['SHA256.json', 'SEAL.json'], files=files),
                           ensure_ascii=False, indent=2) + '\n').encode('utf-8')
    digest = sha(manifest)
    emit('SHA256.json', manifest)
    seal = dict(manifest='SHA256.json', manifestSha256=digest, fileCount=len(files),
                sealedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                scope='Read-only SR page-routing source analysis and future recovery acceptance plan; no device test.',
                postSealVerification='Run verify_delivery.py --manifest-sha256 with the digest held outside this directory.',
                authenticity='Integrity manifest only; no signing or artifact/runtime authentication claim.')
    emit('SEAL.json', (json.dumps(seal, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    print(json.dumps(dict(status='SEALED', manifestSha256=digest, fileCount=len(files), presealExitCode=result.returncode,
                          sourceSnapshots=35, postsealWritesAllowed=False), ensure_ascii=False))


if __name__ == '__main__':
    main()
