"""Compare every regenerated class with the pinned prior generation, preserving executable content."""
from pathlib import Path
import ast
import hashlib
import json
import re
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
sys.path.insert(0, str(R / 'scripts'))
config = json.loads((R / 'metadata/local-tools.json').read_bytes())
sys.path.insert(0, str(R / config['toolRoot'] / 'scripts'))
from aep_runtime import canonical_smali
from release_contract import outside_methods
from snapshot_log_methods import parse_methods


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


application = read(P / 'APPLICATION.json')
old_path = R / application['beforeGeneration']['path']
assert sha(old_path) == application['beforeGeneration']['sha256']
old = read(old_path)
execution = read(P / 'PRODUCTION-GENERATION-EXECUTION.json')
new_path = R / execution['report']
assert execution['exitCode'] == 0 and sha(new_path) == execution['sha256']
new = read(new_path)
assert new['status'] == 'passed' and new['installed'] and new['inputsUnchanged'] and not new['stubInDex']
old_sources = {row['path']: row['sha256'] for row in old['sources']}
new_sources = {row['path']: row['sha256'] for row in new['sources']}
assert old_sources.keys() == new_sources.keys() and len(new_sources) == 48
assert {p for p in old_sources if old_sources[p] != new_sources[p]} == {application['source']['path']}
assert new_sources[application['source']['path']] == application['source']['sha256']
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
    previous = R / left[owner]['generatedPath']
    current = R / right[owner]['path']
    assert sha(previous) == left[owner]['sha256'] and sha(current) == right[owner]['sha256'], owner
    if left[owner]['sha256'] == right[owner]['sha256']:
        continue
    before, after = canonical(previous.read_bytes()), canonical(current.read_bytes())
    assert before[:2] == after[:2], ('Class or field contract changed', owner)
    assert before[2].keys() == after[2].keys(), ('Method set changed', owner)
    methods = [key for key in before[2] if before[2][key] != after[2][key]]
    if methods:
        semantic.append(owner)
        assert owner == 'Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;' and set(methods) == {
            'members(Landroid/content/Context;)Ljava/util/LinkedHashSet;',
            'membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V'}, methods
    rows.append(dict(className=owner, path=right[owner]['path'], beforeSha256=left[owner]['sha256'],
                     afterSha256=right[owner]['sha256'], executableMethodsChanged=methods))
assert semantic == ['Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;']
receipt = dict(status='only_saved_membership_execution_changed', sources=len(new_sources), generatedClasses=len(right),
    rawChangedClasses=len(rows), executableChangedClasses=len(semantic), classes=rows,
    beforeGeneration=application['beforeGeneration'], generation=execution['report'],
    generationSha256=execution['sha256'], canonicalSourceSha256=sha(canonical_source),
    classSetsEqual=True, classAndFieldContractsEqual=True, methodSetsEqual=True)
with (P / 'GENERATED-DELTAS.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
print(json.dumps(receipt, ensure_ascii=False))
