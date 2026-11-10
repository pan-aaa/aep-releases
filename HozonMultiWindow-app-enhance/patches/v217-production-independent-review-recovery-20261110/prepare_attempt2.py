"""Preserve attempt 1 and correct only the auditor's snapshot predicate."""
from pathlib import Path
import difflib
import hashlib
import json

R = Path(__file__).resolve().parent
original = R / 'audit_production.py'
source = original.read_text(encoding='utf-8')
before = "if e['beforeSha256'] is not None:assert sha(H/'before-dependencies'/e['path'])==e['beforeSha256'] or e['beforeSha256']==e['sha256']"
after = "if e['beforeSha256'] is not None and e['beforeSha256']!=e['sha256']:assert sha(H/'before-dependencies'/e['path'])==e['beforeSha256']"
assert source.count(before) == 1
run = json.loads((R / 'AUDIT-RUN.json').read_text(encoding='utf-8-sig'))
assert run['exitCode'] == 1
assert 'FileNotFoundError' in (R / 'audit.stderr.txt').read_text(encoding='utf-8-sig')
destination = R / 'attempt2'
destination.mkdir(exist_ok=False)
fixed = source.replace(before, after)
with (destination / 'audit_production.py').open('x', encoding='utf-8', newline='') as stream:
    stream.write(fixed)
with (R / 'AUDITOR-FIX.diff').open('x', encoding='utf-8') as stream:
    stream.writelines(difflib.unified_diff(source.splitlines(True), fixed.splitlines(True), fromfile='attempt1/audit_production.py', tofile='attempt2/audit_production.py'))
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
with (R / 'AUDITOR-FIX.json').open('x', encoding='utf-8') as stream:
    json.dump({'status': 'review-harness-error-corrected', 'productionFinding': False,
               'cause': 'Snapshot hash evaluated before unchanged-dependency short circuit. Production only snapshots changed existing dependencies.',
               'retainedChecks': 'Every current dependency still equals accepted candidate; changed existing dependency still requires exact before snapshot.',
               'originalAuditSha256': sha(original), 'correctedAuditSha256': sha(destination / 'audit_production.py'),
               'failedRunSha256': sha(R / 'AUDIT-RUN.json'), 'failedStderrSha256': sha(R / 'audit.stderr.txt'),
               'productionWrites': False}, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({'status': 'attempt2-prepared', 'semanticFixes': 1, 'originalPreserved': True, 'productionWrites': False}))
