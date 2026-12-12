"""Read-only inventory; no file moves, deletion or auto-classification approval."""
from collections import defaultdict
import datetime
import hashlib
import gzip
import json
import os
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
PROJECT = ROOT / 'HozonMultiWindow-app-enhance'
groups = defaultdict(lambda: {'files': 0, 'bytes': 0})
large, errors, exclusions = [], [], []
listing = HERE / 'STORAGE-FILES.jsonl.gz'
with gzip.open(listing, 'wt', encoding='utf-8') as output:
    for directory, dirs, files in os.walk(ROOT):
        parent = Path(directory)
        for d in list(dirs):
            p = parent / d
            if d == '.git' or p == HERE or p.is_symlink() or p.is_junction():
                dirs.remove(d); exclusions.append(p.relative_to(ROOT).as_posix())
        for name in files:
            path = parent / name
            rel = path.relative_to(ROOT).as_posix()
            try:
                st = path.stat()
                parts = path.relative_to(ROOT).parts
                depth = 3 if parts[:2] == ('HozonMultiWindow-app-enhance', 'patches') else 2
                key = '/'.join(parts[:depth]) if len(parts) > 1 else '(root files)'
                groups[key]['files'] += 1; groups[key]['bytes'] += st.st_size
                item = {'path': rel, 'bytes': st.st_size, 'mtimeNs': st.st_mtime_ns}
                output.write(json.dumps(item, ensure_ascii=False) + '\n')
                if st.st_size >= 50_000_000: large.append(item)
            except OSError as exc: errors.append({'path': rel, 'error': type(exc).__name__})
freeze_path = PROJECT / 'patches/lyrics-health-r7-next-20261110/FREEZE.json'
freeze = json.loads(freeze_path.read_text(encoding='utf-8'))
evidence = freeze.get('evidence', {})
protected = {'freezeFile': str(freeze_path.relative_to(ROOT)),
    'freezeSha256': hashlib.sha256(freeze_path.read_bytes()).hexdigest(),
    'inputCount': len(freeze['inputs']), 'evidenceType': type(evidence).__name__,
    'evidenceCount': len(evidence), 'sourceCommit': freeze.get('sourceCommit'),
    'productionInputs': list(freeze['inputs']),
    'evidence': evidence,
    'note': 'Reference preservation inventory; no rewriting, relocation or full revalidation of live production.'}
(HERE / 'PROTECTED-REFERENCES.json').write_text(json.dumps(protected, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
report = {'capturedAt': datetime.datetime.now().astimezone().isoformat(),
    'totalFiles': sum(x['files'] for x in groups.values()), 'totalBytes': sum(x['bytes'] for x in groups.values()),
    'groups': dict(sorted(groups.items(), key=lambda x: -x[1]['bytes'])),
    'largeFiles50MB': sorted(large, key=lambda x: -x['bytes']),
    'excluded': exclusions, 'errors': errors, 'destructiveActions': [],
    'inventoryFileSha256': hashlib.file_digest(listing.open('rb'), 'sha256').hexdigest(),
    'limits': ['Active writers were not paused; this is a time-bounded inventory, not an atomic backup.',
               'File hashes are not computed for the whole live workspace; only archive proof can permit cleanup.']}
(HERE / 'STORAGE-INVENTORY.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'totalFiles': report['totalFiles'], 'totalGiB': round(report['totalBytes']/1024**3, 3),
                 'topGroups': list(report['groups'].items())[:12], 'errors': len(errors)}, ensure_ascii=False))
