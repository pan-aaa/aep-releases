"""Receive the two real r2 tool reviews without finalizing business inputs."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
C = R / 'patches/v226-business-binding-tools-20261118-r2'
V = R / 'patches/v226-business-binding-tool-review-20261118-r2'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path), bytes=path.stat().st_size)


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
assert sha(C / 'finalize_business.py') == '1df2bc7ddaa9c13a8e01dfda203de3fd23f2e989f87a78898a0a7c12e0e56966'
required = {C / name for name in ('finalize_business.py', 'REQUEST.schema.json',
                                 'HISTORICAL-EVIDENCE.json', 'PROTECTED-PREPARATION.json')}
receipts = []
for axis in ('standards', 'spec'):
    path = V / axis / 'RESULT.json'
    value = read(path)
    assert value['axis'] == axis and value['acceptedForBusinessBindingTools'] is True
    assert value['findings'] == [] and all(value[level] == 0 for level in ('P1', 'P2', 'P3'))
    covered = set()
    for row in value['inputPins']:
        actual = Path(row['path'])
        if not actual.is_absolute():
            actual = R / actual
        assert actual.is_file() and sha(actual) == row['sha256'], row['path']
        assert 'bytes' not in row or actual.stat().st_size == row['bytes'], row['path']
        assert actual.resolve() not in covered, row['path']
        covered.add(actual.resolve())
    assert {path.resolve() for path in required} <= covered
    receipts.append(dict(axis=axis, result=pin(path), inputPins=len(covered),
                         report=pin(V / axis / 'REPORT.md')))

receipt = dict(status='business_binding_r2_tools_reviews_received', candidate=pin(C / 'finalize_business.py'),
               reviews=receipts, toolExecuted=False, businessInputsFinalized=False,
               finalCombinationAccepted=False, releaseApproved=False, fullBuildStarted=False,
               runtimeVerified=False, deviceOperations=0)
with (P / 'RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
