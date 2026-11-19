from pathlib import Path
import difflib, hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[2]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
cfg = R / 'metadata/feature-generation.json'
seal = json.loads((P / 'SOURCE-SEAL.json').read_bytes())
inputs = json.loads((P / 'INPUTS.json').read_bytes())
fixed = next(x for x in inputs['watchedFiles'] if x['path'] == 'metadata/feature-generation.json')
assert sha(cfg) == fixed['sha256']
before = cfg.read_bytes()
parsed = json.loads(before)
rows = {x['productionPath']: x for x in seal['changedFiles'] if x['productionPath'].endswith('.smali')}
assert len(rows) == 3
changes = []
for index, item in enumerate(parsed['preservedHostClasses']):
    if item['path'] in rows:
        row = rows[item['path']]
        assert item['sha256'] == row['baselineSha256']
        changes.append(dict(jsonPath=f'preservedHostClasses[{index}].sha256', path=item['path'], before=item['sha256'], after=row['candidateSha256']))
        item['sha256'] = row['candidateSha256']
for index, item in enumerate(parsed['compileOnlyStubs']):
    if item['hostPath'] in rows:
        row = rows[item['hostPath']]
        assert item['hostSha256'] == row['baselineSha256']
        changes.append(dict(jsonPath=f'compileOnlyStubs[{index}].hostSha256', path=item['hostPath'], before=item['hostSha256'], after=row['candidateSha256']))
        item['hostSha256'] = row['candidateSha256']
assert len(changes) == 4 and sum(x['jsonPath'].startswith('preservedHostClasses') for x in changes) == 3
after = before
for old in {x['before'] for x in changes}:
    subset = [x for x in changes if x['before'] == old]
    assert len({x['after'] for x in subset}) == 1
    a, b = ('"' + old + '"').encode(), ('"' + subset[0]['after'] + '"').encode()
    assert after.count(a) == len(subset)
    after = after.replace(a, b)
assert json.loads(after) == parsed
reverse = after
for new in {x['after'] for x in changes}:
    subset = [x for x in changes if x['after'] == new]
    assert len({x['before'] for x in subset}) == 1
    reverse = reverse.replace(('"' + new + '"').encode(), ('"' + subset[0]['before'] + '"').encode())
assert reverse == before and len(after) == len(before)
assert after.count(b'\r\n') == before.count(b'\r\n') and after.count(b'\n') == before.count(b'\n')
dest = P / 'candidate/metadata/feature-generation.json'
assert not dest.exists() and not (P / 'CONFIGURATION-BINDING.json').exists()
dest.parent.mkdir(parents=True, exist_ok=True)
dest.write_bytes(after)
diff = ''.join(difflib.unified_diff(before.decode().splitlines(True), after.decode().splitlines(True),
               fromfile='metadata/feature-generation.json', tofile=dest.relative_to(R).as_posix()))
(P / 'CONFIGURATION.diff').write_bytes(diff.encode())
out = dict(revision='author-r3 source and same-PC host label binding',
    productionConfiguration=dict(path='metadata/feature-generation.json', sha256=sha(cfg)),
    candidateConfiguration=dict(path=dest.relative_to(R).as_posix(), sha256=sha(dest)), changes=changes, changedValues=4,
    allOtherBytesRetained=True, replacementReversalByteEqual=True, productionBytes=len(before), candidateBytes=len(after),
    productionCrlfCount=before.count(b'\r\n'), candidateCrlfCount=after.count(b'\r\n'), compileOnlyStubBytesChanged=False,
    methodOrFieldListsChanged=False, generatorGuardsChanged=False, sourceSealSha256=sha(P / 'SOURCE-SEAL.json'),
    isolatedGeneration='Uses unchanged production configuration and actual old host stub/preserved contracts; modified actual host classes are separately selected in actual SDK/host ABI union and strict API28 locals readback. Root must apply these exact four hash bindings with the three host files before formal generation.',
    diffSha256=sha(P / 'CONFIGURATION.diff'), productionWrites=False,
    previousSourceBinding=dict(path=(P.parent / 'author-r2/CONFIGURATION-BINDING.json').relative_to(R).as_posix(), sha256=sha(P.parent / 'author-r2/CONFIGURATION-BINDING.json')))
(P / 'CONFIGURATION-BINDING.json').write_text(json.dumps(out, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(configurationSha256=sha(dest), bindingSha256=sha(P / 'CONFIGURATION-BINDING.json'), diffSha256=sha(P / 'CONFIGURATION.diff'), bytes=len(after), crlf=after.count(b'\r\n'))))
