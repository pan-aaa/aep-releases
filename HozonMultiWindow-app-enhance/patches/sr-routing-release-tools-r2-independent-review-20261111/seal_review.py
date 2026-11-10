"""One-shot seal of this independent review directory only."""
from datetime import datetime, timezone
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as output:
        json.dump(value, output, ensure_ascii=False, indent=2)
        output.write('\n')


if (HERE / 'SHA256.json').exists() or (HERE / 'SEAL.json').exists():
    raise ValueError('Preserve old review seal')
rows = {}
for p in sorted(HERE.rglob('*')):
    name = p.relative_to(HERE).as_posix()
    if p.is_file() and name not in {'SHA256.json', 'SEAL.json'}:
        raw = p.read_bytes()
        rows[name] = {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}
review_sha = hashlib.sha256((HERE / 'REVIEW.json').read_bytes()).hexdigest()
save(HERE / 'SHA256.json', {'algorithm': 'SHA-256', 'exclusions': ['SHA256.json', 'SEAL.json'], 'files': rows})
value = {'manifestSha256': hashlib.sha256((HERE / 'SHA256.json').read_bytes()).hexdigest(),
         'reviewSha256': review_sha, 'payloadFiles': len(rows), 'payloadBytes': sum(x['bytes'] for x in rows.values()),
         'sealedAtUtc': datetime.now(timezone.utc).isoformat(), 'reviewStatus': 'changes_required',
         'findings': 1, 'highestPriority': 'P2', 'candidateAccepted': False,
         'productionApplied': False, 'runtimeVerified': False, 'srRecoveryProven': False}
save(HERE / 'SEAL.json', value)
print(json.dumps(value))
