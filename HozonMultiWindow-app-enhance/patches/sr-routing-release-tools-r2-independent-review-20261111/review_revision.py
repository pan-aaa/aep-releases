"""Static full-tool delta and report-chain review. Never imports or calls candidate code."""
import ast
import difflib
import hashlib
import json
import symtable
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/sr-routing-release-tools-preparation-r2-20261111'
PRIOR = ROOT / 'patches/sr-routing-release-tools-preparation-20261111'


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


def call_name(node):
    return ast.unparse(node.func)


def main():
    need(not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
    unchanged = ['apply_reviewed.py', 'capture_inputs.py', 'inspect_candidate.py', 'verify_combined.py',
                 'verify_delivery.py', 'seal_candidate.py', 'run_mainline.ps1',
                 'baseline/aep.json', 'baseline/release-plan.json', 'baseline/feature-generation.json',
                 'baseline/INPUTS.json', 'support/platform_abi.py', 'support/CandidateAssembler.java']
    for name in unchanged:
        need((CANDIDATE / name).read_bytes() == (PRIOR / name).read_bytes(), 'Regression in unchanged tool: ' + name)
    need((CANDIDATE / 'common.py').read_bytes().startswith((PRIOR / 'common.py').read_bytes()), 'Original common contracts changed')
    original_pins, pins = read(PRIOR / 'PINS.json'), read(CANDIDATE / 'PINS.json')
    for key in ['baselineFreeze', 'baselineInputSetSha256', 'previousRecord', 'libraryPins', 'v218Reception']:
        need(original_pins[key] == pins[key], 'Unrelated anchor changed: ' + key)
    for key in ['readPins', 'sourceSeals']:
        need(all(pins[key][name] == value for name, value in original_pins[key].items()), 'Old immutable dependency rebound')
    tables, shapes, collisions = {}, {}, []
    for path in sorted(CANDIDATE.rglob('*.py')):
        source = path.read_text('utf-8')
        tree = ast.parse(source, filename=str(path))
        name = path.relative_to(CANDIDATE).as_posix()
        table = symtable.symtable(source, str(path), 'exec')
        tables[name] = tree
        imported = {alias.asname or alias.name.split('.')[0] for x in tree.body
                    if isinstance(x, (ast.Import, ast.ImportFrom)) for alias in x.names}
        module_functions = {x.name for x in tree.body if isinstance(x, (ast.FunctionDef, ast.AsyncFunctionDef))}
        interesting = imported | module_functions
        shapes[name] = {}
        for function in [x for x in tree.body if isinstance(x, ast.FunctionDef)]:
            calls = sorted({call_name(x) for x in ast.walk(function) if isinstance(x, ast.Call)})
            shapes[name][function.name] = {'line': function.lineno, 'endLine': function.end_lineno, 'calls': calls}
            symbol_scope = next(x for x in table.get_children() if x.get_name() == function.name)
            for call in ast.walk(function):
                if not isinstance(call, ast.Call) or not isinstance(call.func, ast.Name) or call.func.id not in interesting:
                    continue
                symbol = symbol_scope.lookup(call.func.id)
                if symbol.is_local() and symbol.is_assigned() and not symbol.is_parameter() and not symbol.is_imported():
                    stores = sorted(x.lineno for x in ast.walk(function) if isinstance(x, ast.Name)
                                    and isinstance(x.ctx, ast.Store) and x.id == call.func.id)
                    collisions.append({'file': name, 'function': function.name, 'name': call.func.id,
                                       'callLine': call.lineno, 'assignmentLines': stores,
                                       'localAssigned': True, 'global': symbol.is_global()})
    need(collisions == [{'file': 'finalize_production.py', 'function': 'main', 'name': 'relative',
                         'callLine': 24, 'assignmentLines': [53], 'localAssigned': True, 'global': False}], 'Unexpected imported-helper shadow scope')
    common = shapes['common.py']
    need({'bound_report', 'check_combined_reports', 'production_core_artifacts', 'merge_evidence', 'bind_evidence'} <= set(common), 'Missing core report helpers')
    need({'bound_report', 'bind_evidence', 'sha', 'relative'} <= set(common['check_combined_reports']['calls']), 'Missing actual report checks')
    need({'check_combined_reports', 'merge_evidence', 'bind_evidence'} <= set(common['production_core_artifacts']['calls']), 'Incomplete core evidence chain')
    freeze = tables['freeze_inputs.py']
    main_node = next(x for x in freeze.body if isinstance(x, ast.FunctionDef) and x.name == 'main')
    core_call = [x for x in ast.walk(main_node) if isinstance(x, ast.Call) and isinstance(x.func, ast.Name) and x.func.id == 'production_core_artifacts']
    need(len(core_call) == 1 and core_call[0] in [c for statement in main_node.body for c in ast.walk(statement)], 'Missing common core call')
    core_statement = next(x for x in main_node.body if core_call[0] in list(ast.walk(x)))
    need(isinstance(core_statement, ast.Assign), 'Core validation moved into conditional path')
    need(all(x.lineno > core_call[0].lineno for x in ast.walk(main_node) if isinstance(x, ast.Return)), 'Early return bypasses common core chain')
    need(not any(isinstance(x, ast.Call) and isinstance(x.func, ast.Attribute) and x.func.attr == 'update'
                 for x in ast.walk(freeze)), 'Evidence update reintroduced')
    need(not any(isinstance(x, ast.Assign) and any(isinstance(y, ast.Subscript) and isinstance(y.value, ast.Name)
                 and y.value.id == 'evidence' for y in x.targets) for x in ast.walk(freeze)), 'Direct evidence digest overwrite reintroduced')
    deltas = []
    for name in ['common.py', 'finalize_production.py', 'freeze_inputs.py']:
        left, right = (PRIOR / name).read_text('utf-8'), (CANDIDATE / name).read_text('utf-8')
        delta = ''.join(difflib.unified_diff(left.splitlines(True), right.splitlines(True), fromfile='r1/' + name, tofile='r2/' + name))
        destination = HERE / 'independent-diffs' / (name + '.diff')
        destination.parent.mkdir(exist_ok=True)
        with destination.open('x', encoding='utf-8', newline='\n') as stream:
            stream.write(delta)
        deltas.append({'file': name, 'beforeSha256': sha((PRIOR / name).read_bytes()),
                       'afterSha256': sha((CANDIDATE / name).read_bytes()), 'diffSha256': sha(delta.encode())})
    receipt_path = ROOT / 'patches/v218-mainline-integration-20261110/production-verification.json'
    receipt = read(receipt_path)
    generation_path = ROOT / receipt['featureGeneration']['report']
    combined_path = ROOT / receipt['combinedVerification']['report']
    need(sha(generation_path.read_bytes()) == receipt['featureGeneration']['sha256'], 'Real V218 generation changed')
    need(sha(combined_path.read_bytes()) == receipt['combinedVerification']['sha256'], 'Real V218 combination changed')
    generation, combined = read(generation_path), read(combined_path)
    pointer_path = ROOT / 'patches/v218-mainline-integration-20261110/verification.json'
    pointer = read(pointer_path)
    need(pointer['report'] == receipt['combinedVerification']['report'] and pointer['sha256'] == receipt['combinedVerification']['sha256'], 'Real pointer binding differs')
    need(combined['featureReport'] == receipt['featureGeneration']['report'] and combined['featureReportSha256'] == receipt['featureGeneration']['sha256'], 'Real combined generation schema mismatch')
    binary_paths = [ROOT / x['path'] for x in generation['dex']] + [combined_path.parent / 'combined.dex']
    for item in generation['dex']:
        need(sha((ROOT / item['path']).read_bytes()) == item['sha256'], 'Real generation DEX changed')
    need(sha(binary_paths[-1].read_bytes()) == combined['assembledDexSha256'], 'Real combination DEX changed')
    source_pins = []
    for index, path in enumerate([receipt_path, generation_path, combined_path, pointer_path] + binary_paths):
        raw = path.read_bytes()
        target = HERE / 'historical-chain-inputs' / (str(index).zfill(2) + '-' + path.name)
        target.parent.mkdir(exist_ok=True)
        with target.open('xb') as stream:
            stream.write(raw)
        source_pins.append({'path': str(path), 'snapshot': target.relative_to(HERE).as_posix(), 'bytes': len(raw), 'sha256': sha(raw)})
    save('REVISION-CONTROL-FLOW.json', shapes)
    save('IMPORTED-HELPER-SHADOWS.json', collisions)
    save('INDEPENDENT-DELTA.json', {'unchangedFiles': unchanged, 'commonPrefixUnchanged': True, 'changedRuntimeFiles': deltas})
    save('CHAIN-SOURCE-PINS.json', source_pins)
    result = {'status': 'completed_static_revision_review_changes_required', 'unchangedPayloads': len(unchanged),
              'changedRuntimeFiles': 3, 'oldCommonPrefixPreserved': True, 'candidateASTAndSymbolTables': len(tables),
              'importedHelperShadowFindings': len(collisions), 'blockingFinding': 'SR-TOOLS-002',
              'prior001Implementation': 'core_binding_guards_present_but_candidate_execution_blocked_by_002',
              'prior001Closed': False, 'newCandidateAccepted': False,
              'sharedCoreChainReachesAllModesStatically': True, 'conflictRejectingEvidenceMergePresent': True,
              'requiredNonemptyCoreArtifactsPresent': True, 'historicalReportSchema': 'actual_V218_read_only',
              'historicalGenerationDexFilesRehashed': len(generation['dex']), 'historicalCombinedDexRehashed': True,
              'v219BinaryDexChecked': False, 'candidateGateExecuted': False,
              'productionApplied': False, 'runtimeVerified': False, 'srRecoveryProven': False}
    save('REVISION-RESULT.json', result)
    print(json.dumps(result))


if __name__ == '__main__':
    main()
