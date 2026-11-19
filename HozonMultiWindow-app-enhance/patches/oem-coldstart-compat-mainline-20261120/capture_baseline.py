"""Carry forward the exact, post-commit-verified lyrics inventory; apply rehashes every member."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
PREVIOUS = R / 'patches/neta-upstream-compat-mainline-20261119'
assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
head = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=R).decode().strip()
assert head == '2eb23e0aa1793c684a035aeeeb38e3f3a490fc73'
assert not subprocess.check_output(['git', 'diff', '--cached', '--name-only'], cwd=R)
receipt = json.loads((PREVIOUS / 'INTEGRATION.json').read_bytes())
assert receipt['status'] == 'upstream_compat_static_integration_verified'
assert receipt['productionInputs'] == 14737 and receipt['reviewed'] is False
source = PREVIOUS / 'PRODUCTION-INPUTS-FINAL.json'
data = source.read_bytes()
assert len(json.loads(data)) == 14737
with (P / 'PRODUCTION-INPUTS-BEFORE.json').open('xb') as stream:
    stream.write(data)
value = dict(head=head, inputCount=14737,
    carriedInventory=dict(path=source.relative_to(R).as_posix(), bytes=len(data),
        sha256=hashlib.sha256(data).hexdigest()),
    verification='Root just ran verify_commit.py post at this HEAD; apply must freshly rehash the complete inventory.',
    releaseApproved=False, runtimeVerified=False)
with (P / 'BASELINE.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(value, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(status='exact_post_commit_inventory_carried_forward', head=head, inputs=14737)))
