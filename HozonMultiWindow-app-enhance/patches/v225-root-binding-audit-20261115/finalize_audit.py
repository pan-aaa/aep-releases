"""Rebind reviewed changes and seal this audit locally. No reviewed script execution."""
from pathlib import Path
import ast
import copy
import hashlib
import json

P = Path(__file__).resolve().parent
R = P.parents[1]
I = R / 'patches/v225-mainline-integration-20261115'

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')

original = json.loads((P / 'BOUND-INPUTS.json').read_bytes())
verification = json.loads((P / 'STATIC-VERIFICATION.json').read_bytes())
assert verification['unauthorizedChanges'] == verification['deletions'] == []
expected_changed = {
    'patches/v225-mainline-integration-20261115/finalize_business.py': '7a97fb672bc10ae31c9b5ce1cf8c9b082f0057551f0281f94fee369ff47494f3',
    'patches/v225-mainline-integration-20261115/prepare_final_review.py': '6040014c82b0ca3c7304a745c7aca990893354f29e1a5bbb514d578b63690d6b',
}
bound = copy.deepcopy(original)
for rel, row in original.items():
    path = R / rel
    expected = expected_changed.get(rel, row['sha256'])
    assert sha(path) == expected, 'Unexpected drift: ' + rel
    if rel not in expected_changed:
        assert path.stat().st_size == row['bytes']
    bound[rel] = dict(bytes=path.stat().st_size, sha256=expected)

historical = I / 'history/root-binding-before-review-fix-20261115/finalize_business.py'
assert sha(historical) == original['patches/v225-mainline-integration-20261115/finalize_business.py']['sha256'] == 'ccc5ec28956c71640cc66e5938b1ba94493b760ec225ed1873942a56571feac6'
old_tree = ast.parse(historical.read_bytes())
new_tree = ast.parse((I / 'finalize_business.py').read_bytes())
count = 0
for node in ast.walk(old_tree):
    if isinstance(node, ast.Constant) and node.value == 'docs/music-delegate-schema.md':
        node.value = 'scripts/export_delegate.py'
        count += 1
assert count == 1 and ast.dump(old_tree) == ast.dump(new_tree)
exporter_tree = ast.parse((R / 'scripts/export_delegate.py').read_bytes())
assert any(isinstance(node, ast.FunctionDef) and node.name == 'parse_line' for node in exporter_tree.body)
assert all(any(isinstance(node, ast.Assign) and any(isinstance(target, ast.Name) and target.id == name for target in node.targets)
    for node in exporter_tree.body) for name in ('FIELDS', 'RESULTS'))
delegate_paths = []
for node in ast.walk(new_tree):
    if isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and node.func.id == 'dict':
        for keyword in node.keywords:
            if keyword.arg in ('musicDelegateSchema', 'musicDelegateExporter'):
                value = keyword.value.args[0].right
                assert isinstance(value, ast.Constant)
                delegate_paths.append(value.value)
assert delegate_paths == ['scripts/export_delegate.py', 'scripts/export_delegate.py']
assert verification['prospectiveBusinessSnapshotFiles'] == 279
assert all(path in original for path in delegate_paths)

extra_paths = [historical, I / 'ROOT-BINDING-ATTEMPTS.md', I / 'receive_final_review.py',
    R / 'patches/v225-release-preparation-20261115/ROOT-BINDING-CONTRACT.md',
    R / 'patches/v225-release-freeze-20261115/freeze_inputs.py']
for path in extra_paths:
    rel = path.relative_to(R).as_posix()
    bound[rel] = dict(bytes=path.stat().st_size, sha256=sha(path))
assert bound['patches/v225-mainline-integration-20261115/receive_final_review.py']['sha256'] == '84f78888eef1c639fa17d69b10191ea428ecbff900e27d12fb2a84a2d182750f'
ast.parse((I / 'receive_final_review.py').read_bytes())
assert sha(R / 'docs/media-v225-v224-comparison.md') == '06b774c8bfde09e1a5104c529ca7f01a6af39277422f064823afd7e1a822927a'
for name in ('V225-METADATA-BINDING.json', 'ROOT-PARAMETERS.json', 'METADATA-APPLICATION.json',
             'metadata-before', 'FINAL-REVIEW-PINS.json', 'FINAL-REVIEW-RECEPTION.json'):
    assert not (I / name).exists(), 'Root helper started before audit completion: ' + name
for rel, row in bound.items():
    path = R / rel
    assert path.stat().st_size == row['bytes'] and sha(path) == row['sha256'], 'Final drift: ' + rel
save('CURRENT-BOUND-INPUTS.json', bound)
save('RECHECK.json', dict(
    status='ROOT-BINDING-01-closed-before-execution', originalFindingPriority='P2',
    initialFinalizerSha256=sha(historical), currentFinalizerSha256=sha(I / 'finalize_business.py'),
    astChange='Only one docs/music-delegate-schema.md constant changed to scripts/export_delegate.py; comments omitted by AST.',
    delegateRolePaths=delegate_paths, bothDelegateRolesInOriginalSnapshot=True,
    readableSchemaStillPinnedAsEvidence=True, originalLoaderAndInventoryUnchanged=True,
    prospectiveBusinessSnapshotFiles=279, oldBindingAttemptExecuted=False,
    productionInputsChangedByReview=False, otherInitialBoundInputsUnchanged=True,
    initialBoundInputs=len(original), currentBoundInputs=len(bound), allCurrentBoundInputsRehashed=True))
report = P / 'REPORT.md'
assert not report.exists()
report.write_bytes((P / 'REVIEW.md').read_bytes())
evidence_names = ('REVIEW.md', 'REPORT.md', 'BOUND-INPUTS.json', 'CURRENT-BOUND-INPUTS.json',
    'STATIC-VERIFICATION.json', 'RECHECK.json', 'audit_binding.py', 'finalize_audit.py')
evidence = {name: sha(P / name) for name in evidence_names}
scripts = {name: bound['patches/v225-mainline-integration-20261115/' + name]
    for name in ('finalize_business.py', 'apply_metadata.py', 'prepare_final_review.py', 'receive_final_review.py')}
save('RESULT.json', dict(
    scope='v225-root-business-binding-and-metadata-helper-independent-static-audit',
    reviewDate='2026-11-15', status='passed-static-after-execution-preventing-fix',
    counts=dict(P1=0, P2=0),
    axes=dict(Standards=dict(openFindings=0), Spec=dict(openFindings=0)), findings=[],
    closedFindings=[dict(id='ROOT-BINDING-01', priority='P2', status='closed-before-execution',
        initialSha256=sha(historical), fixedSha256=sha(I / 'finalize_business.py'),
        basis='Both permitted delegate roles bind the same actual executable schema/exporter already in original inventory and snapshot; readable docs pinned separately.')],
    reviewedScripts=scripts, comparison=dict(path='docs/media-v225-v224-comparison.md',
        sha256='06b774c8bfde09e1a5104c529ca7f01a6af39277422f064823afd7e1a822927a', runtimeOverclaimFound=False),
    generationSha256=verification['generationSha256'], javaSources=47, generatedClasses=207,
    actualHostDefinitions=11312, sdkDefinitions=6270, fullProductionInventory=14729,
    changedFrozenInputs=45, newProductionInputs=5, unauthorizedChanges=[], deletions=[],
    prospectiveBusinessSnapshotFiles=279, cumulativeChangesAgainst1857=248,
    missingTrustedPreimages=[], originalReleaseGatesUnchanged=True,
    metadataCandidatesNotYetMaterialized=True, helpersExecutedByReviewer=False,
    metadataAppliedByReviewer=False, productionWrites=False, unitTestsRun=False,
    simulatedRows=False, deviceOperations=0, gitWrites=False, generatorExecutions=0,
    fullBuildStarted=False, releaseApproved=False, runtimeVerified=False,
    originalInputs=len(original), finalBoundInputs=len(bound), evidence=evidence))
print(json.dumps(dict(status='finalized', resultSha256=sha(P / 'RESULT.json'),
    reviewSha256=sha(P / 'REVIEW.md'), reviewedScripts=scripts, counts=dict(P1=0, P2=0))))
