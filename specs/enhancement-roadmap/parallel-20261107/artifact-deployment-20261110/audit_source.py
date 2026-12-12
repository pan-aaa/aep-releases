"""Audit every newly reachable blob, including intermediate outgoing commits."""
import datetime
import hashlib
import json
import re
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
access = json.loads((HERE / 'ACCESS-RECEIPT.json').read_text(encoding='utf-8'))
base = next(r['stdout'].split()[0] for r in access['source'] if 'ls-remote' in r['command'])
head = next(r['stdout'] for r in access['source'] if r['command'] == ['git', 'rev-parse', 'HEAD'])

def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)

commits = git('log', '--reverse', '--format=%H%x09%cI%x09%s', f'{base}..{head}').decode('utf-8').splitlines()
(HERE / 'SOURCE-COMMITS.tsv').write_text('\n'.join(commits) + '\n', encoding='utf-8')
objects = {}
for line in git('rev-list', '--objects', f'{base}..{head}').decode('utf-8').splitlines():
    sha, _, path = line.partition(' ')
    objects[sha] = path
sizes = subprocess.check_output(['git', 'cat-file', '--batch-check=%(objectname) %(objecttype) %(objectsize)'],
        input=('\n'.join(objects) + '\n').encode('ascii'), cwd=ROOT).decode('ascii').splitlines()
blobs = [(sha, int(size), objects[sha]) for sha, kind, size in (s.split() for s in sizes) if kind == 'blob']
checks = {
    'private_key': re.compile(rb'-----BEGIN (?:RSA |EC |OPENSSH |DSA |ENCRYPTED )?PRIVATE KEY-----'),
    'github_token': re.compile(rb'(?<![A-Za-z0-9_])(?:gh[pousr]_[A-Za-z0-9]{30,255}|github_pat_[A-Za-z0-9_]{50,255})'),
    'cloud_access_key': re.compile(rb'(?<![A-Z0-9])(?:AKIA|ASIA)[A-Z0-9]{16}(?![A-Z0-9])'),
    'sensitive_filename': None,
}
findings, large, binaries, local_paths = [], [], [], []
binary_ext = {'.apk', '.aep', '.zip', '.7z', '.jar', '.dex', '.so', '.exe', '.dll', '.mp4', '.mp3', '.keystore', '.jks', '.p12', '.pfx'}
secret_name = re.compile(r'(^|/)(?:\.local|licenses|credentials)(/|$)|(?:private.*\.(?:pem|key)$)|\.(?:keystore|jks|p12|pfx)$', re.I)
proc = subprocess.Popen(['git', 'cat-file', '--batch'], cwd=ROOT, stdin=subprocess.PIPE, stdout=subprocess.PIPE)
try:
    for sha, size, path in blobs:
        proc.stdin.write((sha + '\n').encode('ascii')); proc.stdin.flush()
        header = proc.stdout.readline().decode('ascii').split()
        length = int(header[-1]); data = proc.stdout.read(length)
        if len(data) != length or proc.stdout.read(1) != b'\n':
            raise RuntimeError('incomplete git blob stream')
        entry = {'blob': sha, 'path': path, 'bytes': size, 'sha256': hashlib.sha256(data).hexdigest()}
        if size >= 5_000_000: large.append(entry)
        if Path(path).suffix.lower() in binary_ext or data.startswith((b'PK\x03\x04', b'\x7fELF', b'dex\n', b'MZ')):
            binaries.append(entry)
        if secret_name.search(path): findings.append(dict(entry, category='sensitive_filename'))
        for category, pattern in checks.items():
            if pattern:
                matches = list(pattern.finditer(data))
                if matches:
                    findings.append(dict(entry, category=category, count=len(matches),
                        lines=[data.count(b'\n', 0, m.start()) + 1 for m in matches[:30]]))
        # Broad identifier candidates are recorded as counts only; never disclose values.
        candidates = list(re.finditer(rb'(?<![A-Za-z0-9])[A-HJ-NPR-Z0-9]{17}(?![A-Za-z0-9])', data))
        if candidates:
            findings.append(dict(entry, category='vin_like_candidate_requires_review', count=len(candidates),
                lines=[data.count(b'\n', 0, m.start()) + 1 for m in candidates[:20]]))
        if b'C:\\Users\\' in data or b'C:/Users/' in data:
            local_paths.append({'blob': sha, 'path': path})
finally:
    proc.stdin.close(); proc.wait(timeout=10)
status = git('status', '--short', '--untracked-files=no').decode('utf-8')
report = {'capturedAt': datetime.datetime.now().astimezone().isoformat(), 'base': base, 'head': head,
    'outgoingCommits': len(commits), 'behind': int(git('rev-list', '--count', f'{head}..{base}')),
    'blobCount': len(blobs), 'blobBytes': sum(s for _, s, _ in blobs), 'findings': findings,
    'largeBlobs5MB': large, 'binaryBlobs': binaries, 'localPathMentions': local_paths,
    'workingTreeStatus': status, 'indexChanged': False, 'pushExecuted': False,
    'conclusion': 'manual_review_required' if findings or binaries or large else 'no_patterns_found_review_still_required',
    'limits': ['Pattern audit is not proof that all sensitive data is absent.',
               'Public screenshots, raw logs, licensing and intermediate commits require coordinator review.',
               'Snapshot pins a HEAD; later commits are outside this report.']}
(HERE / 'SOURCE-PUSH-AUDIT.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({k: report[k] for k in ('base', 'head', 'outgoingCommits', 'behind', 'blobCount', 'blobBytes', 'conclusion')}))
print(json.dumps({'findingCount': len(findings), 'binaryBlobs': len(binaries), 'largeBlobs': len(large)}))
