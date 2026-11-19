from pathlib import Path
import difflib, hashlib, json, shutil

P = Path(__file__).resolve().parent
R = P.parents[2]
A = P.parent / 'author/configuration-r2'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
prior = A / 'CONFIGURATION-BINDING.json'
assert sha(prior) == 'a348c45f231431fde7c083d9029d11e6deaf9c5f9ff9cd9dd77845dc83da5252'
fixed = json.loads(prior.read_bytes())
before = R / fixed['productionConfiguration']['path']
source = R / fixed['candidateConfiguration']['path']
assert sha(before) == fixed['productionConfiguration']['sha256'] and sha(source) == fixed['candidateConfiguration']['sha256']
expected = before.read_bytes()
for old in {x['before'] for x in fixed['changes']}:
    subset = [x for x in fixed['changes'] if x['before'] == old]
    assert len({x['after'] for x in subset}) == 1
    a, b = ('"' + old + '"').encode(), ('"' + subset[0]['after'] + '"').encode()
    assert expected.count(a) == len(subset)
    expected = expected.replace(a, b)
assert source.read_bytes() == expected
dest = P / 'candidate/metadata/feature-generation.json'
assert not dest.exists() and not (P / 'CONFIGURATION-BINDING.json').exists()
dest.parent.mkdir(parents=True, exist_ok=True)
shutil.copyfile(source, dest)
diff = ''.join(difflib.unified_diff(before.read_bytes().decode().splitlines(True), expected.decode().splitlines(True),
               fromfile='metadata/feature-generation.json', tofile=dest.relative_to(R).as_posix()))
(P / 'CONFIGURATION.diff').write_bytes(diff.encode())
fixed.update(revision='author-r2 source binding; exact configuration-r2 bytes reused',
    previousCorrectBinding=dict(path=prior.relative_to(R).as_posix(), sha256=sha(prior)),
    candidateConfiguration=dict(path=dest.relative_to(R).as_posix(), sha256=sha(dest)),
    sourceSealSha256=sha(P / 'SOURCE-SEAL.json'), diffSha256=sha(P / 'CONFIGURATION.diff'))
(P / 'CONFIGURATION-BINDING.json').write_text(json.dumps(fixed, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(configurationSha256=sha(dest), bindingSha256=sha(P / 'CONFIGURATION-BINDING.json'), diffSha256=sha(P / 'CONFIGURATION.diff'))))
