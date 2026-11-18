"""Receive independent post-generation reviews before production metadata finalization."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path))


def verify(row):
    path = R / row['path']
    assert sha(path) == row['sha256'], row['path']
    assert 'bytes' not in row or path.stat().st_size == row['bytes'], row['path']


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert not (P / 'GENERATED-REVIEW-RECEPTION.json').exists()
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
generation = R / execution['report']
assert sha(generation) == execution['sha256']
reviews = []
for axis in ['standards', 'spec']:
    path = R / ('patches/closed-binding-' + axis + '-review-20261118/GENERATED-RECEPTION.json')
    review = read(path)
    assert review['accepted'] is True and review['generationSha256'] == sha(generation), axis
    assert all(review[level] == 0 for level in ['P1', 'P2', 'P3']), axis
    assert not review.get('findings', []), axis
    assert review['inputPins'], axis
    for row in review['inputPins']:
        verify(row)
    reviews.append(dict(**pin(path), inputsChecked=len(review['inputPins'])))
tool_reviews = []
tool_paths = [
    ('standards', 'TOOLS-FINALIZATION-REVIEW.json'),
    ('standards', 'TOOLS-IMPORT-REVIEW.json'),
    ('spec', 'TOOLS-FINALIZATION-REVIEW.json')]
for axis, name in tool_paths:
    path = R / ('patches/closed-binding-' + axis + '-review-20261118') / name
    review = read(path)
    assert review['accepted'] is True and not review['findings']
    assert all(review[level] == 0 for level in ['P1', 'P2', 'P3'])
    for row in review['inputPins']:
        if axis == 'standards' and name == 'TOOLS-FINALIZATION-REVIEW.json' and row['path'].endswith('/inspect_generated.py'):
            assert row['sha256'] == '4e5deff908177ca73c6837fbc01cd053288ee97b7f0279d574a8dec2d4325787'
            continue  # Only this old pin is superseded by the separate import review.
        verify(row)
    tool_reviews.append(pin(path))
validation = read(P / 'validation-candidate/REPORT.json')
assert validation['status'] == 'passed' and validation['sourceGenerationSha256'] == sha(generation)
assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
assert len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands'])
abi = read(P / 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(P / 'validation-candidate/READBACK-MISMATCHES.json') == []
assert sha(P / 'validation-candidate/candidate-host.dex') == validation['assembledDexSha256']
receipt = dict(status='both_generated_reviews_received', generation=pin(generation), reviews=reviews,
    toolReviews=tool_reviews, strictReadbackEqual=True, actualHostDefinitions=validation['actualTargetDefinitions'],
    sdkDefinitions=validation['sdkDefinitions'], runtimeVerified=False, releaseApproved=False)
with (P / 'GENERATED-REVIEW-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
