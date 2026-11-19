from pathlib import Path
import hashlib, json, shutil

P = Path(__file__).resolve().parent
R = P.parents[1]
W = R / '.work/neta-source-static-20261119'
S = W / 'candidate-source-r1/target/java'
assert not S.exists()
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
seal = json.loads((P / 'CANDIDATE.json').read_bytes())
assert seal['productionUnchanged'] and seal['newProductionHelperAbsent']
for row in seal['candidateFiles']:
    assert sha(R / row['candidate']['path']) == row['candidate']['sha256']
    if row['baseline']:
        assert sha(R / row['relative']) == row['baseline']['sha256']
    else: assert not (R / row['relative']).exists()
excluded = {'com/hozonauto/multiwindow/roadtest/RoadTestLog.java', 'com/hozonauto/multiwindow/roadtest/SrLogStore.java'}
inputs = []
for source in sorted((R / 'target/java').rglob('*.java')):
    rel = source.relative_to(R / 'target/java')
    if rel.as_posix() in excluded: continue
    copied = S / rel
    copied.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source, copied)
    assert sha(source) == sha(copied)
    inputs.append(dict(path=source.relative_to(R).as_posix(), sha256=sha(source)))
for row in seal['candidateFiles']:
    destination = S / Path(row['relative']).relative_to('target/java')
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(R / row['candidate']['path'], destination)
    assert sha(destination) == row['candidate']['sha256']
original = R / 'scripts/regenerate_features.py'
assert sha(original) == '0e342581d339d355054b6d896626c75c0d16b9f590218dd24303fdfd603ae260'
source = original.read_text(encoding='utf-8')
bindings = [
    ('sys.dont_write_bytecode = True', 'sys.dont_write_bytecode = True\nsys.path.insert(0, ' + repr(str(R / 'scripts')) + ')'),
    ('src_root = ROOT / "target/java"', 'src_root = Path(' + repr(str(S)) + ')'),
    ('tempfile.mkdtemp(prefix="feature-generation-", dir=ROOT / ".work")', 'tempfile.mkdtemp(prefix="candidate-generation-r1-", dir=Path(' + repr(str(W)) + '))'),
]
for before, after in bindings:
    assert source.count(before) == 1, before
    source = source.replace(before, after)
driver = P / 'regenerate_candidate_r1.py'
assert not driver.exists()
driver.write_text(source, encoding='utf-8', newline='\n')
report = dict(template=dict(path=original.relative_to(R).as_posix(), sha256=sha(original)),
              adapter=dict(path=driver.relative_to(R).as_posix(), sha256=sha(driver)),
              bindings=[dict(before=a, after=b) for a,b in bindings],
              assertionsChanged=False, installArgumentUsed=False, expectedInstalled=False,
              candidateSeal=dict(path=(P/'CANDIDATE.json').relative_to(R).as_posix(), sha256=sha(P/'CANDIDATE.json')),
              productionSourceInputs=inputs, sourceRoot=S.relative_to(R).as_posix(),
              boundary='Same fixed-tool generation assertions; only import/source/work bindings differ. No production installation.')
(P / 'GENERATION-ADAPTER-r1.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(driver=str(driver), productionSources=len(inputs), candidateSources=len(list(S.rglob('*.java'))), adapterSha256=sha(driver))))
