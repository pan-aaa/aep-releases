"""Capture exact existing reverify_release.tree_digest-compatible audit evidence."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json

ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
AUDIT = ROOT / '.work/release-20261110T204757016'


def sha(path):
    result = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            result.update(block)
    return result.hexdigest()


assert not (HERE / 'ORIGINAL-AUDIT-TREE.json').exists()
started = datetime.now(timezone.utc).isoformat()
files = {p.relative_to(AUDIT).as_posix(): sha(p) for p in sorted(AUDIT.rglob('*')) if p.is_file()}
raw = json.dumps(files, sort_keys=True, separators=(',', ':')).encode()
tree = dict(sha256=hashlib.sha256(raw).hexdigest(), files=len(files))
with (HERE / 'ORIGINAL-AUDIT-FILES.json').open('x', encoding='utf-8') as stream:
    json.dump(files, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
receipt = dict(status='captured-existing-failed-audit', originalAudit=AUDIT.relative_to(ROOT).as_posix(),
    originalAuditTree=tree, filesMap='ORIGINAL-AUDIT-FILES.json',
    filesMapSha256=sha(HERE / 'ORIGINAL-AUDIT-FILES.json'),
    totalBytes=sum((AUDIT / relative).stat().st_size for relative in files),
    startedAtUtc=started, endedAtUtc=datetime.now(timezone.utc).isoformat(),
    algorithm='Exact reverify_release.tree_digest: sorted recursive all files incl temp; relative POSIX paths -> SHA256; JSON sort_keys=True separators=(comma,colon), UTF8; SHA256 of JSON bytes',
    sourceFunction='scripts/reverify_release.py:26',
    sourceScriptSha256=sha(ROOT / 'scripts/reverify_release.py'),
    auditWritten=False, originalFailurePreserved=True)
with (HERE / 'ORIGINAL-AUDIT-TREE.json').open('x', encoding='utf-8') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(dict(**receipt, receiptSha256=sha(HERE / 'ORIGINAL-AUDIT-TREE.json')), ensure_ascii=False))
