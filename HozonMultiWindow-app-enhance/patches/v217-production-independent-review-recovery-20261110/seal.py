"""Seal reviewer evidence or verify it without writing anything."""
from pathlib import Path
import argparse
import hashlib
import json
import sys

sys.dont_write_bytecode = True
R = Path(__file__).resolve().parent
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
EXCLUDED = {'SHA256.json', 'COMPLETION.json'}
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p): return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def payload():
    return {p.relative_to(R).as_posix(): sha(p) for p in sorted(R.rglob('*')) if p.is_file() and p.relative_to(R).as_posix() not in EXCLUDED}

parser = argparse.ArgumentParser()
parser.add_argument('mode', choices=['seal', 'verify'])
parser.add_argument('--sources', action='store_true')
args = parser.parse_args()
assert Path.cwd().resolve() == ROOT.resolve() and not sys.flags.optimize
review = read(R / 'REVIEW.json')
assert review['status'] == 'passed' and review['finalReleaseReview'] is True
assert all(review[k] == {'status': 'passed', 'findingCount': 0, 'findings': []} for k in ('standards', 'spec', 'tools'))
assert not review['artifacts'].keys() & review['inputs'].keys()
for relative, expected in review['artifacts'].items():
    path = ROOT / relative
    assert path.resolve().is_relative_to(ROOT.resolve()) and sha(path) == expected, relative
if args.mode == 'seal':
    assert not args.sources and not (R / 'SHA256.json').exists()
    seal = {'schema': 1, 'revision': 'V2.0.17', 'files': payload(), 'reviewSha256': sha(R / 'REVIEW.json'), 'excludedOutputs': sorted(EXCLUDED)}
    with (R / 'SHA256.json').open('x', encoding='utf-8') as stream:
        json.dump(seal, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
else:
    seal = read(R / 'SHA256.json')
    assert payload() == seal['files'], 'Reviewer payload changed'
    assert sha(R / 'REVIEW.json') == seal['reviewSha256']
source_count = 0
if args.sources:
    for relative, item in read(R / 'SOURCES.json')['sources'].items():
        assert sha(ROOT / relative) == item['sha256'] == sha(R / item['captured']), relative
        source_count += 1
    for item in read(R / 'SUPPLEMENT-SOURCES.json')['sources']:
        assert sha(item['path']) == item['sha256'] == sha(R / item['captured']), item['path']
        source_count += 1
    for item in read(R / 'SUPPLEMENT-CHECK.json')['compileOnly']['rows']:
        assert sha(ROOT / item['path']) == item['sha256'], item['path']
        source_count += 1
    sys.path.insert(0, str(ROOT / 'scripts'))
    from reverify_release import inventory
    assert inventory() == review['inputs'], 'Reviewed production inputs drifted'
    assert sha(ROOT / 'patches/v217-mainline-integration-20261110/production-verification.json') == review['productionVerificationSha256']
print(json.dumps({'status': 'passed', 'operation': args.mode, 'sourcesChecked': source_count, 'payloadCount': len(seal['files']), 'inputCount': len(review['inputs']), 'artifactCount': len(review['artifacts']), 'reviewSha256': sha(R / 'REVIEW.json'), 'sealSha256': sha(R / 'SHA256.json'), 'productionWrites': False, 'verificationWrites': False if args.mode == 'verify' else None}))
