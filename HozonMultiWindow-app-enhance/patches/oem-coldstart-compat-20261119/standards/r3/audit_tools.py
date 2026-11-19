"""Read-only narrow review receipt for four sealed root tools; never executes them."""
from pathlib import Path
import ast
import hashlib
import json

R = Path(__file__).resolve().parents[4]
O = Path(__file__).resolve().parent
P = R / 'patches/oem-coldstart-compat-mainline-20261120'
A = O.parents[1] / 'author-r3'
TOOLS = {
    'integrate.py': '11980606d85a84a53ff0f1c4ebdeb2fe69224eb7472d79f31fcdb028dad8b383',
    'prepare_validation.py': '2884e39a8a73dd29a9bc810e43be6938ca7d39b48f0e28ebaacbbbab70618ab1',
    'prepare_commit.py': '0cf944d4b72f33b9069876831df47d2fa50f49d60576ebe175df93f9dead4f26',
    'verify_commit.py': 'acc23b86e6d9a098322819b17bcd2c106ea0a5461f0645e40bbd90a859111391',
}
pins = {}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def pin(path, expected=None):
    path = path.resolve()
    data = path.read_bytes()
    assert expected is None or sha(data) == expected, str(path)
    pins[path.relative_to(R).as_posix()] = dict(path=path.relative_to(R).as_posix(),
        bytes=len(data), sha256=sha(data))
    return data


def read(path, expected=None):
    return json.loads(pin(path, expected))


trees = {}
for name, digest in TOOLS.items():
    trees[name] = ast.parse(pin(P / name, digest))
integrate = pin(P / 'integrate.py').decode()
assert "A = R / 'patches/oem-coldstart-compat-20261119/author-r3'" in integrate
assert "SOURCE_SEAL = '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d'" in integrate
assert "folder = R / 'patches/oem-coldstart-compat-20261119' / axis / 'r3'" in integrate
assert "check_pins([baseline['carriedInventory']])" in integrate
assert "assert before_inputs == read(R / baseline['carriedInventory']['path'])" in integrate
assert "review_pins += reviews('TOOLS-RESULT.json'" in integrate
assert "pins_path = R / result['inputPinsFile']" in integrate
assert 'assert pins_path.parent.resolve() == folder.resolve()' in integrate
assert "assert semantic == audit['strictCanonicalChanged']" in integrate
assert "assert sha(backup) == original[relative] == row['beforeSha256']" in integrate
baseline = read(P / 'BASELINE.json')
assert baseline['head'] == '2eb23e0aa1793c684a035aeeeb38e3f3a490fc73'
carried = baseline['carriedInventory']
previous = pin(R / carried['path'], carried['sha256'])
assert len(previous) == carried['bytes']
before = read(P / 'PRODUCTION-INPUTS-BEFORE.json')
assert before == json.loads(previous) and len(before) == baseline['inputCount'] == 14737

# Fresh read-only inventory reconstruction is independent of executing any root tool.
inventory = {}
decoded = R / 'target/decoded'
for path in decoded.rglob('*'):
    if path.is_file() and not any(part in {'build', 'dist', '__pycache__'} for part in path.relative_to(decoded).parts):
        inventory[path.relative_to(R).as_posix()] = sha(path.read_bytes())
for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
    for path in (R / folder).rglob(pattern):
        inventory[path.relative_to(R).as_posix()] = sha(path.read_bytes())
assert inventory == before
preservation = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
assert len(preservation['unrelatedFiles']) == 3
for relative, row in preservation['unrelatedFiles'].items():
    data = (R / relative).read_bytes()
    assert sha(data) == row['sha256'] and len(data) == row['bytes']
for relative in [
    'scripts/regenerate_features.py', 'scripts/regenerate_logging.py', 'scripts/release_contract.py',
    'scripts/snapshot_log_methods.py', 'scripts/smali_static_checks.py', 'scripts/verify_release.py',
    '.tools/app-enhance/scripts/aep_runtime.py',
    'patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py',
    'patches/selected-observation-lifecycle-candidate-20261112-r2/support/platform_abi.py',
    'patches/neta-source-static-20261119/validate_candidate_r2.py',
    'patches/neta-upstream-compat-mainline-20261119/INTEGRATION.json',
    'metadata/local-tools.json', 'metadata/release-plan.json', 'metadata/aep.json']:
    data = pin(R / relative)
    if relative.endswith('.py'):
        ast.parse(data)
template = R / 'patches/neta-upstream-compat-mainline-20261119/regenerate_features_relative.py'
pin(template, '28430e6a7e0d87bbde272f3057014aef8c1f8ffb84b663de995093b92bd2b24c')
pin(A / 'SOURCE-SEAL.json', '76e59a9059be1e77dfefb9ab23b28745cdaea41c453a72396b31125c6ab29d6d')
tool_seal = read(A / 'TOOL-SEAL.json', '29fbefd9f79ff5f4ca0a2d430459db38d83e094ac7795d25c067e6a22e71a3f7')
for row in tool_seal['tools']:
    pin(R / row['path'], row['sha256'])


def selected_ast(path, names):
    nodes = [node for node in ast.parse(pin(path)).body if isinstance(node, ast.FunctionDef) and node.name in names]
    assert {node.name for node in nodes} == names
    return [ast.dump(node, include_attributes=False) for node in nodes]


assert selected_ast(R / '.tools/app-enhance/scripts/aep_runtime.py', {'uncomment', 'canonical_smali'}) == selected_ast(
    R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support/aep_runtime.py', {'uncomment', 'canonical_smali'})
pin(Path(__file__))
verified = dict(rootTools=4, allExactSealedHashes=True, allPythonSourcesParsed=True,
    completeProductionBaselineHashesIndependentlyVerified=14737,
    baselineBoundToPreviousFinalInventory=True, unchangedPreviousHeadRequired=True,
    sourceSealAndReviewDirectoriesBoundToR3=True, bothAxesAcceptedPinCoverageRequired=True,
    applicationLimitedToTwoJavaThreeHostsAndFourConfigurationHashBindings=True,
    generationAdapterFixedAndOnlyTwoRelativeClassArgvBindings=True,
    formalGenerationUsesInstallAndUnchangedOriginalGuards=True,
    strictCanonicalDeltasIndependentlyRecomputedInInspect=True,
    executableFamilyChangesLimitedToSourceRuntimeAndOemConnectionRecovery=True,
    installedThreeHostSdkApi28ValidationPolicyRetained=True,
    actualProductionValidatorBytesPendingProductionReception=True,
    trustedHostPreimageRequiredBeforeNewReleaseOverlay=True,
    exactMethodAndOutsideMethodDeltasRequired=True,
    releasePlanLimitedToAllowedChangesAndGenerationReference=True,
    cumulativeHistoricalAndVersionGatesRetained=True,
    boundedTextCommitManifestAndExactGitBlobChecks=True,
    unrelatedFilesPreserved=3, toolsExecutedByReviewer=0,
    testsRun=False, generationRunByReviewer=False, productionWrites=False, deviceOperations=0)


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


save(O / 'TOOLS-INPUT-PINS.json', dict(inputs=sorted(pins.values(), key=lambda row: row['path']),
    transitiveProductionInputs=dict(manifest=(P / 'PRODUCTION-INPUTS-BEFORE.json').relative_to(R).as_posix(),
        independentlyVerified=14737), verified=verified))
save(O / 'TOOLS-RESULT.json', dict(accepted=True, findings=[], counts=dict(P1=0, P2=0, P3=0),
    inputPinsFile=(O / 'TOOLS-INPUT-PINS.json').relative_to(R).as_posix(),
    inputPinsSha256=sha((O / 'TOOLS-INPUT-PINS.json').read_bytes()), inputPinsCount=len(pins),
    inputPinsArrayKey='inputs', tools=TOOLS, verified=verified,
    boundary='Narrow manual source review plus AST parsing, exact hashes, pure parser equality and read-only full baseline hashing. No root tool, generator, validator, Git mutation, application, APK build or device operation executed.'))
print(json.dumps(dict(status='r3_four_root_tools_accepted', inputPinsCount=len(pins),
    resultSha256=sha((O / 'TOOLS-RESULT.json').read_bytes()),
    inputPinsSha256=sha((O / 'TOOLS-INPUT-PINS.json').read_bytes()), verified=verified)))
