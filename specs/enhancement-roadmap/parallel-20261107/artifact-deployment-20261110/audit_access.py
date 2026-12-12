"""Read-only remote checks. Never persist credential contents."""
import datetime
import json
import os
from pathlib import Path
import subprocess
import urllib.request

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
ENV = dict(os.environ, GIT_TERMINAL_PROMPT='0', GCM_INTERACTIVE='never')

def run(args, timeout=35):
    p = subprocess.run(args, cwd=ROOT, env=ENV, capture_output=True, text=True,
                       encoding='utf-8', errors='replace', timeout=timeout)
    return {'command': args, 'exitCode': p.returncode,
            'stdout': p.stdout.strip(), 'stderr': p.stderr.strip()}

def get(path):
    url = 'https://api.github.com/repos/pan-aaa/aep-releases' + path
    try:
        req = urllib.request.Request(url, headers={'User-Agent': 'aep-deployment-audit'})
        with urllib.request.urlopen(req, timeout=20) as r:
            body = json.load(r)
            if not path:
                body = {k: body.get(k) for k in ('full_name', 'private', 'visibility',
                        'default_branch', 'archived', 'html_url', 'pushed_at', 'permissions')}
            return {'url': url, 'status': r.status, 'body': body}
    except Exception as exc:
        return {'url': url, 'error': str(exc)}

result = {'capturedAt': datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
          'readOnly': True, 'github': [get(p) for p in ('', '/branches', '/releases')],
          'source': [run(a) for a in (
              ['git', 'rev-parse', 'HEAD'], ['git', 'branch', '--show-current'],
              ['git', 'remote', 'get-url', 'origin'],
              ['git', 'ls-remote', 'origin', 'refs/heads/main'],
              ['git', 'status', '--short', '--untracked-files=no'],
              ['git', 'diff', '--cached', '--name-only'])]}
try:
    p = subprocess.run(['git', '-c', 'credential.interactive=never', 'credential', 'fill'],
                       cwd=ROOT, env=ENV, input='protocol=https\nhost=github.com\n\n',
                       capture_output=True, text=True, timeout=15)
    fields = dict(line.split('=', 1) for line in p.stdout.splitlines() if '=' in line)
    result['credentials'] = {'lookupExitCode': p.returncode,
        'usernamePresent': bool(fields.get('username')), 'passwordPresent': bool(fields.get('password')),
        'environmentTokenPresent': any(bool(os.environ.get(k)) for k in ('GH_TOKEN', 'GITHUB_TOKEN')),
        'stderrPresent': bool(p.stderr), 'credentialsPersisted': False}
except Exception as exc:
    result['credentials'] = {'errorType': type(exc).__name__, 'credentialsPersisted': False}
(HERE / 'ACCESS-RECEIPT.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'receipt': str(HERE / 'ACCESS-RECEIPT.json'),
                  'github': result['github'][0], 'credentials': result['credentials']}, ensure_ascii=False))
