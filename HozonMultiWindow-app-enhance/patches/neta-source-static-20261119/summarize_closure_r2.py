from pathlib import Path
import hashlib, json, sys

sys.dont_write_bytecode = True
P = Path(__file__).resolve().parent
R = P.parents[1]
sys.path.insert(0, str(R / 'scripts'))
from smali_static_checks import definition
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
gp = (R / sys.argv[1]).resolve()
assert gp.is_relative_to(R / '.work/neta-source-static-20261119')
generation = json.loads(gp.read_bytes())
assert generation['status'] == 'passed' and generation['installed'] is False
assert generation['inputsUnchanged'] and generation['stubInDex'] is False
work = R / generation['work']
rows = []
for item in generation['generated']:
    generated = R / item['generatedPath']
    assert sha(generated) == item['sha256']
    parsed = definition(generated.read_bytes())
    assert parsed['owner'] == item['class']
    existing = R / item['path']
    previous = sha(existing) if existing.exists() else None
    class_file = work / 'classes' / (item['class'][1:-1] + '.class')
    rows.append(dict(owner=item['class'], generatedPath=item['generatedPath'], bytes=generated.stat().st_size,
                     sha256=item['sha256'], productionPath=item['path'], productionSha256=previous,
                     new=previous is None, changed=previous != item['sha256'],
                     classFile=dict(path=class_file.relative_to(R).as_posix(), sha256=sha(class_file)) if class_file.exists() else None,
                     methods=sorted(parsed['methods']), fields=sorted(parsed['fields'])))
assert {row['owner'] for row in rows} == set(generation['dexClasses'])
report = dict(schema='candidate-class-closure-v1', revision='r2', sourceGeneration=dict(path=gp.relative_to(R).as_posix(), sha256=sha(gp)),
              candidateSources=len(generation['sources']), classes=len(rows), changedClasses=sum(row['changed'] for row in rows),
              newClasses=sum(row['new'] for row in rows), unchangedClasses=sum(not row['changed'] for row in rows),
              classHashesAreRawSmali=True, familyAllowlisting=False, installed=False, productionWrites=False,
              classInputs=generation['classInputs'], dex=generation['dex'], closure=generation['closure'], classesByOwner=rows)
out = P / 'CLASS-CLOSURE-r2.json'
assert not out.exists()
out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(path=out.relative_to(R).as_posix(), bytes=out.stat().st_size, sha256=sha(out), classes=len(rows), changed=report['changedClasses'], new=report['newClasses'])))
