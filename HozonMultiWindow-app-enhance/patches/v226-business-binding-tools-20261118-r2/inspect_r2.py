"""Independent byte/JSON/AST inspection; never import or execute the candidate."""
from pathlib import Path
import ast
import difflib
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]


def require(value, message):
    if not value:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    def unique(pairs):
        result = {}
        for key, value in pairs:
            require(key not in result, 'Duplicate JSON key: ' + key)
            result[key] = value
        return result
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def path_in_root(name):
    require(isinstance(name, str) and name and ':' not in name and '\\' not in name,
            'Invalid project path')
    require(all(x not in ('', '.', '..') for x in name.split('/')), 'Unsafe project path')
    path = R / name
    require(path.resolve().is_relative_to(R), 'Path escapes project')
    return path


def verify_pin(row):
    path = path_in_root(row['path'])
    data = path.read_bytes()
    require(sha(data) == row['sha256'] and len(data) == row['bytes'], 'Changed pin: ' + row['path'])
    return data


def tree(node):
    return ast.dump(node, include_attributes=False)


def assigned(module, name):
    found = [node.value for node in ast.walk(module) if isinstance(node, ast.Assign)
             and any(isinstance(t, ast.Name) and t.id == name for t in node.targets)]
    require(len(found) == 1, 'Expected one assignment: ' + name)
    return found[0]


def dict_keywords(node, names):
    require(isinstance(node, ast.Call) and isinstance(node.func, ast.Name)
            and node.func.id == 'dict' and not node.args, 'Expected dict keyword construction')
    require([x.arg for x in node.keywords] == names, 'Different exact summary fields')
    return {x.arg: x.value for x in node.keywords}


def expression_matches(node, source):
    return tree(node) == tree(ast.parse(source, mode='eval').body)


inputs = read(P / 'INPUTS.json')
require(inputs['candidateExecuted'] is False, 'Invalid candidate execution assertion')
v1_rows = inputs['v1Files']
require(len(v1_rows) == 11 and len({x['path'] for x in v1_rows}) == 11, 'Expected 11 distinct v1 files')
v1_directory = path_in_root(inputs['v1Directory'])
expected_names = {Path(x['path']).name for x in v1_rows}
require({x.relative_to(v1_directory).as_posix() for x in v1_directory.rglob('*') if x.is_file()}
        == expected_names, 'Original v1 file set changed')
history = P / 'history/v1-current'
require({x.relative_to(history).as_posix() for x in history.rglob('*') if x.is_file()}
        == expected_names, 'v1 snapshot file set differs')
v1_data = {}
for row in v1_rows:
    data = verify_pin(row)
    name = Path(row['path']).name
    require((history / name).read_bytes() == data, 'v1 snapshot differs: ' + name)
    v1_data[name] = data
for name in inputs['copiedUnchanged']:
    require((P / name).read_bytes() == v1_data[name], 'Resource copy changed: ' + name)
require(set(inputs['copiedUnchanged']) == {
    'HISTORICAL-EVIDENCE.json', 'PROTECTED-PREPARATION.json', 'REQUEST.schema.json', 'PREFIX-CHANGES.md'},
    'Unexpected active resource set')

original = v1_data['finalize_business.py']
candidate = verify_pin(inputs['candidate'])
expected = original
require(len(inputs['exactReplacements']) == 2, 'Exactly two replacements required')
for replacement in inputs['exactReplacements']:
    before, after = (replacement[key].encode('utf-8') for key in ('before', 'after'))
    require(expected.count(before) == 1, 'Replacement preimage is not unique')
    expected = expected.replace(before, after, 1)
require(candidate == expected, 'Candidate has changes beyond the two recorded replacements')
source = candidate.decode('utf-8')
module = ast.parse(source, filename=str(P / 'finalize_business.py'))
expected_diff = ''.join(difflib.unified_diff(original.decode('utf-8').splitlines(keepends=True),
    source.splitlines(keepends=True), fromfile='a/finalize_business.py', tofile='b/finalize_business.py'))
require((P / 'candidate.diff').read_bytes() == expected_diff.encode('utf-8'), 'Diff differs from exact byte scope')
require('generatedReviewPins' not in source and "if 'generation' in summary" not in source,
        'Old interface or optional summary fallback retained')

summary = dict_keywords(assigned(module, 'expected_summary'),
                        ['status', 'generationSha256', 'contractSha256', 'reviews'])
require(expression_matches(summary['status'], "'both_generated_reviews_received'"), 'Wrong summary status')
require(expression_matches(summary['generationSha256'], "execution['sha256']"), 'Wrong generation binding')
require(expression_matches(summary['contractSha256'], 'sha(contract_path)'), 'Wrong contract binding')
reviews = summary['reviews']
require(isinstance(reviews, ast.ListComp) and len(reviews.generators) == 1, 'Reviews must be a real-file list comprehension')
generator = reviews.generators[0]
require(isinstance(generator.target, ast.Name) and generator.target.id == 'axis'
        and expression_matches(generator.iter, "('Standards', 'Spec')")
        and not generator.ifs and not generator.is_async, 'Wrong review order or filtering')
pin = dict_keywords(reviews.elt, ['path', 'sha256', 'bytes'])
for key, expression in {
        'path': "relative(files['generated' + axis])",
        'sha256': "sha(files['generated' + axis])",
        'bytes': "files['generated' + axis].stat().st_size"}.items():
    require(expression_matches(pin[key], expression), 'Review pin not read from actual file: ' + key)
required_comparisons = [
    'summary == expected_summary',
    "integration['generatedReviewReception'] == expected_summary"]
require_calls = [node for node in ast.walk(module) if isinstance(node, ast.Call)
                 and isinstance(node.func, ast.Name) and node.func.id == 'require' and node.args]
for expression in required_comparisons:
    require(sum(expression_matches(node.args[0], expression) for node in require_calls) == 1,
            'Missing or repeated exact summary check: ' + expression)

for row in inputs['inputPins']:
    verify_pin(row)
common_path = R / 'patches/coldstart-intent-mainline-20261118/common.py'
common_module = ast.parse(common_path.read_bytes(), filename=str(common_path))
generated = next(node for node in common_module.body if isinstance(node, ast.FunctionDef)
                 and node.name == 'generated_reviews')
producer_summary = dict_keywords(assigned(generated, 'expected_summary'),
                                 ['status', 'generationSha256', 'contractSha256', 'reviews'])
require(tree(summary['status']) == tree(producer_summary['status'])
        and tree(summary['generationSha256']) == tree(producer_summary['generationSha256']),
        'Consumer status/generation differs from producer')
require(expression_matches(producer_summary['contractSha256'], "sha(P / 'CONTRACT.json')")
        and expression_matches(producer_summary['reviews'], 'receipts'), 'Producer summary shape changed')
producer_pin = next(node for node in common_module.body if isinstance(node, ast.FunctionDef) and node.name == 'pin')
require(len(producer_pin.body) == 1 and isinstance(producer_pin.body[0], ast.Return), 'Producer pin shape changed')
producer_pin_fields = dict_keywords(producer_pin.body[0].value, ['path', 'sha256', 'bytes'])
require(expression_matches(producer_pin_fields['path'], 'path.relative_to(R).as_posix()')
        and expression_matches(producer_pin_fields['sha256'], 'sha(path)')
        and expression_matches(producer_pin_fields['bytes'], 'path.stat().st_size'), 'Producer real-file pin contract changed')
loops = [node for node in ast.walk(generated) if isinstance(node, ast.For)
         and isinstance(node.target, ast.Name) and node.target.id == 'axis']
require(len(loops) == 1 and expression_matches(loops[0].iter, "['standards', 'spec']"), 'Producer review order changed')
require(any(isinstance(node, ast.Assert) and expression_matches(node.test, 'summary == expected_summary')
            for node in ast.walk(generated)), 'Producer does not require exact summary')
finalize_path = R / 'patches/coldstart-intent-mainline-20261118/finalize_production.py'
finalize_module = ast.parse(finalize_path.read_bytes(), filename=str(finalize_path))
require(expression_matches(assigned(finalize_module, 'generated_review_summary'), 'generated_reviews(execution)'),
        'Producer finalizer changed summary source')
receipt = assigned(finalize_module, 'receipt')
require(isinstance(receipt, ast.Call) and sum(keyword.arg == 'generatedReviewReception'
        and expression_matches(keyword.value, 'generated_review_summary') for keyword in receipt.keywords) == 1,
        'Producer finalizer no longer writes generatedReviewReception')

protected = read(P / 'PROTECTED-PREPARATION.json')['files']
require(len(protected) == 45, 'Expected 45 protected preparation files')
for name, row in protected.items():
    verify_pin(dict(path=name, **row))
catalog = read(P / 'HISTORICAL-EVIDENCE.json')
historical_rows = [row for group in catalog['groups'] for row in group['files']]
require(len(historical_rows) == 52 and len({row['path'] for row in historical_rows}) == 52,
        'Expected 52 distinct historical document pins')
for row in historical_rows:
    data = verify_pin(row)
    if row.get('expectedFields'):
        value = read(path_in_root(row['path']))
        require(all(key in value and value[key] == expected for key, expected in row['expectedFields'].items()),
                'Historical documentary fields changed: ' + row['path'])
require('patches/v226-business-binding-tools-20261118-r2/finalize_business.py'
        in (P / 'ROOT-USAGE.md').read_text(encoding='utf-8'), 'Usage does not point to r2')
for path in P.glob('*.json'):
    read(path)

result = dict(status='passed-independent-static-inspection-only',
    inspectedOn='2026-11-19', candidateSha256=sha(candidate), candidateBytes=len(candidate),
    candidateDiffSha256=sha((P / 'candidate.diff').read_bytes()),
    originalV1FilesUnchanged=11, v1SnapshotFilesExact=11, unchangedActiveResourceFiles=4,
    exactCodeReplacements=2, candidateAstParsed=True, exactRootSummaryRequired=True,
    exactIntegrationGeneratedReviewReceptionRequired=True, actualReviewPathShaBytes=True,
    standardsThenSpecOrder=True, producerContractComparedByAst=True,
    inputPinsRehashed=len(inputs['inputPins']), protectedPreparationFilesRehashed=45,
    historicalDocumentFilesRehashed=52, candidateExecuted=False, candidateImported=False,
    productionContractExecuted=False, productionInventoryExecuted=False,
    metadataMaterializationExecuted=False, generationExecuted=False, validatorExecuted=False,
    unitTestsRun=False, gitUsed=False, deviceOperations=0, fullBuildStarted=False,
    networkUsed=False, productionWritten=False, metadataWritten=False,
    oldReviewReusedAsR2Acceptance=False, finalInputsBound=False,
    wholeReleaseAccepted=False, runtimeVerified=False)
output = (json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode('utf-8')
(P / 'STATIC-INSPECTION.json').write_bytes(output)
print(json.dumps(result, ensure_ascii=False))
