"""Match every production class to the fixed candidate and describe every semantic delta."""
from pathlib import Path
import ast
import hashlib
import json
import re
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
sys.path.insert(0, str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support'))
from snapshot_log_methods import parse_methods
from release_contract import outside_methods
from aep_runtime import canonical_smali


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path))


assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
execution = read(P / 'PRODUCTION-GENERATION-R2-EXECUTION.json')
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1
gp = R / execution['report']
assert sha(gp) == execution['sha256']
production = read(gp)
candidate_path = R / '.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs/report.json'
assert sha(candidate_path) == 'd429cf896137ab711a8be88350a274bd44b84a3f27652e7cac5da89d8d71b839'
candidate = read(candidate_path)
baseline = read(P / 'BASELINE.json')['previousGeneration']
old_path = R / baseline['report']
assert sha(old_path) == baseline['sha256']
old = read(old_path)
assert production['status'] == candidate['status'] == 'passed'
assert production['installed'] is True and candidate['installed'] is False
for report in [production, candidate, old]:
    assert report['inputsUnchanged'] and not report['stubInDex']
    assert all(row['exitCode'] == 0 for row in report['commands'])
    assert not report['closure']['unresolvedClasses'] and not report['staticChecks']['errors']
    for row in report['generated']:
        assert sha(R / row['generatedPath']) == row['sha256']
assert len(production['sources']) == len(candidate['sources']) == 49 and len(old['sources']) == 48
candidate_sources = {'target/java/' + row['path'].split('/target/java/', 1)[1]: row['sha256']
                     for row in candidate['sources']}
assert {row['path']: row['sha256'] for row in production['sources']} == candidate_sources
assert all(sha(R / path) == digest for path, digest in candidate_sources.items())
current = {row['class']: row for row in production['generated']}
isolated = {row['class']: row for row in candidate['generated']}
previous = {row['class']: row for row in old['generated']}
assert len(current) == len(isolated) == 211 and len(previous) == 209
assert current.keys() == isolated.keys()
assert all(row['sha256'] == isolated[owner]['sha256'] == sha(R / row['path'])
           for owner, row in current.items()), 'Production differs from independently compiled candidate'
added = current.keys() - previous.keys()
assert added == {'Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;',
                 'Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;'}
assert not previous.keys() - current.keys()
canonical_source = R / 'scripts/verify_release.py'
nodes = [node for node in ast.parse(canonical_source.read_bytes()).body
         if isinstance(node, ast.FunctionDef) and node.name in ['canonical_class', 'normalized']
         or isinstance(node, ast.Assign) and any(isinstance(target, ast.Name)
             and target.id in ['_const4_literal', '_const16_literal'] for target in node.targets)]
assert len(nodes) == 4
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=lambda text, signature: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)


def canonical(path):
    return namespace['canonical_class'](path.read_bytes(), namespace['normalized'], canonical_smali)


families = ['Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics',
            'Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession',
            'Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities']
rows = []
for owner in sorted(current):
    row = current[owner]
    if owner in added:
        after = canonical(R / row['generatedPath'])
        rows.append(dict(owner=owner, path=row['path'], beforeSha256=None, afterSha256=row['sha256'],
                         semanticChanged=True, new=True, methodsAdded=sorted(after[2]),
                         fieldsAdded=sorted(after[1][1])))
        continue
    before_row = previous[owner]
    if row['sha256'] == before_row['sha256']:
        continue
    before = canonical(R / before_row['generatedPath'])
    after = canonical(R / row['generatedPath'])
    changed = before != after
    if changed:
        assert any(owner == family + ';' or owner.startswith(family + '$') for family in families), owner
    before_methods, after_methods = before[2], after[2]
    before_fields, after_fields = before[1][1], after[1][1]
    rows.append(dict(owner=owner, path=row['path'], beforeSha256=before_row['sha256'],
        afterSha256=row['sha256'], semanticChanged=changed, new=False,
        methodsAdded=sorted(after_methods.keys() - before_methods.keys()),
        methodsRemoved=sorted(before_methods.keys() - after_methods.keys()),
        methodsChanged=sorted(key for key in before_methods.keys() & after_methods.keys()
                              if before_methods[key] != after_methods[key]),
        fieldsAdded=sorted(after_fields.keys() - before_fields.keys()),
        fieldsRemoved=sorted(before_fields.keys() - after_fields.keys()),
        fieldsChanged=sorted(key for key in before_fields.keys() & after_fields.keys()
                             if before_fields[key] != after_fields[key]),
        otherClassRowsChanged=before[1][0] != after[1][0]))
result = dict(status='every_production_class_matches_fixed_candidate',
    productionGeneration=pin(gp), candidateGeneration=pin(candidate_path), previousGeneration=pin(old_path),
    canonicalSource=pin(canonical_source), sources=49, generatedClasses=211,
    addedClasses=sorted(added), removedClasses=[], rawChangedClasses=len(rows),
    semanticChangedClasses=sum(row['semanticChanged'] for row in rows), classes=rows,
    runtimeVerified=False, fullApkBuilt=False, unitTestsRun=False, deviceOperations=0)
with (P / 'GENERATED-DELTAS.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(result, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps({key: result[key] for key in ['status', 'sources', 'generatedClasses',
                                            'rawChangedClasses', 'semanticChangedClasses']}))
