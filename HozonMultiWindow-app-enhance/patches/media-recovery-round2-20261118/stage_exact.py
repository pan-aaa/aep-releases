"""Stage the final explicit manifest and verify index bytes before a separate commit."""
from pathlib import Path
import hashlib
import json
import subprocess
P=Path(__file__).resolve().parent
R=P.parent.parent
G=R.parent
def read(p):return json.loads(p.read_bytes())
def git(*args,**kwargs):return subprocess.check_output(['git','-c','core.longpaths=true',*args],cwd=G,**kwargs)
def sha(data):return hashlib.sha256(data).hexdigest()
m=read(P/'COMMIT-PATHS.json')
assert git('rev-parse','HEAD').decode().strip()==m['sourceCommit']
assert not git('diff','--cached','--name-only','-z')
names=m['paths'];assert names==sorted(set(names))
for name in names:
    path=G/name
    assert path.resolve().is_relative_to(R.resolve()) and path.is_file(),name
git('add','-f','--pathspec-from-file=-','--pathspec-file-nul',input=b'\0'.join(n.encode('utf-8') for n in names)+b'\0')
staged={n.decode() for n in git('diff','--cached','--name-only','-z').split(b'\0') if n}
assert staged==set(names),(staged-set(names),set(names)-staged)
log=R/'docs/app-enhance-work-log.md'
append=read(P/'WORKLOG-APPEND.json')
data=log.read_bytes()
assert sha(data)==append['afterSha256'] and sha(data[:append['beforeBytes']])==append['beforeSha256']
old=git('show','HEAD:'+log.relative_to(G).as_posix())
assert data[:append['beforeBytes']].replace(b'\r\n',b'\n')==old.replace(b'\r\n',b'\n')
normalized=[]
for name in names:
    path=G/name;working=path.read_bytes();index=git('show',':'+name)
    if path==log:
        assert index==working.replace(b'\r\n',b'\n'),name
        if index!=working:normalized.append(name)
    else:assert index==working,name
git('diff','--cached','--check')
for name,row in read(R/'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles'].items():
    raw=(R/name).read_bytes();assert sha(raw)==row['sha256'] and len(raw)==row['bytes'],name
actual={n.decode() for n in git('diff','--name-only','-z').split(b'\0') if n}
preserved={(R/name).resolve().relative_to(G.resolve()).as_posix() for name in read(R/'patches/pause-boundary-mainline-20261115/PRESERVATION.json')['unrelatedFiles']}
assert actual==preserved,(actual,preserved)
print(json.dumps(dict(status='exact_manifest_staged_and_verified',paths=len(names),byteExact=len(names)-len(normalized),
    gitNormalizedWorklog=normalized,oldWorklogPrefixPreserved=True,unrelatedDirtyPreserved=3,cachedCheckExitCode=0),ensure_ascii=False))
