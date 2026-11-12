"""Run the actual complete validation once; preserve its terminal result without starting a build."""
from pathlib import Path
import hashlib
import json
import sys
import traceback
from datetime import datetime

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance').resolve()
HERE = Path(__file__).resolve().parent
assert Path.cwd().resolve() == ROOT and sys.dont_write_bytecode and not sys.flags.optimize
assert hashlib.sha256((HERE/'FREEZE.json').read_bytes()).hexdigest() == '4e6ab426b31facae4ca9aa8ad6f68bfcc05caec8b180259f409301da09818e21'
assert not (HERE/'ACTUAL-PREFLIGHT-STARTED.json').exists()
def save(name, value):
    with (HERE/name).open('x', encoding='utf-8') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
save('ACTUAL-PREFLIGHT-STARTED.json', dict(at=datetime.now().astimezone().isoformat(), fullEntryStarted=False))
sys.path.insert(0, str(ROOT/'scripts'))
import reverify_release
try:
    _, receipt, _, protected = reverify_release.validate(ROOT/'.work/release-20261111T022726137', HERE/'FREEZE.json', 'metadata/release-plan.json')
    result = dict(status='passed', exitCode=0, inputs=len(receipt['inputs']), protectedFiles=len(protected), freezeSha256=hashlib.sha256((HERE/'FREEZE.json').read_bytes()).hexdigest(), fullEntryStarted=False, releaseAccepted=False)
except BaseException as error:
    result = dict(status='failed', exitCode=1, error=str(error), traceback=traceback.format_exc(), fullEntryStarted=False, releaseAccepted=False)
save('ACTUAL-PREFLIGHT.json', result)
print(json.dumps(result, ensure_ascii=False), flush=True)
raise SystemExit(result['exitCode'])
