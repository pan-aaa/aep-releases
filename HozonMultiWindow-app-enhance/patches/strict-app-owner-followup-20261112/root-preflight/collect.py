"""Pin selected real V220 inputs for authority follow-up; no app execution."""
from pathlib import Path
import hashlib
import json
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FREEZE = ROOT / 'patches/three-bug-mainline-integration-r2-20261112/FREEZE.json'
EXPECTED_FREEZE = '84824fec69cff9e5125f6ea557adfbd66a6c4d03695a33f569fd3e03b07e4c02'
assert hashlib.sha256(FREEZE.read_bytes()).hexdigest() == EXPECTED_FREEZE
frozen = json.loads(FREEZE.read_text(encoding='utf-8-sig'))
base = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'
names = ['SelectionGuard.java', 'SourceAvailability.java', 'BrowserSession.java',
         'SourceRuntime.java', 'PlaybackSourceFollower.java']
pattern = re.compile(r'setInvalidator|invalidator|Stamp reconnect|Stamp select|'
                     r'getSessionToken|onSessionDestroyed|void close\(|void fail\(|'
                     r'SelectionGuard\.(?:select|reconnect)|followOem|followPublic|'
                     r'getApplicationInfo|identityRejection|registerCallback|unregisterCallback')
rows = []
anchors = []
for name in names:
    relative = base + name
    data = (ROOT / relative).read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    assert frozen['inputs'][relative] == digest, relative
    dest = HERE / 'inputs' / name
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists():
        assert dest.read_bytes() == data, str(dest)
    else:
        dest.write_bytes(data)
    rows.append({'path': relative, 'snapshot': 'inputs/' + name,
                 'bytes': len(data), 'sha256': digest})
    for line_no, line in enumerate(data.decode('utf-8-sig').splitlines(), 1):
        if pattern.search(line):
            anchors.append({'file': name, 'line': line_no, 'text': line.strip()})
contract = ROOT / 'patches/qq-guard-fail-closed-20261110-r2/CONTRACT.md'
contract_data = contract.read_bytes()
contract_copy = HERE / 'inputs/QQ-OWNER-CONTRACT.md'
if contract_copy.exists():
    assert contract_copy.read_bytes() == contract_data
else:
    contract_copy.write_bytes(contract_data)
rows.append({'path': str(contract.relative_to(ROOT)),
             'snapshot': 'inputs/QQ-OWNER-CONTRACT.md', 'bytes': len(contract_data),
             'sha256': hashlib.sha256(contract_data).hexdigest()})
result = {'schemaVersion': 1, 'scope': 'five selected V220 authority input files, not full caller audit',
          'freezeSha256': EXPECTED_FREEZE, 'v220InputMatches': 5, 'inputs': rows,
          'anchors': anchors, 'appExecuted': False, 'implementationComplete': False,
          'userOwnershipProven': False, 'multiSubscriberRevocationImplemented': False}
out = HERE / 'INPUT-RECEIPT.json'
content = (json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
if out.exists():
    assert out.read_bytes() == content
else:
    out.write_bytes(content)
print(json.dumps({'matchedFrozenSources': 5, 'snapshots': len(rows), 'anchors': len(anchors),
                  'receiptSha256': hashlib.sha256(content).hexdigest(), 'runtimeVerified': False}))
