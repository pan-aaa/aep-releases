"""Read the sealed freeze candidate and inspect AST/origins without invoking it."""
from pathlib import Path
import ast,hashlib,json

P=Path(__file__).resolve().parent
R=P.parents[1]
C=R/'patches/v223-release-freeze-20261113'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_bytes())

assert sha(C/'freeze_inputs.py')=='e2127a1b424dad5842650b4c60e2641cf7deb4d93e1587b509fa2d4865f2ed49'
assert sha(C/'MANIFEST.json')=='2f58234f809b2b8cc6b93a7a5994e3942de62c6f1639df3a44967420efb98a09'
assert sha(C/'SEAL.json')=='aa95a9dbd9a2e83fa8689aaaec36bbe282496e004a5d89b7a66c2045a6a7aa2e'
seal=read(C/'SEAL.json');manifest=read(C/'MANIFEST.json')['files']
assert seal['files']==len(manifest)==17 and seal['bytes']==sum(row['bytes'] for row in manifest.values())==177543
assert sha(C/'RESULT.json')==seal['resultSha256']
assert {p.relative_to(C).as_posix() for p in C.rglob('*') if p.is_file() and p.name not in {'MANIFEST.json','SEAL.json'}}==set(manifest)
for name,row in manifest.items():
    p=C/name
    assert sha(p)==row['sha256'] and p.stat().st_size==row['bytes'],name
origins=read(C/'ORIGINS.json')['files']
assert len(origins)==6
for name,row in origins.items():
    assert sha(R/name)==sha(C/'sources'/name)==row['sha256']
    assert (R/name).stat().st_size==row['bytes']

source=(C/'freeze_inputs.py').read_text(encoding='utf-8')
tree=ast.parse(source)
functions={n.name:n for n in tree.body if isinstance(n,ast.FunctionDef)}
def segment(name):return ast.get_source_segment(source,functions[name])
def literals(node):return {n.value for n in ast.walk(node) if isinstance(n,ast.Constant) and isinstance(n.value,str)}
constants={n.targets[0].id:ast.literal_eval(n.value) for n in tree.body
    if isinstance(n,ast.Assign) and len(n.targets)==1 and isinstance(n.targets[0],ast.Name) and isinstance(n.value,ast.Constant)}
assert constants['MAX_READERS']==8 and constants['REVISION']=='V2.0.23'
assert constants['GENERATION_SHA']=='206a192a607f9082039ce5260bdf8f3c3292bde0c48b6d27275cd0f97d4c1ea8'
assert constants['VALIDATION_SHA']=='d9500409584bc02ad1cebe40fb35bb7e045f744495a35fd591f509c9e168dd0a'
assert constants['BUSINESS_BINDING_SHA']=='2d5b7f311ad23eafec5e36e8576ba1a407b6ddd0d3af53e443e39531dca7588d'
assert constants['BUILD_OWNER']=='01a1b52c-b023-7ea1-a393-445e36c96569'
assert {'metadata-application-sha','final-release-inputs-sha','final-production-snapshot-sha',
        'review-result-sha','review-seal-sha','approve','freeze','check'}<=literals(functions['parser_for_cli'])

# Compare each inventory glob and exact decoded exclusion against the immutable original AST.
old_contract=ast.parse((C/'sources/scripts/release_contract.py').read_bytes())
old_reverify=ast.parse((C/'sources/scripts/reverify_release.py').read_bytes())
old_current=next(n for n in old_contract.body if isinstance(n,ast.FunctionDef) and n.name=='current_inputs')
old_inventory=next(n for n in old_reverify.body if isinstance(n,ast.FunctionDef) and n.name=='inventory')
new_inventory=functions['inventory_paths']
def glob_calls(node):
    return [ast.literal_eval(n.args[0]) for n in ast.walk(node) if isinstance(n,ast.Call)
            and isinstance(n.func,ast.Attribute) and n.func.attr=='rglob' and n.args and isinstance(n.args[0],ast.Constant)]
assert glob_calls(old_current)==glob_calls(new_inventory)==['*']
expected_patterns=[('target/java','*.java'),('scripts','*.py'),('metadata','*.json')]
old_patterns=next(n for n in ast.walk(old_inventory) if isinstance(n,ast.List) and len(n.elts)==3 and all(isinstance(e,ast.Tuple) for e in n.elts))
new_patterns=next(n for n in ast.walk(new_inventory) if isinstance(n,ast.List) and len(n.elts)==3 and all(isinstance(e,ast.Tuple) for e in n.elts))
assert ast.literal_eval(old_patterns)==ast.literal_eval(new_patterns)==expected_patterns
old_exclusion=next(n for n in ast.walk(old_current) if isinstance(n,ast.Set))
new_exclusion=next(n for n in ast.walk(new_inventory) if isinstance(n,ast.Set))
assert ast.literal_eval(old_exclusion)==ast.literal_eval(new_exclusion)=={'build','dist','__pycache__'}

# The semantic review below is manual; these AST checks bind its mutation and command surface.
writes=[ast.get_source_segment(source,n) for n in ast.walk(tree) if isinstance(n,ast.Call)
        and isinstance(n.func,ast.Attribute) and n.func.attr in {'write_bytes','write_text','open'}]
assert writes==["path.open('rb')", "located(name, P).open('xb')",'path.write_bytes(encode(plan))'],writes
subprocess_calls=[n for n in ast.walk(tree) if isinstance(n,ast.Call) and isinstance(n.func,ast.Attribute)
                  and isinstance(n.func.value,ast.Name) and n.func.value.id=='subprocess']
assert len(subprocess_calls)==1
assert ast.literal_eval(subprocess_calls[0].args[0])==['git','rev-parse','HEAD']
validate=segment('validate');main=segment('main');review=segment('verify_review');metadata=segment('verify_metadata')
assert validate.count('inventory()')==2 and 'actual == before == expected_inputs' in validate
assert 'check_changes(plan, history, current=decoded)' in validate
assert all(name+'(' in validate for name in ('check_feature_generation','check_historical_hosts','verify_versions'))
assert "require(all(supplied), 'Root must supply all five final SHA256 pins')" in main
assert "plan['reviewed'] = True" in main and "== {'metadata/release-plan.json'}" in main
assert "result['freezeDriverReviewed'] is True" in review
assert "read(V / 'PRODUCTION-SNAPSHOT.json')['inputs'] == final_inputs" in review
assert "('freeze_inputs.py', 'MANIFEST.json', 'SEAL.json')" in review
assert "before.keys() == final_inputs.keys()" in metadata and "== METADATA" in metadata
assert "snapshot.keys() == prior.keys()" in metadata
assert not any((C/name).exists() for name in ('REVIEW-RECEIPT.json','FREEZE.json'))
check=read(C/'PREPARATION-CHECK.json')
assert check['realHelpExitCode']==0 and check['fullInventoryExecuted'] is False
assert sha(C/'driver-help.stdout.txt')==check['helpStdoutSha256']
assert sha(C/'driver-help.stderr.txt')==check['helpStderrSha256']

result={'status':'passed-static-semantics-and-origin-review','candidateDriverSha256':sha(C/'freeze_inputs.py'),
 'candidateManifestSha256':sha(C/'MANIFEST.json'),'candidateSealSha256':sha(C/'SEAL.json'),
 'payloadFiles':17,'payloadBytes':177543,'unchangedOriginScripts':6,
 'inventoryEquivalence':{'decodedGlob':'*','decodedExclusion':['build','dist','__pycache__'],
     'otherGlobs':expected_patterns,'hash':'SHA256-current-raw-bytes-streamed-1MiB','maximumReaders':8,
     'allFilesPathChecked':True,'duplicateKeysRejected':True,'keySetReenumerated':True,
     'noDigestCacheOrMtimeShortcut':True,'workerExceptionsPropagate':True,
     'beforeAndAfterFullHashRequired':True,'oldProductionInventoryNotModified':True,
     'equivalenceBasis':'same path predicate, relative POSIX keys and SHA256 byte sequence; static source comparison',
     'parallelInventoryExecutedByReviewer':False,'atomicFilesystemSnapshotProved':False},
 'manualSemanticReview':{'approveRequiresFivePins':True,'finalReviewListManifestAndDoubleAxisRequired':True,
     'driverManifestSealMustBeInReviewPins':True,'completeUnapprovedInventoryMatchesIndependentSnapshot':True,
     'metadataApplicationOnlyTwoExpectedFiles':True,'businessSnapshotAepOmissionHandledByFullInventory':True,
     'businessGenerationValidationReadbacksBound':True,'original1857MethodAndOutsideContractsRetained':True,
     'onlyProductionMutationReviewedFlag':True,'approvalAndFreezeCreateExclusiveFiles':True,
     'freezeAndCheckRevalidateInputsAndEvidence':True,'fixedSingleBuilder':True,
     'noBuildOrDeviceCommand':True,'gitOnlyReadHeadInFreeze':True,
     'runtimeAndCrossAppSuccessNotClaimed':True},
 'releaseModesExecuted':False,'productionWritten':False,'gitUsed':False,'unitTestsRun':False,
 'syntheticInputsUsed':False,'fullProductionInventoryReadByThisScript':False}
(P/'FREEZE-DRIVER-REVIEW.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result,ensure_ascii=False),flush=True)
