"""Seal this comparison directory once, following fresh read-only content checks."""
import datetime
import json
import sys

sys.dont_write_bytecode = True
from verify_evidence import ROOT, sha, verify_content


def emit(name, value):
    path = ROOT / name
    assert path.resolve().is_relative_to(ROOT)
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    assert not (ROOT / 'SHA256.json').exists() and not (ROOT / 'SEAL.json').exists()
    result = verify_content()
    result['verifiedAtAsiaShanghai'] = datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat()
    emit('PRESEAL-VERIFICATION.json', result)
    files = []
    for path in sorted(ROOT.rglob('*')):
        assert not path.is_symlink(), str(path)
        if path.is_file():
            files.append(dict(path=path.relative_to(ROOT).as_posix(), bytes=path.stat().st_size, sha256=sha(path)))
    manifest = dict(schema='sr-position-fresh-comparison-manifest-v1', files=files,
                    fileCount=len(files), totalBytes=sum(row['bytes'] for row in files),
                    excluded=['SHA256.json', 'SEAL.json'],
                    scope='local evidence consistency; not runtime recovery or historical root-cause authentication')
    emit('SHA256.json', manifest)
    receipt = dict(manifest='SHA256.json', manifestSha256=sha(ROOT / 'SHA256.json'),
                   fileCount=manifest['fileCount'], totalBytes=manifest['totalBytes'],
                   sealedAtAsiaShanghai=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                   sourcesVerified=50, srRecoveryProven=False, internalSceneRenderingProven=False,
                   historicalRootCauseProven=False, uninterruptedFailureProven=False,
                   independentDexAuthentication=False, actualCallbackExecution=False,
                   deviceCommandsRunByThisTask=0, immutableAfterSeal=True)
    emit('SEAL.json', receipt)
    print(json.dumps(receipt, ensure_ascii=False))


if __name__ == '__main__':
    main()
