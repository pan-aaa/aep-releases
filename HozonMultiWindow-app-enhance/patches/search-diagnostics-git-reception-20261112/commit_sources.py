"""Stage explicit V222 production delta and small audit receipts, preserving unrelated files."""
from pathlib import Path
import hashlib
import json
import subprocess

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R/'patches/search-diagnostics-mainline-20261112'
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
def git(*args):
    result = subprocess.run(['git','-c','core.longpaths=true',*args], cwd=R,
        capture_output=True, check=True)
    return result.stdout
repo = Path(git('rev-parse','--show-toplevel').decode().strip())
snapshot = json.loads((I/'PRODUCTION-SNAPSHOT.json').read_bytes())
production = sorted(snapshot['deltaFromV221'])
assert len(production) == 16
for name in production:
    assert sha(R/name) == snapshot['deltaFromV221'][name]['afterSha256'], name
paths = production + [
    '../.gitattributes',
    'docs/search-ambiguity-followup-20261112.md',
    'docs/media-v222-v214-comparison.md',
    'docs/app-enhance-work-log.md',
    '../specs/enhancement-roadmap/map.md',
    'patches/strict-app-owner-root-reception-20261112/check.py',
    'patches/strict-app-owner-root-reception-20261112/REPORT.json',
    'patches/search-candidate-diagnostics-independent-review-r2-20261112/REPORT.md',
    'patches/search-candidate-diagnostics-independent-review-r2-20261112/STANDARDS.md',
    'patches/search-candidate-diagnostics-independent-review-r2-20261112/SPEC.md',
    'patches/search-candidate-diagnostics-independent-review-r2-20261112/RESULT.json',
    'patches/search-candidate-diagnostics-independent-review-r2-20261112/MANIFEST.json',
    'patches/search-candidate-diagnostics-independent-review-r2-20261112/SEAL.json',
]
for name in ['apply_sources.py','ATTEMPTS.json','APPLICATION.json','prepare_release.py',
             'RELEASE-PREPARATION.json','prepare_validation.py','validate_production.py',
             'VALIDATOR-ORIGIN.json','verify_offline.py','OFFLINE-REPORT.json',
             'seal_integration.py','PRODUCTION-SNAPSHOT.json','MANIFEST.json','SEAL.json',
             'validation-candidate/REPORT.json']:
    paths.append('patches/search-diagnostics-mainline-20261112/'+name)
paths.append('patches/search-diagnostics-git-reception-20261112/commit_sources.py')
assert all((R/name).is_file() for name in paths)
gp='.work/feature-generation-75bf27gz/report.json'
expected = {(R/name).resolve().relative_to(repo).as_posix() for name in paths+[gp]}
existing = set(git('diff','--cached','--name-only').decode().splitlines())
assert existing <= expected, 'Unrelated staging must be preserved'
git('add','--',*paths)
git('add','-f','--',gp)
paths.append(gp)
checks=[]
normalized_docs=[]
for name in paths:
    relative=(R/name).resolve().relative_to(repo).as_posix()
    raw=git('show',':'+relative)
    working=(R/name).read_bytes()
    if raw != working:
        assert ((name.startswith('docs/') or name.startswith('../specs/')) and name.endswith('.md')) or name=='../.gitattributes', name
        assert raw == working.replace(b'\r\n',b'\n'), 'Unexpected Git content change: '+name
        normalized_docs.append(name)
    checks.append(dict(path=name,sha256=hashlib.sha256(raw).hexdigest()))
handwritten=[n for n in paths if n.endswith('.py') or n.startswith('docs/') or n.startswith('../specs/')]
git('diff','--cached','--check','--',*handwritten)
out=git('commit','-m','feat: integrate bounded lyric candidate diagnostics for V222')
print(out.decode('utf-8', errors='replace'))
receipt=dict(status='committed',commit=git('rev-parse','HEAD').decode().strip(),
    files=checks,productionStageByteExact=True,documentationEolNormalizedByGit=normalized_docs,productionReviewPending=True,
    frozen=False,fullBuildStarted=False,remotePush=False)
(P/'REPORT.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in receipt.items() if k!='files'}))
