"""Independent fixed-candidate review. No producer imports, gate/build execution or synthetic cases."""
import argparse
import ast
from concurrent.futures import ThreadPoolExecutor
import copy
import difflib
import hashlib
import json
import os
from pathlib import Path
import re
import symtable
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CAND = ROOT / 'patches/v219-const16-verifier-candidate-20261111'
FAILED = ROOT / 'patches/v219-sr-routing-diagnostics-release-20261111'
OLD_REVIEW = ROOT / 'patches/v219-const16-failure-independent-review-20261111'
BASE_NAME = 'patches/sr-routing-release-tools-preparation-r3-20261111/execution/FREEZE.json'
BASE_SHA = 'fb36ce22638eb083b0c74b6d7e447c65dab0c0489924dae42b7a9c6c69b2772e'
FAILED_SHA = 'a80ee43af5227f49cc82978b0169385bfd1cb1570145ab16c7d53e536e3c6d19'
FAIL_REVIEW_SHA = '1de5ca9b95f571f78dc3c440543ac4a00faebd17ff5970e28ddec3365f36c7d0'
ALLOWED = {'scripts/verify_release.py', 'scripts/reverify_release.py'}
PINS = {}


def need(ok, why):
    if not ok:
        raise ValueError(why)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sha(path):
    with path.open('rb') as stream:
        value = hashlib.sha256()
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
        return value.hexdigest()


def load(path):
    def unique(pairs):
        rows = {}
        for key, value in pairs:
            need(key not in rows, 'Duplicate JSON key: ' + key)
            rows[key] = value
        return rows
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def save(name, value):
    destination = HERE / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def at(name):
    need(isinstance(name, str) and name and not name.startswith('/') and ':' not in name and '\\' not in name
         and not set(name.split('/')) & {'', '.', '..'}, 'Unsafe relative path: ' + str(name))
    path = ROOT / name
    need(path.resolve().is_relative_to(ROOT), 'Escaped evidence root')
    for item in (path, *path.parents):
        need(not item.is_symlink() and not getattr(item, 'is_junction', lambda: False)(), 'Linked evidence')
        if item == ROOT:
            break
    return path


def pin(path):
    name = path.relative_to(ROOT).as_posix()
    raw = at(name).read_bytes()
    if name in PINS:
        need(PINS[name]['sha256'] == digest(raw), 'Source drift')
        return
    destination = HERE / 'inputs' / name
    destination.parent.mkdir(parents=True, exist_ok=True)
    with destination.open('xb') as stream:
        stream.write(raw)
    PINS[name] = {'snapshot': destination.relative_to(HERE).as_posix(), 'sha256': digest(raw), 'bytes': len(raw)}


def hashes(names):
    def hashed(name):
        return name, sha(at(name))
    with ThreadPoolExecutor(max_workers=8) as pool:
        return dict(pool.map(hashed, sorted(names)))


def inventory():
    names = []
    for directory, folders, files in os.walk(ROOT / 'target/decoded'):
        folders[:] = [x for x in folders if x not in {'build', 'dist', '__pycache__'}]
        for name in files:
            names.append((Path(directory) / name).relative_to(ROOT).as_posix())
    for folder, suffix in [('target/java', '.java'), ('scripts', '.py'), ('metadata', '.json')]:
        for directory, _, files in os.walk(ROOT / folder):
            names.extend((Path(directory) / name).relative_to(ROOT).as_posix() for name in files if name.endswith(suffix))
    need(len(names) == len(set(names)), 'Duplicate input path')
    return dict(sorted(hashes(names).items()))


def ast_dump(node):
    return ast.dump(node, include_attributes=False)


def function(module, name):
    rows = [x for x in module.body if isinstance(x, ast.FunctionDef) and x.name == name]
    need(len(rows) == 1, 'Missing/duplicate function')
    return rows[0]


def definitions(path, selected, namespace):
    text = path.read_text('utf-8')
    nodes = [x for x in ast.parse(text).body if isinstance(x, ast.FunctionDef) and x.name in selected]
    need({x.name for x in nodes} == set(selected), 'Pure function missing')
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), 'exec'), namespace)
    pin(path)


def main(expected):
    need(not sys.flags.optimize and not (HERE / 'SHA256.json').exists(), 'Preserve sealed review')
    need(re.fullmatch('[0-9a-f]{64}', expected), 'Fixed candidate manifest required')
    need(sha(CAND / 'SHA256.json') == expected, 'Wrong fixed candidate manifest')
    manifest, seal = load(CAND / 'SHA256.json'), load(CAND / 'SEAL.json')
    prefix = CAND.relative_to(ROOT).as_posix() + '/'
    actual = {p.relative_to(ROOT).as_posix() for p in CAND.rglob('*') if p.is_file() and p.name not in {'SHA256.json', 'SEAL.json'}}
    need(manifest['algorithm'] == 'SHA-256' and manifest['scope'] == 'verification-only-candidate'
         and manifest['releaseAccepted'] is False and actual == set(manifest['files']), 'Candidate payload set/scope')
    for name, row in manifest['files'].items():
        path = at(name)
        need(name.startswith(prefix) and path.stat().st_size == row['sizeBytes'] and sha(path) == row['sha256'], 'Candidate payload differs')
        pin(path)
    pin(CAND / 'SHA256.json'); pin(CAND / 'SEAL.json')
    need(seal['manifestSha256'] == expected and seal['payloadFiles'] == len(actual)
         and seal['payloadBytes'] == sum(x['sizeBytes'] for x in manifest['files'].values()), 'Candidate seal binding')
    for key in ['releaseAccepted', 'candidateApplied', 'fullFinalVerifierRun', 'sameArtifactContinuationRun', 'runtimeVerified']:
        need(seal[key] is False, 'Overstated candidate')
    need(sha(ROOT / BASE_NAME) == BASE_SHA and sha(FAILED / 'FAILED-SHA256.json') == FAILED_SHA
         and sha(OLD_REVIEW / 'SHA256.json') == FAIL_REVIEW_SHA, 'Original fixed proof changed')
    for path in [ROOT / BASE_NAME, FAILED / 'FAILED-SHA256.json', FAILED / 'FAILED-RELEASE-RECEIPT.json',
                 FAILED / 'FAILED-SEAL.json', FAILED / 'ALL-REVIEWED-METHODS.json',
                 OLD_REVIEW / 'SHA256.json', OLD_REVIEW / 'REVIEW.json', OLD_REVIEW / 'AUDIT-RESULT.json']:
        pin(path)
    base, failed_map = load(ROOT / BASE_NAME), load(FAILED / 'FAILED-SHA256.json')['files']
    contract = load(CAND / 'CANDIDATE.json')
    need(contract['revision'] == 'V2.0.19' and set(contract['changes']) == ALLOWED
         and contract['baseFreezeSha256'] == BASE_SHA and contract['originalFailureManifestSha256'] == FAILED_SHA,
         'Candidate contract binding')
    current = inventory()
    need(current == base['inputs'] and len(current) == 14645, 'Production no longer equals original freeze')
    proposed = dict(current)
    for name, row in contract['changes'].items():
        need(sha(CAND / 'before' / name) == row['beforeSha256'] == current[name]
             and sha(CAND / 'candidate' / name) == row['afterSha256'], 'Exact two-file candidate bytes differ')
        proposed[name] = row['afterSha256']
        old_raw, new_raw = (CAND / 'before' / name).read_bytes(), (CAND / 'candidate' / name).read_bytes()
        delta = ''.join(difflib.unified_diff(old_raw.decode().splitlines(keepends=True), new_raw.decode().splitlines(keepends=True),
                                            fromfile='before/' + name, tofile='candidate/' + name))
        need((CAND / 'diffs' / (Path(name).name + '.diff')).read_bytes() == delta.encode(), 'Candidate diff differs')
    need({name for name in current if current[name] != proposed[name]} == ALLOWED, 'Virtual candidate input delta differs')
    save('ACTUAL-UNAPPLIED-INPUTS.json', current)
    save('VIRTUAL-APPLIED-INPUTS.json', proposed)
    # Independent AST proof: removing only the new assignment/branch yields original verifier.
    old_v = ast.parse((CAND / 'before/scripts/verify_release.py').read_bytes())
    new_v = ast.parse((CAND / 'candidate/scripts/verify_release.py').read_bytes())
    normalized = function(new_v, 'normalized')
    const16_assignment = next(x for x in new_v.body if isinstance(x, ast.Assign)
                              and any(isinstance(t, ast.Name) and t.id == '_const16_literal' for t in x.targets))
    exact_assignment = ast.parse("_const16_literal = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')").body[0]
    need(ast_dump(const16_assignment) == ast_dump(exact_assignment), 'Const16 strict pattern differs')
    branch = next(x for x in ast.walk(normalized) if isinstance(x, ast.If) and isinstance(x.test, ast.Name) and x.test.id == 'matched')
    need(len(branch.orelse) == 1, 'Const16 branch missing/ambiguous')
    exact_branch = ast.parse("""
if line == 'const/16' or line.startswith('const/16 '):
    matched = _const16_literal.fullmatch(line)
    if not matched:
        raise ValueError('Invalid const/16 literal form: ' + signature)
    literal = matched[2]
    value = int(literal, 16 if '0x' in literal else 10)
    if not -32768 <= value <= 32767:
        raise ValueError('const/16 literal outside signed 16-bit range: ' + signature)
    line = matched[1] + str(value)
""").body[0]
    need(ast_dump(branch.orelse[0]) == ast_dump(exact_branch), 'Const16 fail-closed flow differs')
    branch.orelse = []
    new_v.body.remove(const16_assignment)
    need(ast_dump(new_v) == ast_dump(old_v), 'Other verifier code changed')
    old_r = ast.parse((CAND / 'before/scripts/reverify_release.py').read_bytes())
    new_r_text = (CAND / 'candidate/scripts/reverify_release.py').read_text('utf-8')
    new_r = ast.parse(new_r_text)
    gate = function(new_r, 'validate_v219')
    need(ast_dump(gate) == ast_dump(function(ast.parse((CAND / 'validate_v219.fragment.py').read_bytes()), 'validate_v219')),
         'Gate fragment differs from actual candidate')
    new_r.body.remove(gate)
    exact_route = ast.parse("""
if freeze_path == ROOT / 'patches/verify-const16-v219-20261111/FREEZE.json':
    return validate_v219(old_audit, freeze_path, plan_path, config, receipt)
""").body[0]
    route = function(new_r, 'validate')
    matching_routes = [x for x in route.body if ast_dump(x) == ast_dump(exact_route)]
    need(len(matching_routes) == 1, 'V219 exact routing differs')
    route.body.remove(matching_routes[0])
    need(ast_dump(new_r) == ast_dump(old_r), 'Historical or public continuation code changed')
    need(sum(isinstance(x, ast.Assert) for x in ast.walk(old_v)) == 70, 'Verifier original assert count')
    raw_new_v = ast.parse((CAND / 'candidate/scripts/verify_release.py').read_bytes())
    need(sum(isinstance(x, ast.Assert) for x in ast.walk(raw_new_v)) == 70, 'Verifier assertions removed')
    table = symtable.symtable(new_r_text, 'candidate-reverify', 'exec')
    gate_table = next(x for x in table.get_children() if x.get_name() == 'validate_v219')
    globals_used = sorted(x.get_name() for x in gate_table.get_symbols() if x.is_referenced() and x.is_global())
    providers = set(dir(__builtins__)) if not isinstance(__builtins__, dict) else set(__builtins__)
    providers |= {x.get_name() for x in table.get_symbols() if x.is_assigned() or x.is_imported()}
    need(set(globals_used) <= providers, 'Unresolved gate global')
    save('INDEPENDENT-STRUCTURE.json', {'verifierAssertsPreserved': 70, 'onlyConst16AssignmentAndBranchChanged': True,
         'signed16Minimum': -32768, 'signed16Maximum': 32767, 'bareMalformedAndOutOfRangeFailClosedByStaticFlow': True,
         'const4AndHistoricalNormalizerUnchanged': True, 'historicalRoutesAndPublicRunUnchanged': True,
         'gateGlobalReads': globals_used, 'gateDynamicExecution': False})
    # Pure-function re-evaluation against all real sealed method snapshots.
    ns = {'re': re, 'hashlib': hashlib}
    definitions(ROOT / '.tools/app-enhance/scripts/aep_runtime.py', ['uncomment', 'canonical_smali'], ns)
    definitions(ROOT / 'scripts/snapshot_log_methods.py', ['sha256', 'parse_methods'], ns)
    definitions(ROOT / 'scripts/release_contract.py', ['outside_methods'], ns)
    baseline = load(CAND / 'before/metadata/build-baseline.json')
    need(sha(CAND / 'before/metadata/build-baseline.json') == current['metadata/build-baseline.json'] ==
         contract['historicalBaselineSha256'], 'Historical baseline bytes differ')
    hist = function(ast.parse(baseline['normalizedSource']), 'normalized')
    exec(compile(ast.Module(body=[hist], type_ignores=[]), 'fixed-historical-pure-normalizer', 'exec'), ns)
    historic = ns['normalized']
    def load_normalizer(path):
        namespace = {**ns, '_historical_normalized': historic}
        selected = []
        for item in ast.parse(path.read_bytes()).body:
            if isinstance(item, ast.FunctionDef) and item.name in ['canonical_class', 'normalized']:
                selected.append(item)
            elif isinstance(item, ast.Assign) and any(isinstance(t, ast.Name) and t.id in ['_const4_literal', '_const16_literal'] for t in item.targets):
                selected.append(item)
        exec(compile(ast.Module(body=selected, type_ignores=[]), str(path), 'exec'), namespace)
        return namespace
    old_n = load_normalizer(CAND / 'before/scripts/verify_release.py')
    new_n = load_normalizer(CAND / 'candidate/scripts/verify_release.py')
    report = load(CAND / 'FROZEN-METHOD-COMPARISON.json')
    prior = load(FAILED / 'ALL-REVIEWED-METHODS.json')
    need([x['owner'] for x in report['classResults']] == [x['owner'] for x in prior['classes']], 'Real selector/order differs')
    methods, transformed, closed, classes, domain = [], [], [], [], []
    exact_pattern = re.compile(r'^(const/16 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')
    for cls, original_class in zip(report['classResults'], prior['classes']):
        data, parsed = {}, {}
        for side, row in cls['inputs'].items():
            need(failed_map[row['sealedOriginal']] == {key: row[key] for key in ['sha256', 'sizeBytes']}, 'Corpus not in fixed failure seal')
            need(row['sealedOriginal'] == original_class[side], 'Corpus source/final misbound')
            path = at(row['path'])
            need(path.resolve().is_relative_to(CAND / 'frozen-inputs'), 'Corpus snapshot escaped')
            data[side] = path.read_bytes()
            need(digest(data[side]) == row['sha256'] and len(data[side]) == row['sizeBytes'], 'Corpus bytes differ')
            owner, parsed[side] = ns['parse_methods'](data[side])
            need(owner == cls['owner'], 'Owner differs')
        need(parsed['source'].keys() == parsed['final'].keys(), 'Method sets differ')
        class_results = [lib['canonical_class'](data[side], lib['normalized'], ns['canonical_smali'])
                         for lib in [old_n, new_n] for side in ['source', 'final']]
        need(all(x[1] == class_results[0][1] for x in class_results) and class_results[2] == class_results[3],
             'Class metadata/fields or candidate class result differs')
        classes.append({'owner': cls['owner'], 'methods': len(parsed['source']), 'candidateWholeClassEqual': True})
        for signature in parsed['source']:
            outputs = {}
            for side in ['source', 'final']:
                text = parsed[side][signature]['text']
                before, pad_before = old_n['normalized'](text, signature)
                after, pad_after = new_n['normalized'](text, signature)
                need(pad_before == pad_after and len(before.splitlines()) == len(after.splitlines()), 'Padding/row count differs')
                for index, (left, right) in enumerate(zip(before.splitlines(), after.splitlines())):
                    if left.startswith('const/16 '):
                        matched = exact_pattern.fullmatch(left)
                        need(matched, 'Malformed real const16')
                        value = int(matched[2], 16 if '0x' in matched[2] else 10)
                        need(-32768 <= value <= 32767, 'Out-of-range real const16')
                        domain.append(value)
                    if left == right:
                        continue
                    matched = exact_pattern.fullmatch(left)
                    need(matched, 'Changed non-const16 row')
                    value = int(matched[2], 16 if '0x' in matched[2] else 10)
                    need(right == matched[1] + str(value), 'Changed const16 value/register/opcode')
                    transformed.append({'owner': cls['owner'], 'signature': signature, 'side': side, 'row': index,
                                        'before': left, 'after': right, 'signed16Value': value})
                outputs[side] = (before, after)
            old_equal = outputs['source'][0] == outputs['final'][0]
            need(outputs['source'][1] == outputs['final'][1], 'Candidate leaves real method mismatch')
            methods.append({'owner': cls['owner'], 'signature': signature, 'originalEqual': old_equal, 'candidateEqual': True,
                 'sourceBeforeSha256': digest(outputs['source'][0].encode()), 'sourceAfterSha256': digest(outputs['source'][1].encode()),
                 'finalBeforeSha256': digest(outputs['final'][0].encode()), 'finalAfterSha256': digest(outputs['final'][1].encode())})
            if not old_equal:
                for left, right in zip(outputs['source'][0].splitlines(), outputs['final'][0].splitlines()):
                    if left == right:
                        continue
                    p, q = exact_pattern.fullmatch(left), exact_pattern.fullmatch(right)
                    need(p and q and p[1] == q[1], 'Original mismatch not exactly const16')
                    number = int(p[2], 16 if '0x' in p[2] else 10)
                    need(number == int(q[2], 16 if '0x' in q[2] else 10), 'Original mismatch value differs')
                    closed.append({'owner': cls['owner'], 'signature': signature, 'source': left, 'final': right, 'signed16Value': number})
    need((len(classes), len(methods), sum(not x['originalEqual'] for x in methods), len(closed), len(transformed), len(domain)) ==
         (184, 1631, 5, 18, 1794, 1812), 'Independent corpus totals differ')
    need(methods == report['methodResults'] and closed == report['closedPairs'] and transformed == report['transformedRows'],
         'Independent full corpus details do not match candidate report')
    save('INDEPENDENT-CORPUS.json', {'classes': classes, 'methods': methods, 'closedPairs': closed, 'transformedRows': transformed,
         'signed16Rows': len(domain), 'minimum': min(domain), 'maximum': max(domain), 'syntheticCasesRun': False})
    # Every actual current input and full original audit file is rehashed once, with bounded independent IO parallelism.
    state_before, state_after = [load(CAND / name) for name in ['STATE-BEFORE.json', 'STATE-AFTER.json']]
    for key in ['inputCount', 'inputSetSha256', 'originalAudit', 'originalAuditTree', 'artifacts', 'allOutputs']:
        need(state_before[key] == state_after[key], 'Candidate before/after state differs')
    need(state_after['inputSetSha256'] == base['inputSetSha256'], 'Wrong original frozen input hash')
    old_audit = at(state_after['originalAudit'])
    names = [(Path(directory) / name).relative_to(ROOT).as_posix()
             for directory, _, files in os.walk(old_audit) for name in files]
    audit_values = hashes(names)
    relative_prefix = old_audit.relative_to(ROOT).as_posix() + '/'
    expected_names = {name for name in failed_map if name.startswith(relative_prefix)}
    need(set(audit_values) == expected_names, 'Actual original audit set differs from fixed failure')
    for name, actual_sha in audit_values.items():
        need(actual_sha == failed_map[name]['sha256'], 'Actual original audit bytes changed')
    audit_hashes = {name[len(relative_prefix):]: value for name, value in audit_values.items()}
    tree = {'sha256': digest(json.dumps(audit_hashes, sort_keys=True, separators=(',', ':')).encode()), 'files': len(audit_hashes)}
    need(tree == state_before['originalAuditTree'] == {'sha256': 'eb16f67140149e48b0c93e5103e9d730adec0132a5426191a4ab87dc524141a5', 'files': 22517},
         'Original complete audit tree differs')
    build = load(old_audit / 'build-result.json')
    entry = load(old_audit / 'entry-result.json')
    need(build['exitCode'] == entry['buildExitCode'] == 0 and entry['finalVerificationExitCode'] == entry['exitCode'] == 1
         and not (old_audit / 'final-verification.json').exists(), 'Original failure overwritten')
    for row in build['artifacts']:
        path = Path(row['path'])
        key = path.relative_to(ROOT).as_posix()
        need(path.stat().st_size == row['size'] and sha(path) == row['sha256'], 'Original signed artifact changed')
        need(state_after['artifacts'][key] == {'sha256': row['sha256'], 'size': row['size'], 'mtimeNs': path.stat().st_mtime_ns},
             'Original artifact state differs')
    out_state = {p.name: {'size': p.stat().st_size, 'mtimeNs': p.stat().st_mtime_ns} for p in (ROOT / 'out').iterdir() if p.is_file()}
    need(out_state == state_after['allOutputs'], 'Historical out state differs')
    pin(old_audit / 'build-result.json'); pin(old_audit / 'entry-result.json'); pin(old_audit / 'invocation.json')
    pins = load(CAND / 'SOURCE-PINS.json')
    for name, row in pins['externalEvidence'].items():
        need(sha(at(name)) == row['sha256'] and at(name).stat().st_size == row['sizeBytes'], 'Candidate external source pin changed')
        pin(at(name))
    need(inventory() == current, 'Production drift during independent tools review')
    for name, row in PINS.items():
        need(sha(at(name)) == row['sha256'], 'Review evidence drift')
    save('SOURCE-PINS.json', PINS)
    save('ORIGINAL-AUDIT-FILES.json', audit_hashes)
    save('STATE-CHECK.json', {'actualInputs': len(current), 'originalAuditTree': tree, 'artifactRows': build['artifacts'],
         'outState': out_state, 'actualProductionMatchesOriginalFreeze': True, 'candidateApplied': False,
         'virtualInputSetSha256': digest(json.dumps(proposed, sort_keys=True, separators=(',', ':')).encode())})
    result = {'status': 'independent_tools_audit_completed', 'candidateManifestSha256': expected, 'baseFreezeSha256': BASE_SHA,
         'originalFailedManifestSha256': FAILED_SHA, 'actualInputs': len(current), 'virtualAppliedInputs': len(proposed),
         'candidateChangedInputs': 2, 'candidatePayloadFiles': len(actual), 'candidatePayloadBytes': seal['payloadBytes'],
         'sourceSnapshots': len(PINS), 'verifierAssertsPreserved': 70, 'classes': 184, 'methods': 1631,
         'originalMismatchingMethods': 5, 'candidateMismatchingMethods': 0, 'closedLiteralPairs': 18,
         'matchingMethodsRemainMatching': 1626, 'transformedRows': 1794, 'realConst16Rows': 1812,
         'otherNormalizedLinesChanged': 0, 'originalAuditFiles': 22517, 'findings': 0,
         'gateDynamicExecution': False, 'syntheticOrUnitCasesRun': False, 'candidateOrProducerImported': False,
         'candidateApplied': False, 'releaseAccepted': False, 'finalVerifierExecuted': False, 'buildExecuted': False,
         'sameArtifactContinuationExecuted': False, 'gitExecuted': False, 'deviceOperations': False,
         'runtimeVerified': False, 'srRecoveryProven': False, 'realPositiveSamples': 0}
    save('AUDIT-RESULT.json', result)
    print(json.dumps(result, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--candidate-manifest', required=True)
    main(parser.parse_args().candidate_manifest)
