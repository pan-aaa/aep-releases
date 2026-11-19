"""Receive preparation-only reviews without approving any release inputs."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
EXPECTED = {
    'standards': ('3c54c4d94578d8302782d82daad766227f8d0a0fd3a8964599ebc434eed3ffee',
                  'cb074640fb74cfe501e69355fc8590f5410e59a2c9dc1fdcd3a973bbee1d5990'),
    'spec': ('d05a2a2e2b24a311b05d90cee895c6234f9199cd6dcb4678c2300770ece28019',
             '13cd1fd0a6c278a007626d12ac8e915356c7f4a3a96ad66810d713011dc65cc9'),
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


assert sys.dont_write_bytecode and not sys.flags.optimize
assert Path.cwd().resolve() == R
assert not (P / 'RECEPTION.json').exists()
checked = {}
for axis, (result_sha, report_sha) in EXPECTED.items():
    directory = R / 'patches/v226-preparation-tool-review-20261118' / axis
    result_path, report_path = directory / 'RESULT.json', directory / 'REPORT.md'
    assert sha(result_path) == result_sha and sha(report_path) == report_sha, axis
    result = json.loads(result_path.read_bytes())
    assert result['acceptedForPreparationOnly'] is True and result['findings'] == []
    assert all(result[level] == 0 for level in ('P1', 'P2', 'P3'))
    rows = result['inputPins']
    assert rows and len({row['path'] for row in rows}) == len(rows)
    for row in rows:
        path = Path(row['path'])
        if not path.is_absolute():
            path = R / path
        assert sha(path) == row['sha256'], row['path']
        assert 'bytes' not in row or path.stat().st_size == row['bytes'], row['path']
    checked[axis] = dict(result=result_path.relative_to(R).as_posix(), resultSha256=result_sha,
                         reportSha256=report_sha, verifiedInputs=len(rows))
receipt = dict(status='preparation_only_reviews_received', reviews=checked,
               productionWritten=False, candidateExecuted=False, finalCombinationAccepted=False,
               releaseApproved=False, freezeExecuted=False, fullBuildStarted=False,
               runtimeVerified=False)
with (P / 'RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
