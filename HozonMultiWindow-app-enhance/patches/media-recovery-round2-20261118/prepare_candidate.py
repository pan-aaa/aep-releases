"""Freeze and compose two bounded recovery candidates without writing production."""
from pathlib import Path
import difflib
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
A = R / 'patches/browser-disconnect-recovery-20261118'
J = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

assert sys.dont_write_bytecode and not sys.flags.optimize
assert subprocess.check_output(['git','-c','core.longpaths=true','rev-parse','HEAD'],cwd=R).strip() == b'6d196e80d714affd10e558d8325ba451e59f86a5'
pins = json.loads((A / 'SHA256.json').read_bytes())
for name, digest in pins['baseline'].items():
    assert sha(R / name) == digest, name
for name, digest in pins['candidate'].items():
    assert sha(A / name) == digest, name
before = {name: (R / (J + name)).read_bytes() for name in ['BrowserSession.java','SourceRuntime.java','NetaControls.java']}
after = {name: (A / 'candidate' / (J + name)).read_bytes() for name in ['BrowserSession.java','SourceRuntime.java']}
after['NetaControls.java'] = before['NetaControls.java']

def replace(name, old, new):
    assert after[name].count(old) == 1, (name, old)
    after[name] = after[name].replace(old, new, 1)

replace('NetaControls.java', b'private boolean closed,registered,', b'private boolean closed,sessionDestroyed,registered,')
replace('NetaControls.java', b'onSessionDestroyed(){invalidate(NetaControlDiagnostics.SESSION);}',
        b'onSessionDestroyed(){sessionDestroyed=true;invalidate(NetaControlDiagnostics.SESSION);}')
replace('NetaControls.java', b'    void close() {',
        b'    // A real Browser callback may retry a failed binding; a destroyed session is terminal.\n'
        b'    boolean retryable() { return closed && !sessionDestroyed; }\n'
        b'    void close() {')
for statement in [b'metadata = value;', b'state = value;']:
    replace('BrowserSession.java', statement, statement + b' recoverNetaControls();')
replace('BrowserSession.java', b'    boolean strictMembershipSensitive()',
        b'    // Only real controller callbacks retry controls. Passive reconciliation stays read-only.\n'
        b'    private void recoverNetaControls() {\n'
        b'        if (netaControls == null || !netaControls.retryable() || controller == null) return;\n'
        b'        netaControls = new NetaControls(context, entry, stamp, controller, expectedUid, expectedUpdated);\n'
        b'        netaControls.start();\n'
        b'    }\n'
        b'    boolean strictMembershipSensitive()')
rows = []
diffs = []
for name in sorted(before):
    original, candidate = before[name], after[name]
    for folder, data in [('before', original), ('candidate', candidate)]:
        path = P / folder / (J + name)
        path.parent.mkdir(parents=True, exist_ok=True)
        assert not path.exists()
        path.write_bytes(data)
    rows.append(dict(path=J+name, beforeSha256=hashlib.sha256(original).hexdigest(), afterSha256=hashlib.sha256(candidate).hexdigest(), candidatePath='candidate/'+J+name))
    diffs.extend(difflib.unified_diff(original.decode().splitlines(True),candidate.decode().splitlines(True),fromfile='a/'+J+name,tofile='b/'+J+name))
(P / 'candidate.diff').write_text(''.join(diffs),encoding='utf-8',newline='\n')
plan = R / 'metadata/release-plan.json'
(P / 'before/release-plan.json').write_bytes(plan.read_bytes())
baseline = R / 'patches/media-static-continuation-20261118/PRODUCTION-INPUTS-FINAL.json'
save(P / 'CANDIDATE.json',dict(baseCommit='6d196e80d714affd10e558d8325ba451e59f86a5',sources=rows,
    priorProductionInventory=dict(path=baseline.relative_to(R).as_posix(),sha256=sha(baseline)),
    authorPins=dict(path=(A/'SHA256.json').relative_to(R).as_posix(),sha256=sha(A/'SHA256.json')),
    fullApkBuilt=False,deviceOperations=0,unitTestsRun=False,runtimeVerified=False))
print(json.dumps(rows,ensure_ascii=False))
