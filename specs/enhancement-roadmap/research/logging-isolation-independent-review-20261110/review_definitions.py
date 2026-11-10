"""Inspect actual fixed definitions and source anchors; do not invoke run-data branches."""
from pathlib import Path
import ast
import hashlib
import json
import re

R = Path(__file__).resolve().parent
T = R / 'tool'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_bytes())
def save(name, data):
    with (R / name).open('x', encoding='utf-8') as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

source = (T / 'verify_logging_evidence.py').read_text(encoding='utf-8')
tree = ast.parse(source)
constants = {}
for node in tree.body:
    if isinstance(node, ast.Assign) and len(node.targets) == 1 and isinstance(node.targets[0], ast.Name):
        try:
            constants[node.targets[0].id] = ast.literal_eval(node.value)
        except (ValueError, TypeError):
            pass
schema = read(T / 'evidence.schema.json')
catalogue = read(T / 'CASES.json')
inputs = read(T / 'INPUTS.json')
source_map = {x['id']: x for x in inputs['inputs']}
assert len(source_map) == 6
seen_keywords = set()
reference_count = 0
object_count = 0
def inspect(rule):
    global reference_count, object_count
    assert isinstance(rule, dict)
    seen_keywords.update(rule)
    assert set(rule) <= constants['SCHEMA_KEYS']
    if '$ref' in rule:
        assert set(rule) == {'$ref'}, 'Validator returns after reference; actual schema must have no reference siblings'
        ref = rule['$ref']
        assert ref.startswith('#/$defs/') and ref.count('/') == 2 and ref[8:] in schema['$defs']
        reference_count += 1
    if rule.get('type') == 'object':
        object_count += 1
        assert rule['additionalProperties'] is False
        assert set(rule['required']) == set(rule['properties'])
    if 'pattern' in rule:
        re.compile(rule['pattern'])
    for key in ('properties', '$defs'):
        for child in rule.get(key, {}).values():
            inspect(child)
    if 'items' in rule:
        inspect(rule['items'])
    for child in rule.get('anyOf', []):
        inspect(child)
inspect(schema)
assert seen_keywords <= constants['SCHEMA_KEYS']
assert [x['id'] for x in catalogue['cases']] == list(constants['CASE_IDS'])
assert catalogue['contracts']['f10_exempt_legacy'] == sorted(constants['LEGACY_F10'])
assert catalogue['contracts']['f1_matching_legacy_exempt'] is False
for key, variable in [('volume_bytes','VOLUME'), ('max_files','MAX_FILES'), ('record_bytes','RECORD_LIMIT'), ('f1_age_ms','AGE'), ('f10_managed_pattern','F10_PATTERN'), ('f1_managed_pattern','F1_PATTERN')]:
    assert catalogue['contracts'][key] == constants[variable]
assert catalogue['contracts']['f10_header'].encode('ascii') == constants['HEADER']
assert catalogue['contracts']['age_operator'] == 'strictly_greater'
assert catalogue['contracts']['performance_threshold'] == 'unknown' and catalogue['contracts']['behavior_auto_pass'] is False
anchor_rows = []
all_anchors = list(catalogue['common_anchors'])
case_rows = []
for case in catalogue['cases']:
    all_anchors += case['anchors']
    assert set(case['variant_channels']) == set(case['variants'])
    assert all(set(channels) <= set(case['channels']) for channels in case['variant_channels'].values())
    assert case['criteria'] and case['unknown_boundaries'] and case['required_materials']
    case_rows.append({'id':case['id'], 'sourceAnchors':len(case['anchors']), 'variants':case['variants'], 'variantChannelPairs':sum(len(x) for x in case['variant_channels'].values()), 'criteria':case['criteria'], 'unknownBoundaries':case['unknown_boundaries'], 'runtimeEvidenceRuns':0, 'timingSamples':0})
for item in all_anchors:
    fixed = source_map[item['source_id']]
    path = T / item['path']
    assert item['path'] == fixed['path'] and item['sha256'] == fixed['sha256'] == sha(path)
    lines = path.read_text(encoding='utf-8-sig').splitlines()
    assert len(lines) == fixed['line_count'] and 1 <= item['start'] <= item['end'] <= len(lines)
    anchor_rows.append({**item, 'selectedTextSha256':hashlib.sha256('\n'.join(lines[item['start']-1:item['end']]).encode('utf-8')).hexdigest(), 'lineRangeExists':True})
assert len(all_anchors) == 55
receipt = read(T / 'inputs/static_receipt.json')
assert receipt['runtimeScenariosExecuted'] == []
for source_id, name in [('f10_java','RoadTestLog.java'),('f1_java','SrLogStore.java')]:
    matches = [x for x in receipt['currentInputs'] if x['path'].endswith('/'+name)]
    assert len(matches) == 1 and matches[0]['sha256'] == source_map[source_id]['sha256']
imports = sorted({node.names[0].name for node in tree.body if isinstance(node, ast.Import)})
assert not set(imports) & {'subprocess','socket','urllib','requests','http'}
explicit_opens = []
for node in ast.walk(tree):
    if isinstance(node, ast.Call) and isinstance(node.func, ast.Attribute) and node.func.attr == 'open':
        mode = ast.literal_eval(node.args[0]) if node.args else 'r'
        explicit_opens.append({'line':node.lineno,'mode':mode})
        assert mode == 'rb'
save('DEFINITION-REVIEW.json', {'status':'reviewed-actual-fixed-definitions', 'verifierSha256':sha(T/'verify_logging_evidence.py'), 'schemaSha256':sha(T/'evidence.schema.json'), 'caseCount':9, 'anchorCount':55, 'fixedSnapshotCount':6, 'keywordsInActualSchema':sorted(seen_keywords), 'supportedButUnusedKeywords':sorted(constants['SCHEMA_KEYS']-seen_keywords), 'allActualKeywordsHaveReviewedValidatorBranches':True, 'schemaObjectDefinitions':object_count, 'directLocalReferenceCount':reference_count, 'referenceSiblingKeywordsAbsent':True, 'openCalls':explicit_opens, 'imports':imports, 'cases':case_rows, 'anchors':anchor_rows, 'runtimeDataBranchExecuted':False, 'behavior':'unverified', 'performance_threshold':'unknown', 'performance':'unverified', 'note':'Structural definitions and full source reading do not prove the nine runtime scenarios; open Spec finding is recorded separately.'})
print(json.dumps({'status':'reviewed-actual-fixed-definitions','cases':9,'anchors':55,'fixedSnapshots':6,'schemaKeywords':len(seen_keywords),'runtimeDataBranchExecuted':False}))
