from pathlib import Path
import hashlib, json, shutil

P = Path(__file__).resolve().parent
R = P.parents[2]
S = P / 'candidate/target/java'
assert not S.exists(), 'Do not overwrite existing candidate evidence'

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p, v): p.write_text(json.dumps(v, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

excluded = {'com/hozonauto/multiwindow/roadtest/RoadTestLog.java', 'com/hozonauto/multiwindow/roadtest/SrLogStore.java'}
inputs = []
for src in sorted((R / 'target/java').rglob('*.java')):
    rel = src.relative_to(R / 'target/java')
    if rel.as_posix() in excluded: continue
    dst = S / rel
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dst)
    assert sha(src) == sha(dst)
    inputs.append(dict(path=src.relative_to(R).as_posix(), sha256=sha(src), bytes=src.stat().st_size))

watched = ['metadata/local-tools.json', 'metadata/feature-generation.json', 'scripts/regenerate_features.py',
           'scripts/regenerate_logging.py', 'scripts/release_contract.py', 'scripts/smali_static_checks.py',
           'scripts/snapshot_log_methods.py', 'scripts/verify_release.py',
           'target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java',
           'target/java/com/hozonauto/netahome/dockcard/media/LyricDocument.java']
save(P / 'INPUTS.json', dict(upstreamHead='4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f',
    sourceInputs=inputs, watchedFiles=[dict(path=p, sha256=sha(R/p), bytes=(R/p).stat().st_size) for p in watched],
    sourceRoot=S.relative_to(R).as_posix(), productionWrites=False, installed=False, unitTestsRun=False,
    fullApkBuilt=False, deviceOperations=0))
print(json.dumps(dict(sourceRoot=str(S), sources=len(inputs), inputsSha256=sha(P/'INPUTS.json'))))
