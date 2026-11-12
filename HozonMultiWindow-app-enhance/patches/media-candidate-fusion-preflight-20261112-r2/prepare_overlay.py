"""Prepare isolated method fusion for review; never writes production or sealed inputs."""
from pathlib import Path
import hashlib, json, re, difflib

P = Path(__file__).resolve().parent
R = P.parent.parent
O = R / 'patches/selected-observation-lifecycle-candidate-20261112-r2'
N = R / 'patches/neta-mode-favorite-adaptation-20261112'
OUT = P / 'fusion-overlay'

def sha(data):
    return hashlib.sha256(data).hexdigest()

assert sha((O / 'SEAL.json').read_bytes()) == '2333f1bccc19f973d3344e753a780d5bbbdeb16266ef87bb2011fe497040a8c7'
assert sha((N / 'SEAL.json').read_bytes()) == '4f8816fbc133f02c92bf39f8d4ec02612d81c1bf47f3178931c52c49385c87e8'
preflight = json.loads((P / 'RESULT.json').read_bytes())
patch = json.loads((N / 'integration-r2/METHOD-PATCHES.json').read_bytes())
scanner = (N / 'make_method_patches.py').read_text(encoding='utf-8')
scope = {'re': re}
exec(scanner[scanner.index('def method('):scanner.index('\nexisting=')], scope)
method = scope['method']
OUT.mkdir(exist_ok=False)
contents = {}
originals = {}
for item in patch['files']:
    rel = item['path']
    raw = (O / 'candidate/project' / rel).read_bytes()
    contents[rel] = raw.decode('utf-8')
    originals[rel] = raw
actions = []
for index, action in enumerate(patch['actions']):
    rel = action['path']
    text = contents[rel]
    kind = action['kind']
    if kind == 'insert-field-after-anchor':
        assert text.count(action['anchor']) == 1 and action['after'] not in text
        contents[rel] = text.replace(action['anchor'], action['anchor'] + '\n' + action['after'])
        actions.append({'path': rel, 'kind': kind})
        continue
    after = (N / 'integration-r2' / action['after']).read_bytes()
    assert sha(after) == action['afterSha256']
    if kind == 'replace-method':
        actual = method(text, action['header'])
        assert sha(actual.encode()) == preflight['actions'][index]['observationMethodSha256']
        before = (N / 'integration-r2' / action['before']).read_bytes()
        assert sha(before) == action['beforeSha256']
        if action['header'] == 'public static boolean handleClick(Object owner, View view)':
            # Preserve r2's holder/View gates and explicit owner transfer in full.
            anchor = '        return true;'
            assert actual.count(anchor) == 1
            branch = ('        else if (card.is(view, "dock_card_btn_loop") || card.is(view, "dock_card_btn_list")) {\n'
                      '            if (browser != null) browser.netaClick(card.is(view, "dock_card_btn_list"));\n'
                      '        }\n')
            assert branch in after.decode('utf-8').replace('\r\n', '\n')
            merged = actual.replace(anchor, branch + anchor)
        else:
            assert actual.replace('\r\n', '\n') == before.decode().replace('\r\n', '\n')
            merged = after.decode('utf-8')
        assert text.count(actual) == 1
        contents[rel] = text.replace(actual, merged)
        actions.append({'path': rel, 'kind': kind, 'actualBeforeSha256': sha(actual.encode()),
                        'mergedMethodSha256': sha(merged.encode()), 'header': action['header']})
    elif kind == 'insert-method-after-anchor':
        actual = method(text, action['anchorHeader'])
        assert sha(actual.encode()) == action['anchorSha256']
        assert action['header'] not in text and text.count(actual) == 1
        contents[rel] = text.replace(actual, actual + '\n\n' + after.decode('utf-8'))
        actions.append({'path': rel, 'kind': kind, 'header': action['header']})
    else:
        raise AssertionError(kind)

for addition in patch['additions']:
    rel = addition['path']
    data = (N / 'candidate' / rel).read_bytes()
    assert sha(data) == addition['sha256']
    assert not (O / 'candidate/project' / rel).exists()
    contents[rel] = data.decode('utf-8')

rel = patch['exporter']['path']
raw = (O / 'candidate/project' / rel).read_bytes()
originals[rel] = raw
text = raw.decode('utf-8')
for anchor, insertion in [('from pathlib import Path', '\nfrom neta_control_export import export as export_neta_control'),
                           (' follow_write(a.out,follow_rows,follow_summary)', '\n export_neta_control(a.logs,a.out)')]:
    assert text.count(anchor) == 1 and insertion.strip() not in text
    text = text.replace(anchor, anchor + insertion)
contents[rel] = text

files = []
for rel, text in contents.items():
    data = text.encode('utf-8')
    dest = OUT / rel
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes(data)
    before = originals.get(rel)
    files.append({'path': rel, 'beforeSha256': sha(before) if before is not None else None,
                  'afterSha256': sha(data), 'bytes': len(data)})
    if before is not None:
        diff = ''.join(difflib.unified_diff(before.decode().replace('\r\n', '\n').splitlines(True),
                       text.replace('\r\n', '\n').splitlines(True), fromfile='observation-r2/' + rel,
                       tofile='merged/' + rel))
        d = P / 'fusion-diffs' / (Path(rel).name + '.diff')
        d.parent.mkdir(exist_ok=True)
        d.write_text(diff, encoding='utf-8', newline='')

result = {'status': 'isolated-fusion-prepared-awaiting-validation-and-review', 'files': files,
          'actions': actions, 'productionWrites': False, 'sealedInputsChanged': False,
          'generationPerformed': False, 'independentFusionReviewPassed': False, 'runtimeVerified': False}
(P / 'FUSION-PREPARATION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'files': len(files), 'actions': len(actions), 'productionWrites': False}))
