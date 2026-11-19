from pathlib import Path
import hashlib, json, sys

P = Path(__file__).resolve().parent
R = P.parents[1]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
gp = (R / sys.argv[1]).resolve()
assert gp.is_relative_to(R / '.work/neta-source-static-20261119')
generation = json.loads(gp.read_bytes())
assert generation['status'] == 'passed' and generation['installed'] is False
assert generation['inputsUnchanged'] and generation['stubInDex'] is False
assert all((R / row['path']).is_relative_to(R / '.work/neta-source-static-20261119/candidate-source-r2/target/java') for row in generation['sources'])
assert all(sha(R / row['path']) == row['sha256'] for row in generation['sources'])
original = R / 'patches/strict-app-owner-mainline-20261112/validate_production.py'
assert sha(original) == 'b122ca2c551d30a6da35022bed962beff722b4d1c1fe938b5d9288ba35257c60'
source = original.read_text(encoding='utf-8')
bindings = [
    ("revision=1;W=P/'validation-candidate'\nwhile W.exists():revision+=1;W=P/('validation-candidate-r'+str(revision))", "W=R/'.work/neta-source-static-20261119/validation-r2'\nassert not W.exists(),'Do not overwrite prior candidate evidence'"),
    ("gp=R/'.work/feature-generation-7ou7p3ud/report.json'", 'gp=R/' + repr(gp.relative_to(R).as_posix())),
    ("assert sha(gp)=='5a2e080fb0981c21d522a8dd4616cb8f6dff9ce8270d4d265416274b6afe39fd'", 'assert sha(gp)==' + repr(sha(gp))),
    ("assert generation['status']=='passed' and generation['installed']", "assert generation['status']=='passed' and generation['installed'] is False"),
    ("report=dict(status='running',", "report=dict(candidateNotInstalled=True,sourceBinding='isolated r2 source closure; production host read-only',status='running',"),
]
for before, after in bindings:
    assert source.count(before) == 1, before
    source = source.replace(before, after)
driver = P / 'validate_candidate_r2.py'
assert not driver.exists()
driver.write_text(source, encoding='utf-8', newline='\n')
manifest = dict(template=dict(path=original.relative_to(R).as_posix(), sha256=sha(original), unchanged=True),
                adapter=dict(path=driver.relative_to(R).as_posix(), sha256=sha(driver)),
                bindings=[dict(before=a, after=b) for a,b in bindings],
                sourceGeneration=dict(path=gp.relative_to(R).as_posix(), sha256=sha(gp), installed=False),
                installedAssertion='Candidate-only assertion explicitly requires installed is False; original production template and its installed=True assertion remain untouched. Root will use original production assertion after real integration/generation.',
                sourcePathAssertion='Original all(sha(R/row[path])==row[sha256]) retained exactly, with report paths bound to immutable isolated 49-source r2 closure. Driver precheck requires every source under that candidate root.',
                retainedChecks=['fixed Python and tool hashes', 'all source/configuration hashes', 'actual production host definitions and unchanged final hashes', 'actual SDK full member ABI and inherited resolution', 'parameter-word checks', 'exact original strict literal normalizer', 'selected union API28 assembly', 'register/locals readback and exact canonical comparison'],
                productionWrites=False, fullApkBuilt=False, unitTestsRun=False, runtimeVerified=False)
(P / 'VALIDATION-ADAPTER-r2.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(driver=str(driver), sha256=sha(driver), generationSha256=sha(gp))))
