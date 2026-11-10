"""Finish static adapter/scope/provenance review without importing or executing candidate entries."""
import ast
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'
PREP = ROOT / 'patches/sr-routing-mainline-preparation-20261110'
REVIEW = ROOT / 'patches/sr-routing-mainline-preparation-independent-review-20261110'


def need(ok, message):
    if not ok:
        raise ValueError(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    with (HERE / name).open('x', encoding='utf-8', newline='\n') as output:
        json.dump(value, output, ensure_ascii=False, indent=2)
        output.write('\n')


def main():
    need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
    snapshots = []
    prep_pins = read(REVIEW / 'PREPARATION-PINS.json')['files']
    need({p.relative_to(PREP).as_posix() for p in PREP.rglob('*') if p.is_file()} == set(prep_pins), 'Preparation file set changed')
    for name, row in prep_pins.items():
        raw = (PREP / name).read_bytes()
        need(len(raw) == row['bytes'] and sha(raw) == row['sha256'], 'Preparation differs from fixed independent review')
    names = [PREP / name for name in prep_pins]
    names += [ROOT.parent / 'specs/enhancement-roadmap/spec.md', ROOT.parent / 'specs/enhancement-roadmap/map.md',
              Path('C:/Users/W/.agents/skills/code-review/SKILL.md'),
              Path('C:/Users/W/.agents/skills/app-enhance/SKILL.md'),
              Path('C:/Users/W/.agents/skills/app-enhance/references/sop.md'),
              Path('C:/Users/W/.agents/skills/app-enhance/references/smali.md')]
    for index, p in enumerate(names):
        raw = p.read_bytes()
        destination = 'supplement-inputs/' + str(index).zfill(3) + '-' + p.name
        target = HERE / destination
        target.parent.mkdir(exist_ok=True)
        with target.open('xb') as output:
            output.write(raw)
        snapshots.append({'path': str(p), 'snapshot': destination, 'bytes': len(raw), 'sha256': sha(raw)})
    scan = read(HERE / 'SCANNED-SMALI-PINS.json')
    definitions = {row['descriptor']: name for name, row in scan.items()}
    expected = read(HERE / 'EXPECTED-GENERATION.json')
    integration = read(ROOT / 'patches/sr-routing-observation-integration-manifest-20261110/INTEGRATION.json')
    closure = integration['generatedJavaClosure']['entries']
    prefixes = ('Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics',
                'Lcom/hozonauto/sr/util/SrRoutingDiagnostics',
                'Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics')
    actual_family = {x for x in definitions if any(x == p + ';' or x.startswith(p + '$') for p in prefixes)}
    wanted = {x['descriptor'] for x in closure if x['beforeSha256'] is not None}
    need(actual_family == wanted, 'Unreviewed extra family descriptor')
    received = read(ROOT / 'patches/v218-mainline-integration-20261110/RECEPTION.json')
    scope = {x['class']: dict(x) for x in received['hostVerificationScope']}
    rows = read(PREP / 'PREPARATION.json')['rows']
    by_path = {name: row['descriptor'] for name, row in scan.items()}
    for row in rows:
        if row['methods'] is None:
            continue
        owner = by_path[row['target']]
        old = scope.get(owner)
        selected = None if old and old['methods'] is None else sorted(
            set(old['methods'] if old else []) | {x['signature'] for x in row['methods']})
        scope[owner] = {'class': owner, 'path': row['target'], 'sha256': row['afterSha256'], 'methods': selected}
    for row in scope.values():
        if row['path'] in expected['generated']:
            row['sha256'] = expected['generated'][row['path']]
    for row in received['hostVerificationScope']:
        actual = scope[row['class']]
        need(actual['methods'] is None or (row['methods'] is not None and set(row['methods']) <= set(actual['methods'])), 'Cumulative ABI scope narrowed')
    pinset = read(CANDIDATE / 'PINS.json')
    old_record = read(ROOT / pinset['previousRecord']['path'])
    historical = {name.replace('\\', '/'): value for name, value in old_record['inputFilesSha256'].items()}
    main12 = 'target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity$12.smali'
    need(sha((ROOT / main12).read_bytes()) == historical[main12.removeprefix('target/decoded/')], 'New historical preimage is not historical bytes')
    wrapper = ast.parse((CANDIDATE / 'verify_combined.py').read_text('utf-8'))
    render = next(x for x in wrapper.body if isinstance(x, ast.FunctionDef) and x.name == 'render_source')
    assignments = [x for x in render.body if isinstance(x, ast.Assign) and isinstance(x.targets[0], ast.Name)]
    substitutions = ast.literal_eval(next(x.value for x in assignments if x.targets[0].id == 'changes'))
    anchors = [ast.literal_eval(x.value) for x in assignments if x.targets[0].id == 'anchor']
    extras = [ast.literal_eval(x.value) for x in assignments if x.targets[0].id == 'extra']
    watched = ast.literal_eval(next(x.value for x in assignments if x.targets[0].id == 'watched'))
    code = (ROOT / 'patches/media-next-20261108/verify_combined.py').read_text('utf-8')
    for anchor, replacement in substitutions.items():
        need(code.count(anchor) == 1, 'Adapter replacement is ambiguous')
        code = code.replace(anchor, replacement)
    need(len(anchors) == len(extras) == 2, 'Adapter shape changed')
    need(code.count(anchors[0]) == code.count(anchors[1]) == 1, 'Adapter guard anchor differs')
    code = code.replace(anchors[0], extras[0] + '\n' + anchors[0] + '\n' + watched)
    code = code.replace(anchors[1], extras[1] + '\n' + anchors[1])
    ast.parse(code, filename='independently-rendered-combined-adapter')
    need(sha(code.encode()) == 'b8ec49a42a2692c86d724ddefc75b156da364efb6b55e00e79038561d65ea32d', 'Adapter differs from fixed projection')
    with (HERE / 'COMBINED-ADAPTER.py.txt').open('x', encoding='utf-8', newline='\n') as output:
        output.write(code)
    save('SUPPLEMENT-SOURCE-PINS.json', snapshots)
    save('EXPECTED-HOST-VERIFICATION-SCOPE.json', sorted(scope.values(), key=lambda x: x['class']))
    result = {'status': 'completed_static_supplement', 'preparationFilesReverified': len(prep_pins),
              'sourceSnapshots': len(snapshots), 'relevantExistingFamilyDescriptors': len(actual_family),
              'extraRelevantFamilyDescriptors': 0, 'historicalMain12BytesMatch': True,
              'cumulativeScopeClasses': len(scope), 'inheritedScopeClasses': len(received['hostVerificationScope']),
              'cumulativeScopePreserved': True, 'completeGeneratedABIClasses': 144,
              'combinedAdapterSha256': sha(code.encode()), 'adapterASTParsed': True, 'adapterExecuted': False,
              'producerImports': False, 'productionWrites': False, 'binaryDexChecked': False}
    save('SUPPLEMENT-RESULT.json', result)
    print(json.dumps(result))


if __name__ == '__main__':
    main()
