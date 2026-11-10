"""Independent r3 full-tool delta, name resolution and report-chain review; no producer import."""
import ast
import builtins
import difflib
import hashlib
import json
import symtable
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r3-20261111'
PRIOR = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'
R1 = ROOT / 'patches/sr-routing-release-tools-preparation-20261111'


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
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def source_shape(tree):
    return {fn.name: {'line': fn.lineno, 'endLine': fn.end_lineno,
                     'calls': sorted({ast.unparse(x.func) for x in ast.walk(fn) if isinstance(x, ast.Call)})}
            for fn in tree.body if isinstance(fn, ast.FunctionDef)}


def symbol_check(source, name, injected=()):
    table = symtable.symtable(source, name, 'exec')
    globals_defined = {x.get_name() for x in table.get_symbols()
                       if x.is_imported() or x.is_assigned() or x.is_namespace()}
    imports = {x.get_name() for x in table.get_symbols() if x.is_imported()}
    known = globals_defined | set(dir(builtins)) | set(injected) | {
        '__file__', '__name__', '__doc__', '__package__', '__spec__', '__builtins__'}
    scopes, collisions, missing = [], [], []

    def visit(scope, parent):
        scope_name = parent + '/' + scope.get_name()
        symbols = []
        for x in sorted(scope.get_symbols(), key=lambda v: v.get_name()):
            symbols.append({'name': x.get_name(), 'local': x.is_local(), 'global': x.is_global(),
                            'free': x.is_free(), 'imported': x.is_imported(), 'assigned': x.is_assigned(),
                            'parameter': x.is_parameter(), 'referenced': x.is_referenced()})
            if scope is not table and x.get_name() in imports and x.is_local() and (x.is_assigned() or x.is_parameter()):
                collisions.append({'scope': scope_name, 'name': x.get_name(), 'line': scope.get_lineno()})
            if x.is_global() and x.is_referenced() and x.get_name() not in known:
                missing.append({'scope': scope_name, 'name': x.get_name()})
        scopes.append({'scope': scope_name, 'line': scope.get_lineno(), 'symbols': symbols})
        for child in scope.get_children():
            visit(child, scope_name)

    visit(table, '')
    return {'scopes': scopes, 'importLocalCollisions': collisions, 'unresolvedGlobals': missing}


def main():
    need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
    unchanged = ['apply_reviewed.py', 'capture_inputs.py', 'common.py', 'freeze_inputs.py',
                 'inspect_candidate.py', 'prepare_r2.py', 'verify_combined.py', 'verify_delivery.py',
                 'seal_candidate.py', 'run_mainline.ps1', 'baseline/aep.json', 'baseline/release-plan.json',
                 'baseline/feature-generation.json', 'baseline/INPUTS.json',
                 'support/platform_abi.py', 'support/CandidateAssembler.java']
    for name in unchanged:
        need((CANDIDATE / name).read_bytes() == (PRIOR / name).read_bytes(), 'Unexpected r2 regression: ' + name)
    need((CANDIDATE / 'common.py').read_bytes().startswith((R1 / 'common.py').read_bytes()), 'Original common contracts changed')
    original_pins, pins = read(PRIOR / 'PINS.json'), read(CANDIDATE / 'PINS.json')
    for key in ['baselineFreeze', 'baselineInputSetSha256', 'previousRecord', 'libraryPins', 'v218Reception']:
        need(original_pins[key] == pins[key], 'Unrelated anchor changed: ' + key)
    for key in ['readPins', 'sourceSeals']:
        need(all(pins[key][name] == value for name, value in original_pins[key].items()), 'Old immutable dependency rebound')
    final_path = CANDIDATE / 'finalize_production.py'
    raw, prior_raw = final_path.read_bytes(), (PRIOR / final_path.name).read_bytes()
    need(sha(raw) == '2f10d8869a524839136c7ab6859622961a766f375dbf3dfc967f7664f9278445', 'Wrong finalize identity')
    need(raw.count(b'relative_path') == 6 and raw.replace(b'relative_path', b'relative') == prior_raw, 'Non-minimal rename')
    delta = ''.join(difflib.unified_diff(prior_raw.decode().splitlines(True), raw.decode().splitlines(True),
                                       fromfile='r2/finalize_production.py', tofile='r3/finalize_production.py'))
    with (HERE / 'INDEPENDENT-FINALIZE.diff').open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(delta)
    trees, shapes, symbols = {}, {}, {}
    python_paths = sorted(CANDIDATE.rglob('*.py'))
    for path in python_paths:
        name = path.relative_to(CANDIDATE).as_posix()
        source = path.read_text('utf-8')
        trees[name] = ast.parse(source, filename=str(path))
        shapes[name] = source_shape(trees[name])
        symbols[name] = symbol_check(source, name)
    wrapper = trees['verify_combined.py']
    namespace = next(x.value for x in ast.walk(wrapper) if isinstance(x, ast.Assign)
                     and any(isinstance(t, ast.Name) and t.id == 'namespace' for t in x.targets))
    injected = [x.arg for x in namespace.keywords]
    adapter = (HERE / 'COMBINED-ADAPTER.py.txt').read_text('utf-8')
    trees['rendered-adapter'] = ast.parse(adapter)
    symbols['rendered-adapter'] = symbol_check(adapter, 'rendered-adapter', injected)
    collisions = [{'file': name, **x} for name, row in symbols.items() for x in row['importLocalCollisions']]
    missing = [{'file': name, **x} for name, row in symbols.items() for x in row['unresolvedGlobals']]
    need(not collisions and not missing, 'New symbol collision or unresolved global')
    provider_paths = {p.stem: p for p in python_paths}
    for name in ['release_contract', 'reverify_release', 'snapshot_log_methods', 'regenerate_logging', 'smali_static_checks']:
        provider_paths[name] = ROOT / 'scripts' / (name + '.py')
    provider_exports = {}
    for name, path in provider_paths.items():
        table = symtable.symtable(path.read_text('utf-8'), str(path), 'exec')
        provider_exports[name] = {x.get_name() for x in table.get_symbols()
                                  if x.is_imported() or x.is_assigned() or x.is_namespace()}
    provider_missing = []
    for filename, tree in trees.items():
        for node in ast.walk(tree):
            if isinstance(node, ast.ImportFrom) and node.module in provider_exports:
                provider_missing.extend({'file': filename, 'line': node.lineno, 'module': node.module, 'name': x.name}
                                        for x in node.names if x.name not in provider_exports[node.module])
    need(not provider_missing and 'relative' in provider_exports['common'], 'Imported provider missing')
    need(not any(isinstance(x, ast.Name) and isinstance(x.ctx, ast.Store) and x.id == 'relative'
                 for x in ast.walk(next(n for n in trees['finalize_production.py'].body
                                       if isinstance(n, ast.FunctionDef) and n.name == 'main'))), 'Helper still local')
    freeze_main = next(x for x in trees['freeze_inputs.py'].body if isinstance(x, ast.FunctionDef) and x.name == 'main')
    core_call = next(x for x in ast.walk(freeze_main) if isinstance(x, ast.Call)
                     and isinstance(x.func, ast.Name) and x.func.id == 'production_core_artifacts')
    core_statement = next(x for x in freeze_main.body if core_call in list(ast.walk(x)))
    need(isinstance(core_statement, ast.Assign), 'Core validation is conditional')
    need(all(x.lineno > core_call.lineno for x in ast.walk(freeze_main) if isinstance(x, ast.Return)), 'Mode bypasses core')
    need(not any(isinstance(x, ast.Call) and isinstance(x.func, ast.Attribute) and x.func.attr == 'update'
                 for x in ast.walk(trees['freeze_inputs.py'])), 'Unprotected evidence merge')
    need(not any(isinstance(x, ast.Assign) and any(isinstance(y, ast.Subscript) and isinstance(y.value, ast.Name)
                 and y.value.id == 'evidence' for y in x.targets) for x in ast.walk(trees['freeze_inputs.py'])), 'Direct evidence overwrite')
    source_rows = []
    for index, path in enumerate(provider_paths.values()):
        raw_provider = path.read_bytes()
        destination = HERE / 'provider-inputs' / (str(index).zfill(2) + '-' + path.name)
        destination.parent.mkdir(exist_ok=True)
        with destination.open('xb') as stream:
            stream.write(raw_provider)
        source_rows.append({'path': str(path), 'snapshot': destination.relative_to(HERE).as_posix(),
                            'bytes': len(raw_provider), 'sha256': sha(raw_provider)})
    receipt_path = ROOT / 'patches/v218-mainline-integration-20261110/production-verification.json'
    receipt = read(receipt_path)
    generation_path, combined_path = ROOT / receipt['featureGeneration']['report'], ROOT / receipt['combinedVerification']['report']
    need(sha(generation_path.read_bytes()) == receipt['featureGeneration']['sha256'], 'Actual historical generation changed')
    need(sha(combined_path.read_bytes()) == receipt['combinedVerification']['sha256'], 'Actual historical combination changed')
    generation, combined = read(generation_path), read(combined_path)
    pointer_path = ROOT / 'patches/v218-mainline-integration-20261110/verification.json'
    pointer = read(pointer_path)
    need(pointer['report'] == receipt['combinedVerification']['report'] and pointer['sha256'] == receipt['combinedVerification']['sha256'], 'Historical pointer changed')
    need(combined['featureReport'] == receipt['featureGeneration']['report'] and combined['featureReportSha256'] == receipt['featureGeneration']['sha256'], 'Historical feature link changed')
    binary_paths = [ROOT / x['path'] for x in generation['dex']] + [combined_path.parent / 'combined.dex']
    for row in generation['dex']:
        need(sha((ROOT / row['path']).read_bytes()) == row['sha256'], 'Historical generation DEX changed')
    need(sha(binary_paths[-1].read_bytes()) == combined['assembledDexSha256'], 'Historical combined DEX changed')
    for index, path in enumerate([receipt_path, generation_path, combined_path, pointer_path] + binary_paths):
        raw_source = path.read_bytes()
        destination = HERE / 'historical-chain-inputs' / (str(index).zfill(2) + '-' + path.name)
        destination.parent.mkdir(exist_ok=True)
        with destination.open('xb') as stream:
            stream.write(raw_source)
        source_rows.append({'path': str(path), 'snapshot': destination.relative_to(HERE).as_posix(),
                            'bytes': len(raw_source), 'sha256': sha(raw_source)})
    save('REVISION-SOURCE-PINS.json', source_rows)
    save('REVISION-CONTROL-FLOW.json', shapes)
    save('INDEPENDENT-SYMBOL-INVENTORY.json', {'files': symbols, 'providerMissing': provider_missing,
         'providerSources': {name: {'path': str(path), 'sha256': sha(path.read_bytes()),
                                   'exports': sorted(provider_exports[name])} for name, path in provider_paths.items()},
         'adapterInjectedNamespace': injected, 'scopeCount': sum(len(x['scopes']) for x in symbols.values()),
         'importLocalCollisions': collisions, 'unresolvedGlobals': missing, 'candidateExecuted': False})
    save('INDEPENDENT-DELTA.json', {'unchangedPayloads': unchanged, 'runtimeChangedFiles': ['finalize_production.py'],
         'renamedOccurrences': 6, 'reverseRenameRestoresExactR2Bytes': True,
         'beforeSha256': sha(prior_raw), 'afterSha256': sha(raw), 'oldR1CommonPrefixPreserved': True})
    result = {'status': 'completed_static_revision_review', 'blockingFindings': 0,
              'prior001': 'resolved_in_static_tool_candidate_scope', 'prior002': 'resolved_in_static_tool_candidate_scope',
              'notAReleaseOrRuntimeApproval': True, 'unchangedPayloads': len(unchanged), 'runtimeChangedFiles': 1,
              'renamedOccurrences': 6, 'candidatePythonFiles': len(python_paths), 'renderedAdapters': 1,
              'scopeCount': sum(len(x['scopes']) for x in symbols.values()), 'actualProviderSources': len(provider_paths),
              'importLocalCollisions': 0, 'unresolvedGlobals': 0, 'knownProviderMissing': 0,
              'coreChainSharedByAllModesStatically': True, 'mandatoryNonemptyCoreArtifacts': True,
              'samePathConflictRejection': True, 'historicalV218SchemaAndDexHashesRechecked': True,
              'v219BinaryDexChecked': False, 'candidateGateExecuted': False, 'productionApplied': False,
              'runtimeVerified': False, 'srRecoveryProven': False}
    save('REVISION-RESULT.json', result)
    print(json.dumps(result))


if __name__ == '__main__':
    main()
