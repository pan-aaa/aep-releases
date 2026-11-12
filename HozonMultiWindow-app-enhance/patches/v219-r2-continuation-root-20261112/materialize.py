"""Create a new execution preparation only after an independently approved fixed review."""
from pathlib import Path
import argparse, hashlib, json, sys
from datetime import datetime

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
DEST = ROOT / 'patches/v219-r2-continuation-execution-20261112'
FREEZE = 'patches/verify-const16-v219-r2-20261111/FREEZE.json'

def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_bytes())
def row(path): return dict(sha256=sha(path), sizeBytes=path.stat().st_size)
def located(relative):
    path = Path(relative)
    assert not path.is_absolute() and '..' not in path.parts and ':' not in relative and '\\' not in relative
    return ROOT / path
def save(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = value if isinstance(value, bytes) else (json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode()
    with path.open('xb') as stream: stream.write(raw)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--expected-preparation-sha256', required=True)
    parser.add_argument('--review', required=True)
    parser.add_argument('--expected-review-sha256', required=True)
    args = parser.parse_args()
    assert Path.cwd().resolve() == ROOT and sys.dont_write_bytecode and not sys.flags.optimize
    assert sha(HERE/'SHA256.json') == args.expected_preparation_sha256
    manifest = read(HERE/'SHA256.json')
    payload = {p.relative_to(ROOT).as_posix():row(p) for p in HERE.rglob('*') if p.is_file() and p.relative_to(HERE).as_posix() not in {'SHA256.json','SEAL.json'}}
    assert payload == manifest['files']
    prep = read(HERE/'PREPARATION.json')
    review_path = located(args.review)
    assert sha(review_path) == args.expected_review_sha256
    review = read(review_path)
    assert review['status'] == 'passed' and review['scope'] == 'signed-comparison-tool-candidate'
    assert review['candidateManifest'] == prep['comparatorManifest']
    assert review['comparisonScriptSha256'] == sha(HERE/'comparator/compare_signed.py')
    assert review['driverSha256'] == prep['driverSha256'] == sha(HERE/'driver-template/resume_driver.py')
    assert all(review[k]['status'] == 'passed' and review[k]['findingCount'] == 0 and review[k]['findings'] == [] for k in ('standards','spec','tools'))
    freeze = read(ROOT/FREEZE)
    assert sha(ROOT/FREEZE) == '4e6ab426b31facae4ca9aa8ad6f68bfcc05caec8b180259f409301da09818e21'
    actual_path = located(prep['preflight']['path'])
    assert row(actual_path) == {k:prep['preflight'][k] for k in ('sha256','sizeBytes')}
    actual = read(actual_path)
    assert actual['status'] == 'passed' and actual['exitCode'] == 0 and actual['freezeSha256'] == sha(ROOT/FREEZE)
    assert not DEST.exists()
    old = read(ROOT/'patches/v219-same-artifact-reverification-20261111/RECEPTION-CONTRACT.json')
    contract = dict(old)
    contract.update(preparedAt=datetime.now().astimezone().isoformat(), verificationFreeze=dict(path=FREEZE,sha256=sha(ROOT/FREEZE)), inputSetSha256=freeze['inputSetSha256'], changes=freeze['changes'], comparisonToolReview=dict(path=args.review,sha256=args.expected_review_sha256), comparisonToolCandidateManifest=prep['comparatorManifest'], comparisonScriptSha256=review['comparisonScriptSha256'], driverSha256=prep['driverSha256'], reportedMainlineApplicationCommit='73aee2a', mainlinePrecheckSessionPendingAtPreparation=None, mainlinePrecheckTerminalAtPreparation=True, preflightResultEvidence=prep['preflight'], startAuthorizationReceived=False,entryStarted=False)
    contract['allowedEntry'] = old['allowedEntry'][:-1] + [FREEZE]
    assert contract['allowedEntry'][-2] == '--verification-freeze'
    sources = set(old['protectedSmallFiles'])
    sources.update((FREEZE,args.review,prep['comparatorManifest']['path'],freeze['candidateManifest']['path'],freeze['independentReview']['path'],prep['preflight']['path']))
    sources.update(p.relative_to(ROOT).as_posix() for p in (HERE/'comparator').rglob('*') if p.is_file())
    sources.update(p.relative_to(ROOT).as_posix() for p in (ROOT/FREEZE).parent.glob('ACTUAL-PREFLIGHT*'))
    protected, snapshots = {}, {}
    # Resolve and validate every source before creating any execution directory.
    raw_sources = {}
    for relative in sorted(sources):
        path = located(relative)
        raw = path.read_bytes()
        item = dict(sha256=hashlib.sha256(raw).hexdigest(),sizeBytes=len(raw))
        if relative in freeze['inputs']: assert item['sha256'] == freeze['inputs'][relative]
        elif relative in old['protectedSmallFiles']: assert item == old['protectedSmallFiles'][relative]
        protected[relative] = item
        snapshots[relative] = dict(snapshot='preparation-sources/'+relative,**item)
        raw_sources[relative] = raw
    contract['protectedSmallFiles'], contract['sourceSnapshots'] = protected, snapshots
    DEST.mkdir()
    save(DEST/'resume_driver.py',(HERE/'driver-template/resume_driver.py').read_bytes())
    for relative, raw in raw_sources.items(): save(DEST/'preparation-sources'/relative,raw)
    save(DEST/'RECEPTION-CONTRACT.json',contract)
    save(DEST/'MATERIALIZATION.json',dict(at=datetime.now().astimezone().isoformat(), candidatePreparationSha256=args.expected_preparation_sha256, review=contract['comparisonToolReview'], entryStarted=False, comparisonRun=False, productionWrites=False))
    files = {p.relative_to(ROOT).as_posix():row(p) for p in sorted(DEST.rglob('*')) if p.is_file()}
    save(DEST/'PREPARATION-SHA256.json',dict(scope='same-artifact-driver-preparation',entryStarted=False,files=files))
    print(json.dumps(dict(directory=str(DEST),preparationManifestSha256=sha(DEST/'PREPARATION-SHA256.json'),driverSha256=sha(DEST/'resume_driver.py'),entryStarted=False)))

if __name__ == '__main__': main()
