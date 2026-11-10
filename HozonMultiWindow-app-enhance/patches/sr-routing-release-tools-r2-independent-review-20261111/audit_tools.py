"""Independent read-only audit. Writes only this new review directory; imports no candidate code."""
import ast
import hashlib
import json
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'
FIXED = '516f9f2047c62adc1c7d54db5cebf8b92d8e2203cb31cf82a5bd0ead4b8d612a'
FREEZE = '0e447f595fa4a112f18778c88685fa8ef214d17431c5977b0dadb62d2242b2ed'
PREP_REVIEW = '07dd189a4e662149021ee590cddcdd8e5a66365ef6e70d3fd108191a6a6d0ee5'
PINS = []


def need(ok, message):
    if not ok:
        raise ValueError(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(name, value):
    path = HERE / name
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('x', encoding='utf-8', newline='\n') as output:
        json.dump(value, output, ensure_ascii=False, indent=2)
        output.write('\n')


def pin(path):
    name = path.relative_to(ROOT).as_posix()
    prior = next((r for r in PINS if r['path'] == name), None)
    raw = path.read_bytes()
    if prior:
        need(prior['sha256'] == sha(raw), 'Source changed: ' + name)
        return
    destination = 'inputs/' + name
    target = HERE / destination
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open('xb') as output:
        output.write(raw)
    PINS.append({'path': name, 'snapshot': destination, 'bytes': len(raw), 'sha256': sha(raw)})


def inventory():
    result = {}
    base = ROOT / 'target/decoded'
    for p in sorted(base.rglob('*')):
        relative = p.relative_to(base)
        if p.is_file() and not set(relative.parts) & {'build', 'dist', '__pycache__'}:
            result['target/decoded/' + relative.as_posix()] = sha(p.read_bytes())
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for p in sorted((ROOT / folder).rglob(pattern)):
            result[p.relative_to(ROOT).as_posix()] = sha(p.read_bytes())
    return dict(sorted(result.items()))


def verify_payload(base, expected, exact=False):
    manifest = base / 'SHA256.json'
    need(sha(manifest.read_bytes()) == expected, 'Wrong external seal: ' + str(base))
    rows = read(manifest)['files']
    for name, row in rows.items():
        need(not Path(name).is_absolute() and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe source seal path')
        raw = (base / name).read_bytes()
        need(sha(raw) == row['sha256'] and len(raw) == row['bytes'], 'Source payload mismatch: ' + str(base / name))
    if exact:
        actual = {p.relative_to(base).as_posix() for p in base.rglob('*') if p.is_file()
                  and p.relative_to(base).as_posix() not in {'SHA256.json', 'SEAL.json'}
                  and p.relative_to(base).parts[0] != 'execution'}
        need(actual == set(rows), 'Candidate file-set drift')
    return {'path': manifest.relative_to(ROOT).as_posix(), 'sha256': expected,
            'payloadFiles': len(rows), 'payloadBytes': sum(x['bytes'] for x in rows.values())}


def declaration(raw):
    owners = re.findall(rb'(?m)^\.class[ \t]+[^\r\n]*?(L[^;\s]+;)[ \t]*\r?$', raw)
    need(len(owners) == 1, 'Ambiguous actual .class')
    return owners[0].decode('utf-8')


def methods(raw):
    result = {}
    for text in re.findall(r'(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)', raw.decode('utf-8')):
        signature = text.splitlines()[0].split()[-1]
        need(signature not in result, 'Duplicate method')
        result[signature] = text
    return result


def main():
    need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
    need(not (CANDIDATE / 'execution').exists(), 'Candidate already applied; stop this preparation audit')
    sealed = verify_payload(CANDIDATE, FIXED, exact=True)
    need((sealed['payloadFiles'], sealed['payloadBytes']) == (35, 2593520), 'Wrong candidate identity')
    for p in sorted(CANDIDATE.rglob('*')):
        if p.is_file():
            pin(p)
    pins = read(CANDIDATE / 'PINS.json')
    need(pins['baselineFreeze']['sha256'] == FREEZE, 'Wrong V218 anchor')
    need(pins['sourceSeals']['patches/sr-routing-mainline-preparation-independent-review-20261110/SHA256.json'] == PREP_REVIEW,
         'Wrong accepted preparation review')
    for name, expected in {**pins['readPins'], **pins['libraryPins'], **pins['combinedSupportPins']}.items():
        path = ROOT / name
        need(sha(path.read_bytes()) == expected, 'Pinned dependency mismatch: ' + name)
        pin(path)
    source_seals = [verify_payload((ROOT / name).parent, expected) for name, expected in pins['sourceSeals'].items()]
    freeze = read(ROOT / pins['baselineFreeze']['path'])
    baseline = read(CANDIDATE / 'baseline/INPUTS.json')
    current = inventory()
    need(current == baseline == freeze['inputs'] and len(current) == 14634, 'Baseline input set changed')
    need(sha(json.dumps(current, sort_keys=True, separators=(',', ':')).encode()) == pins['baselineInputSetSha256'], 'Input set digest mismatch')
    plan = read(CANDIDATE / 'baseline/release-plan.json')
    need(plan == read(ROOT / 'metadata/release-plan.json'), 'Plan baseline drift')
    need(plan['reviewed'] is True and plan['enhancementRevision'] == 'V2.0.18', 'Wrong starting release')
    need(plan['previousRecord'] == pins['previousRecord'] and
         pins['previousRecord']['path'] == 'out/multiwindow-05.33.33-20261106-185723972.json', 'Historical record moved')
    history = read(ROOT / pins['previousRecord']['path'])
    old = {name.replace('\\', '/'): value for name, value in history['inputFilesSha256'].items()}
    for item in plan['allowedChanges']:
        if item.get('beforeFile'):
            need(sha((ROOT / item['beforeFile']).read_bytes()) == old[item['path']] == item['beforeSha256'], 'Historical beforeFile refreshed')
    prep = ROOT / 'patches/sr-routing-mainline-preparation-20261110'
    prep_rows = read(prep / 'PREPARATION.json')['rows']
    integration = read(ROOT / 'patches/sr-routing-observation-integration-manifest-20261110/INTEGRATION.json')
    need(len(prep_rows) == 8 and {x['target'] for x in prep_rows} == {x['productionPath'] for x in integration['productionFiles']}, 'Direct target scope mismatch')
    host_rows, untouched, selected_count, helpers = [], 0, 0, 0
    for item in prep_rows:
        target = ROOT / item['target']
        need((sha(target.read_bytes()) if target.exists() else None) == item['beforeSha256'], 'Direct preimage mismatch')
        proposed = prep / 'proposed' / item['target']
        need(sha(proposed.read_bytes()) == item['afterSha256'], 'Prepared bytes drift')
        pin(proposed)
        if item['methods'] is not None:
            left, right = methods(target.read_bytes()), methods(proposed.read_bytes())
            selected = {x['signature'] for x in item['methods']}
            need(set(right) == set(left) | selected, 'Host method set drift')
            need(all(left[s] == right[s] for s in left.keys() - selected), 'Unselected method changed')
            rebuilt = target.read_bytes().decode('utf-8')
            for sig in sorted(selected):
                if sig in left:
                    need(rebuilt.count(left[sig]) == 1, 'Ambiguous method text')
                    rebuilt = rebuilt.replace(left[sig], right[sig], 1)
                else:
                    rebuilt += '\n' + right[sig]
            need(rebuilt.encode() == proposed.read_bytes(), 'Host outside-method bytes or merge order differ')
            untouched += len(left.keys() - selected)
            selected_count += len(selected & left.keys())
            helpers += len(selected - left.keys())
            host_rows.append({'path': item['target'], 'selected': len(selected & left.keys()), 'helpers': len(selected - left.keys()), 'untouched': len(left.keys() - selected)})
    need((len(host_rows), selected_count, helpers, untouched) == (4, 9, 12, 114), 'Host method boundary mismatch')
    previous_generation = read(ROOT / plan['featureGeneration']['report'])
    generated = {x['path']: x['sha256'] for x in previous_generation['generated']}
    owners = {x['path']: x['class'] for x in previous_generation['generated']}
    sources = {x['path']: x['sha256'] for x in previous_generation['sources']}
    need((len(generated), len(sources)) == (136, 35), 'Old generation count mismatch')
    closure = integration['generatedJavaClosure']['entries']
    changed, identical, new = 0, 0, set()
    for item in closure:
        p = ROOT / item['productionPath']
        need((sha(p.read_bytes()) if p.exists() else None) == item['beforeSha256'], 'Generated preimage changed')
        raw = Path(item['candidateArtifact']).read_bytes()
        need(sha(raw) == item['candidateSha256'] and len(raw) == item['candidateBytes'] and declaration(raw) == item['descriptor'], 'Candidate family drift')
        generated[item['productionPath']] = item['candidateSha256']
        owners[item['productionPath']] = item['descriptor']
        if item['beforeSha256'] is None:
            new.add(item['descriptor'])
        elif item['beforeSha256'] == item['candidateSha256']:
            identical += 1
        else:
            changed += 1
    for item in prep_rows:
        if item['target'].endswith('.java'):
            sources[item['target']] = item['afterSha256']
    need((len(generated), len(sources), len(closure), changed, identical, len(new)) == (144, 36, 21, 4, 9, 8), 'Complete expected closure differs')
    definitions, scan = {}, {}
    for base in sorted((ROOT / 'target/decoded').glob('smali*')):
        if not base.is_dir():
            continue
        for p in sorted(base.rglob('*.smali')):
            raw = p.read_bytes()
            owner = declaration(raw)
            need(owner not in definitions, 'Cross-root duplicate descriptor: ' + owner)
            name = p.relative_to(ROOT).as_posix()
            definitions[owner] = name
            scan[name] = {'sha256': sha(raw), 'descriptor': owner}
    for name, owner in owners.items():
        need(definitions.get(owner) == (None if owner in new else name), 'Generated descriptor/absence drift')
    cfg = read(ROOT / 'metadata/feature-generation.json')
    need(len(cfg['preservedHostClasses']) == 81, 'Wrong OEM preservation count')
    for item in cfg['preservedHostClasses']:
        need(definitions.get(item['class']) == item['path'] and sha((ROOT / item['path']).read_bytes()) == item['sha256'], 'OEM host changed')
        need(item['class'] not in owners.values(), 'Generated class marked as OEM')
    trees = {}
    for p in sorted(CANDIDATE.rglob('*.py')):
        trees[p.relative_to(CANDIDATE).as_posix()] = ast.parse(p.read_text('utf-8'), filename=str(p))
    import symtable
    final_text = (CANDIDATE / 'finalize_production.py').read_text('utf-8')
    table = symtable.symtable(final_text, str(CANDIDATE / 'finalize_production.py'), 'exec')
    main_table = next(x for x in table.get_children() if x.get_name() == 'main')
    symbol = main_table.lookup('relative')
    need(symbol.is_local() and symbol.is_assigned() and symbol.is_referenced(), 'Finding local scope changed')
    need(not symbol.is_parameter() and not symbol.is_imported() and not symbol.is_global(), 'Finding binding differs')
    main_tree = next(x for x in trees['finalize_production.py'].body if isinstance(x, ast.FunctionDef) and x.name == 'main')
    calls = sorted(x.lineno for x in ast.walk(main_tree) if isinstance(x, ast.Call) and isinstance(x.func, ast.Name) and x.func.id == 'relative')
    stores = sorted(x.lineno for x in ast.walk(main_tree) if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store) and x.id == 'relative')
    need(calls == [24] and stores == [53], 'Finding source lines changed')
    need(all(x.lineno >= calls[0] for x in ast.walk(main_tree) if isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store) and x.id == 'relative'), 'Earlier local binding exists')
    save('LOCAL-SCOPE-PROOF.json', {'file': 'finalize_production.py', 'sha256': sha(final_text.encode()),
         'function': 'main', 'symbol': 'relative', 'isLocal': symbol.is_local(), 'isAssigned': symbol.is_assigned(),
         'isReferenced': symbol.is_referenced(), 'isParameter': symbol.is_parameter(), 'isImportedInFunction': symbol.is_imported(),
         'isGlobal': symbol.is_global(), 'callLines': calls, 'localStoreLines': stores,
         'expectedErrorAtCall': 'UnboundLocalError', 'candidateExecuted': False,
         'proofMode': 'AST_and_Python_symbol_table_only'})
    need(inventory() == current, 'Production drift during independent audit')
    verify_payload(CANDIDATE, FIXED, exact=True)
    for item in PINS:
        need(sha((ROOT / item['path']).read_bytes()) == item['sha256'], 'Pinned source drift after audit')
    save('SOURCE-PINS.json', PINS)
    save('SCANNED-SMALI-PINS.json', scan)
    save('BASELINE-INPUTS.json', current)
    save('EXPECTED-GENERATION.json', {'sources': sources, 'generated': generated, 'descriptors': owners})
    save('HOST-BOUNDARY.json', host_rows)
    result = {'status': 'completed_read_only_audit_changes_required', 'candidate': sealed,
              'sourceSeals': source_seals, 'baselineInputs': len(current), 'baselineFreezeSha256': FREEZE,
              'baselineInputSetSha256': pins['baselineInputSetSha256'], 'directTargets': len(prep_rows),
              'selectedHostMethods': selected_count, 'addedHelpers': helpers, 'untouchedHostMethods': untouched,
              'expectedFeatureClasses': len(generated), 'expectedFeatureSources': len(sources),
              'sourceSmaliFilesScanned': len(scan), 'allActualSourceDescriptorsUnique': True,
              'existingGeneratedDescriptors': 136, 'newDescriptorsAbsent': len(new), 'protectedOemHosts': 81,
              'candidatePythonASTs': len(trees), 'sourceSnapshots': len(PINS), 'blockingFindings': 1,
              'evidenceMode': 'static_read_only_no_production_entry_execution',
              'candidateExecuted': False, 'binaryDexChecked': False, 'productionApplied': False,
              'generationPerformed': False, 'compilationPerformed': False, 'unitTestsRun': False,
              'gitExecuted': False, 'deviceOperations': False, 'releaseApproved': False,
              'runtimeVerified': False, 'srRecoveryProven': False, 'realPositiveSamples': 0}
    save('AUDIT-RESULT.json', result)
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    main()
