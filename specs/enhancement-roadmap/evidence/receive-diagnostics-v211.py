"""Accept the sole builder's completed V211 artifacts; do not rebuild or touch production."""
from datetime import datetime
from pathlib import Path
import hashlib
import json
import sys
import zipfile

REPO = Path(__file__).resolve().parents[3]
ROOT = REPO / 'HozonMultiWindow-app-enhance'
REPO = ROOT.parent
OWNER = REPO / 'specs/enhancement-roadmap/parallel-20261107/lyrics-incident-20261108/historical-owner/supply-candidate-20261108'
OUT = REPO / 'specs/enhancement-roadmap/evidence/diagnostics-v211-release.json'


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def sha(path):
    with path.open('rb') as source:
        return hashlib.file_digest(source, 'sha256').hexdigest()


result_path = OWNER / 'V211/RESULT.json'
result = read(result_path)
assert result['revision'] == 'V2.0.11' and result['releaseStarted'] and result['fullOfflineReleasePassed']
assert all(result[key] == 0 for key in ['entryExitCode', 'preFreezeExitCode', 'postFreezeExitCode', 'finalVerificationExitCode'])
assert not result['runtimeVerified'] and not result['deviceOperationsPerformed']
freeze_path = ROOT / 'patches/diagnostics-next-20261108/FREEZE.json'
assert sha(freeze_path) == result['freeze']['sha256'] == '92c6c8a7efc1449314f677a507cd80ca0b097a59364b218987583642ec4545a1'
frozen = read(freeze_path)
assert frozen['sourceCommit'] == '287ca0caf66f814eb76e20a81d55d8dfe0ff0542'
audit = Path(result['audit']).resolve()
assert audit.parent == (ROOT / '.work').resolve()
entry, final, build = [read(audit / n) for n in ['entry-result.json', 'final-verification.json', 'build-result.json']]
assert entry == result['entryResult'] and entry['buildId'] == build['buildId'] == result['buildId']
assert all(entry[k] == 0 for k in ['buildExitCode', 'finalVerificationExitCode', 'exitCode'])
assert build['exitCode'] == final['exitCode'] == final['independentStructureExitCode'] == 0
assert len(final['allDexExtracted']) == 3 and len(final['finalFeatureClasses']) == 92
assert len(final['fiveLoggerClasses']) == 5 and len(final['nativeLibrariesUnchanged']) == 9
assert not final['finalFeatureStaticChecks']['errors']
# The release report checks APK classes only. Resolve its inherited-platform
# references against the pinned SDK rather than treating them as product errors.
sys.path.insert(0, str(ROOT / 'scripts'))
from smali_static_checks import definition
support = REPO / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path.insert(0, str(support))
from platform_abi import contract
cfg = read(ROOT / 'metadata/local-tools.json')
generation = read(ROOT / '.work/feature-generation-mhz5rtqt/report.json')
sdk = Path(cfg['androidJar'])
assert sha(sdk) == generation['tools']['android']['sha256']
definitions = {}
for item in final['comparisons']:
    parsed = definition(Path(item['final']).read_bytes())
    definitions[parsed['owner']] = parsed
with zipfile.ZipFile(sdk) as archive:
    for name in archive.namelist():
        if name.endswith('.class'):
            parsed = contract(archive.read(name))
            definitions.setdefault(parsed['owner'], parsed)
def resolve(owner, member, seen=None):
    seen = set() if seen is None else seen
    if owner in seen or owner not in definitions:
        return None
    seen.add(owner)
    item = definitions[owner]
    if member in item['methods']:
        return owner, item['methods'][member]['declaration']
    for parent in [item['super'], *item['interfaces']]:
        found = resolve(parent, member, seen)
        if found:
            return found
    return None
inherited = []
for item in final['finalFeatureStaticChecks']['unresolvedInheritedMembers']:
    found = resolve(item['target'], item['member'])
    assert found and found[0].startswith('Landroid/'), item
    assert 'public' in found[1].split() and 'static' not in found[1].split(), item
    inherited.append({**item, 'resolvedOwner': found[0], 'declaration': found[1]})
assert final['identityAndCompatibilityUnchanged'] and final['historicalOutUnchanged']
assert not final['runtimeVerified'] and not entry['runtimeVerified']
assert all(i['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for i in final['comparisons'])
assert len(build['artifacts']) == len(result['artifacts']) == 4
build_artifacts = {str(Path(i['path']).resolve()): (i['size'], i['sha256']) for i in build['artifacts']}
receipt_artifacts = {str(Path(i['path']).resolve()): (i['size'], i['sha256']) for i in result['artifacts']}
assert len(build_artifacts) == len(receipt_artifacts) == 4
assert receipt_artifacts == build_artifacts
for item in result['artifacts'] + result['reports']:
    path = Path(item['path'])
    assert path.is_relative_to(ROOT) and path.exists()
    assert path.stat().st_size == item['size'] and sha(path) == item['sha256'], str(path)
    if item in result['artifacts']:
        assert path.parent == ROOT / 'out'
        assert (item['size'], item['sha256']) == build_artifacts[str(path.resolve())]
assert sha(Path(final['finalApk'])) == final['sha256']
old = read(OWNER / 'V210/RESULT.json')
for item in old['artifacts']:
    path = Path(item['path'])
    assert path.stat().st_size == item['size'] and sha(path) == item['sha256'], 'V210 artifact changed'
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
assert inventory() == frozen['inputs']
assert all(sha(ROOT / p) == expected for p, expected in frozen['evidence'].items())
value = {
    'status': 'passed', 'at': datetime.now().astimezone().isoformat(), 'revision': 'V2.0.11',
    'buildId': result['buildId'], 'builderReceipt': {'path': result_path.relative_to(REPO).as_posix(), 'sha256': sha(result_path)},
    'sourceCommit': frozen['sourceCommit'], 'freezeSha256': sha(freeze_path),
    'inputCount': len(frozen['inputs']), 'inputSetSha256': frozen['inputSetSha256'],
    'audit': audit.relative_to(ROOT).as_posix(), 'entryResult': entry,
    'finalVerificationSha256': sha(audit / 'final-verification.json'),
    'featureClasses': 92, 'artifacts': build['artifacts'], 'v210ArtifactsPreserved': True,
    'inheritedPlatformMemberResolution': inherited, 'sdkSha256': sha(sdk),
    'frozenInputsStillMatch': True, 'runtimeVerified': False, 'unitTestsRun': False,
    'boundary': 'Mainline received and rehashed completed offline release; no vehicle, pixels, audio or Unity consumer proof.',
}
with OUT.open('x', encoding='utf-8') as output:
    output.write(json.dumps(value, ensure_ascii=False, indent=2) + '\n')
print(json.dumps({'status': 'passed', 'receipt': str(OUT), 'buildId': result['buildId'], 'artifacts': build['artifacts']}, ensure_ascii=False))
