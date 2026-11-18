"""Independently bind both source reviews to their unchanged inputs before application."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
assert sys.dont_write_bytecode and not sys.flags.optimize
reviews = []
for name in ['closed-binding-standards-review-20261118', 'closed-binding-spec-review-20261118']:
    path = R / 'patches' / name / 'RESULT.json'
    result = json.loads(path.read_bytes())
    assert result['candidateSha256'] == '928291e24bd39323e4aee3858a943b5306e9973ebfa654b281872ef0ff95ccaa'
    assert result['acceptedForStaticIntegration'] and all(result[k] == 0 for k in ['P1', 'P2', 'P3'])
    pins = result['inputPins']
    for row in pins:
        actual = R / row['path']
        assert hashlib.sha256(actual.read_bytes()).hexdigest() == row['sha256'], row['path']
        assert actual.stat().st_size == row['bytes'], row['path']
    reviews.append(dict(path=path.relative_to(R).as_posix(), sha256=hashlib.sha256(path.read_bytes()).hexdigest(),
                        inputPinsChecked=len(pins), P1=0, P2=0, P3=0))
receipt = dict(status='both_source_reviews_received', reviews=reviews, candidateSha256=result['candidateSha256'])
with (P / 'SOURCE-REVIEW-RECEPTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
