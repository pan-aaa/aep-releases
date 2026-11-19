from pathlib import Path
import difflib, hashlib, json

P = Path(__file__).resolve().parent
R = P.parents[2]
Q = P / 'configuration-r2'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p, value):
    assert not p.exists()
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert not Q.exists(), 'Keep all earlier configuration evidence'
Q.mkdir()
cfg = R / 'metadata/feature-generation.json'
inputs = json.loads((P / 'INPUTS.json').read_bytes())
seal = json.loads((P / 'SOURCE-SEAL.json').read_bytes())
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
    a, b = ('"' + old + '"').encode('ascii'), ('"' + subset[0]['after'] + '"').encode('ascii')
    assert after.count(a) == len(subset)
    after = after.replace(a, b)
assert json.loads(after) == parsed
reverse = after
for new in {x['after'] for x in changes}:
    subset = [x for x in changes if x['after'] == new]
    assert len({x['before'] for x in subset}) == 1
    reverse = reverse.replace(('"' + new + '"').encode('ascii'), ('"' + subset[0]['before'] + '"').encode('ascii'))
assert reverse == before and len(after) == len(before)
assert after.count(b'\r\n') == before.count(b'\r\n') and after.count(b'\n') == before.count(b'\n')
dest = Q / 'candidate/metadata/feature-generation.json'
dest.parent.mkdir(parents=True)
dest.write_bytes(after)
diff = ''.join(difflib.unified_diff(before.decode('utf-8').splitlines(True), after.decode('utf-8').splitlines(True),
               fromfile='metadata/feature-generation.json', tofile=dest.relative_to(R).as_posix()))
(Q / 'CONFIGURATION.diff').write_bytes(diff.encode('utf-8'))
old_names = ['candidate/metadata/feature-generation.json', 'CONFIGURATION-BINDING.json', 'CONFIGURATION.diff', 'prepare_configuration.py']
out = dict(revision='configuration-r2', productionConfiguration=dict(path='metadata/feature-generation.json', sha256=sha(cfg)),
    candidateConfiguration=dict(path=dest.relative_to(R).as_posix(), sha256=sha(dest)), changes=changes, changedValues=4,
    allOtherBytesRetained=True, replacementReversalByteEqual=True, productionBytes=len(before), candidateBytes=len(after),
    productionCrlfCount=before.count(b'\r\n'), candidateCrlfCount=after.count(b'\r\n'),
    compileOnlyStubBytesChanged=False, methodOrFieldListsChanged=False, generatorGuardsChanged=False,
    isolatedGeneration='Uses the unchanged production configuration and actual old host stub/preserved contracts. Candidate host classes are separately selected in the actual SDK/host ABI union and strict API28 locals readback. Root must apply these exact four hash bindings with the three host files before formal generation.',
    sourceSealSha256=sha(P / 'SOURCE-SEAL.json'), diffSha256=sha(Q / 'CONFIGURATION.diff'), productionWrites=False,
    supersedes='Earlier configuration candidate preserves four JSON value changes but converts CRLF to LF. Its allOtherBytesRetained claim is invalid. All earlier artifacts remain untouched.',
    preservedEarlierArtifacts=[dict(path=(P / name).relative_to(R).as_posix(), sha256=sha(P / name)) for name in old_names])
save(Q / 'CONFIGURATION-BINDING.json', out)
print(json.dumps(dict(configurationSha256=sha(dest), bindingSha256=sha(Q / 'CONFIGURATION-BINDING.json'), diffSha256=sha(Q / 'CONFIGURATION.diff'), bytes=len(after), crlf=after.count(b'\r\n'))))
