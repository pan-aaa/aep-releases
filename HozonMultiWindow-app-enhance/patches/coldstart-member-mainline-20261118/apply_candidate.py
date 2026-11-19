"""Apply one independently reviewed postimage after checking the full production baseline."""
from pathlib import Path
import hashlib
import json
import shutil
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
C = R / 'patches/coldstart-closeout-20261118-r2'
SOURCE = 'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java'
BASE = '0bcf341563d84ad79a576a89b377c23f198d4e15'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path))


def pins(rows):
    if isinstance(rows, dict):
        rows = [dict(path=name, sha256=digest) for name, digest in rows.items()]
    assert rows
    for row in rows:
        path = R / row['path']
        assert sha(path) == row['sha256'], row['path']
        assert 'bytes' not in row or path.stat().st_size == row['bytes'], row['path']


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert not (P / 'APPLICATION.json').exists()
assert subprocess.check_output(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=R).decode().strip() == BASE
assert not subprocess.check_output(['git', '-c', 'core.longpaths=true', 'diff', '--cached', '--name-only'], cwd=R)
candidate = C / 'candidate/SourceDirectory.java'
expected = {SOURCE: sha(candidate)}
reviews = []
for axis in ['standards', 'spec']:
    directory = R / 'patches/coldstart-member-review-20261118' / axis
    result = read(directory / 'RESULT-R2.json')
    assert result['acceptedForStaticIntegration'] is True and result['candidateSources'] == expected
    assert all(result[level] == 0 for level in ['P1', 'P2', 'P3'])
    pins(result['inputPins'])
    tool = read(directory / 'TOOLS-REVIEW.json')
    assert tool['accepted'] is True and not tool['findings']
    assert all(tool[level] == 0 for level in ['P1', 'P2', 'P3'])
    pins(tool['inputPins'])
    reviews.extend([pin(directory / 'RESULT-R2.json'), pin(directory / 'TOOLS-REVIEW.json')])
baseline = read(R / 'patches/media-recovery-round2-20261118/PRODUCTION-INPUTS-FINAL.json')
assert len(baseline) == 14733
for name, digest in baseline.items():
    assert sha(R / name) == digest, name
source = R / SOURCE
assert source.read_bytes() == (C / 'before/SourceDirectory.java').read_bytes()
assert sha(source) == '55aee1a4c3a33806f8818915997fe8e0d000da47312c8a454e50903055bb2511'
plan_path = R / 'metadata/release-plan.json'
plan = read(plan_path)
assert plan['reviewed'] is False
generation_path = R / plan['featureGeneration']['report']
assert sha(generation_path) == plan['featureGeneration']['sha256']
generation = read(generation_path)
for row in generation['sources'] + generation['generated']:
    assert sha(R / row['path']) == row['sha256'], row['path']
preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
for name, row in preserved['unrelatedFiles'].items():
    assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name
(P / 'before').mkdir()
shutil.copyfile(plan_path, P / 'before/release-plan.json')
shutil.copyfile(source, P / 'before/SourceDirectory.java')
shutil.copyfile(candidate, source)
assert sha(source) == expected[SOURCE]
receipt = dict(status='reviewed_source_applied', source=pin(source), beforeGeneration=pin(generation_path),
               reviews=reviews, reviewed=False, fullApkBuilt=False, deviceOperations=0, runtimeVerified=False)
with (P / 'APPLICATION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
