"""Inspect all classes with exact, frozen field/method additions, removals and execution deltas."""
import ast
import re
from common import *

value = contract()
applied = application(value)
config = read(R / 'metadata/local-tools.json')
sys.path.insert(0, str(R / 'scripts'))
sys.path.insert(0, str(R / config['toolRoot'] / 'scripts'))
from aep_runtime import canonical_smali
from release_contract import outside_methods
from snapshot_log_methods import parse_methods

old_path = R / applied['beforeGeneration']['path']
assert sha(old_path) == applied['beforeGeneration']['sha256']
old = read(old_path)
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
new_path = R / execution['report']
assert execution['exitCode'] == 0 and execution['productionGeneratorExecutions'] == 1 and sha(new_path) == execution['sha256']
new = read(new_path)
assert new['status'] == 'passed' and new['installed'] and new['inputsUnchanged'] and not new['stubInDex']
left_sources = {row['path']: row['sha256'] for row in old['sources']}
right_sources = {row['path']: row['sha256'] for row in new['sources']}
assert left_sources.keys() == right_sources.keys() and len(right_sources) == 48
changed_sources = {name for name in left_sources if left_sources[name] != right_sources[name]}
assert changed_sources == {name for name in FILES if name.endswith('.java')}
assert all(right_sources[name] == applied['sources'][name] for name in changed_sources)
assert old['generatorScripts'] == new['generatorScripts'] and old['configuration'] == new['configuration']
left = {row['class']: row for row in old['generated']}
right = {row['class']: row for row in new['generated']}
assert left.keys() == right.keys() and len(right) == 209
canonical_source = R / 'scripts/verify_release.py'
tree = ast.parse(canonical_source.read_bytes())
nodes = [n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name in ['canonical_class', 'normalized']
         or isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in n.targets)]
assert len(nodes) == 4
namespace = dict(re=re, parse_methods=parse_methods, outside_methods=outside_methods,
                 _historical_normalized=lambda text, sig: (canonical_smali(text), None))
exec(compile(ast.Module(body=nodes, type_ignores=[]), str(canonical_source), 'exec'), namespace)
canonical = lambda data: namespace['canonical_class'](data, namespace['normalized'], canonical_smali)
rows = []
semantic = []
for owner in sorted(right):
    previous, current = R / left[owner]['generatedPath'], R / right[owner]['path']
    assert sha(previous) == left[owner]['sha256'] and sha(current) == right[owner]['sha256'], owner
    before, after = canonical(previous.read_bytes()), canonical(current.read_bytes())
    assert before[0] == after[0] and before[1][0] == after[1][0], ('Class contract changed', owner)
    bf, af = before[1][1], after[1][1]
    field_added, field_removed = sorted(af.keys() - bf.keys()), sorted(bf.keys() - af.keys())
    field_changed = sorted(key for key in bf.keys() & af.keys() if bf[key] != af[key])
    bm, am = before[2], after[2]
    method_added, method_removed = sorted(am.keys() - bm.keys()), sorted(bm.keys() - am.keys())
    method_changed = sorted(key for key in bm.keys() & am.keys() if bm[key] != am[key])
    actual = dict(addedFields={key: list(af[key]) for key in field_added}, removedFields=field_removed,
                  changedFields={key: dict(before=list(bf[key]), after=list(af[key])) for key in field_changed},
                  addedMethods=method_added, removedMethods=method_removed, changedMethods=method_changed)
    expected = value['classContracts'].get(owner, dict(addedFields={}, removedFields=[], changedFields={},
        addedMethods=[], removedMethods=[], changedMethods=[]))
    assert actual == expected, (owner, actual, expected)
    if any(actual.values()):
        semantic.append(owner)
    if left[owner]['sha256'] != right[owner]['sha256']:
        rows.append(dict(className=owner, path=right[owner]['path'], beforeSha256=left[owner]['sha256'],
            afterSha256=right[owner]['sha256'], **actual))
assert set(semantic) == value['classContracts'].keys()
receipt = dict(status='exact_c01_c02_generated_contract_verified', sources=48, generatedClasses=209,
    sourceFilesChanged=sorted(changed_sources), addedClasses=[], removedClasses=[],
    rawChangedClasses=len(rows), executableChangedClasses=len(semantic), classes=rows,
    beforeGeneration=applied['beforeGeneration'], generation=execution['report'], generationSha256=execution['sha256'],
    canonicalSourceSha256=sha(canonical_source), contractSha256=sha(P / 'CONTRACT.json'), classSetsEqual=True)
save(P / 'GENERATED-DELTAS.json', receipt)
print(json.dumps(receipt, ensure_ascii=False))
