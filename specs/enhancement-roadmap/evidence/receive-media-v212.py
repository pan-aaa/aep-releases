"""Receive the completed V212 signed artifacts without rebuilding or touching frozen inputs."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import sys
import zipfile

REPO = Path(__file__).resolve().parents[3]
ROOT = REPO / 'HozonMultiWindow-app-enhance'
OUT = Path(__file__).with_name('media-v212-release.json')
FREEZE = ROOT / 'patches/theme-next-20261109/FREEZE.json'

def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))

def sha(path):
    with path.open('rb') as source:
        return hashlib.file_digest(source, 'sha256').hexdigest()

def require(value, message):
    if not value:
        raise ValueError(message)

require(len(sys.argv) == 2, 'Pass the unique completed release audit directory')
require(not OUT.exists(), 'Preserve the existing release receipt')
audit = Path(sys.argv[1]).resolve()
require(audit.parent == (ROOT / '.work').resolve(), 'Unexpected audit directory')
require(sha(FREEZE) == 'b13098b04327e79883de348421b3eaaa3487a4bcc3561d1ff669d6ba09f93447', 'Freeze changed')
frozen = read(FREEZE)
require(frozen['revision'] == 'V2.0.12' and frozen['themeColorFixIncluded'], 'Wrong release')
entry, final, build, invocation = [read(audit / name) for name in
    ['entry-result.json', 'final-verification.json', 'build-result.json', 'invocation.json']]
require(entry['buildId'] == build['buildId'] == invocation['buildId'], 'Build IDs differ')
require(all(entry[k] == 0 for k in ['buildExitCode', 'finalVerificationExitCode', 'exitCode']), 'Entry did not complete successfully')
require(build['exitCode'] == final['exitCode'] == final['independentStructureExitCode'] == 0, 'Final verification failed')
require(build['historicalOutUnchanged'] and build['protectedHostsUnchanged'], 'Build changed protected inputs')
require(len(final['allDexExtracted']) == 3 and len(final['finalFeatureClasses']) == 94, 'Final class closure differs')
require(len(final['fiveLoggerClasses']) == 5 and len(final['nativeLibrariesUnchanged']) == 9, 'Logger or native closure differs')
require(not final['finalFeatureStaticChecks']['errors'], 'Final DEX static errors')
require(final['identityAndCompatibilityUnchanged'] and final['historicalOutUnchanged'], 'Identity or history changed')
require(not final['runtimeVerified'] and not entry['runtimeVerified'], 'Unsupported runtime claim')
require(all(i['instructionsBranchesRegistersExceptionsAndFieldsMatch'] for i in final['comparisons']), 'Final instructions differ')

sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory
from smali_static_checks import definition
support = REPO / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
sys.path.insert(0, str(support))
from platform_abi import contract

cfg = read(ROOT / 'metadata/local-tools.json')
generation = read(ROOT / 'metadata/release-plan.json')['featureGeneration']
feature = read(ROOT / generation['report'])
sdk = Path(cfg['androidJar'])
require(sha(sdk) == feature['tools']['android']['sha256'], 'SDK changed')
definitions, final_classes = {}, {}
for row in final['comparisons']:
    path = Path(row['final'])
    text = path.read_bytes()
    parsed = definition(text)
    definitions[parsed['owner']] = parsed
    final_classes[parsed['owner']] = text.decode('utf-8')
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
for row in final['finalFeatureStaticChecks']['unresolvedInheritedMembers']:
    found = resolve(row['target'], row['member'])
    require(found and found[0].startswith('Landroid/'), 'Unresolved final SDK member: ' + str(row))
    require('public' in found[1].split() and 'static' not in found[1].split(), 'Wrong inherited member kind')
    inherited.append({**row, 'resolvedOwner': found[0], 'declaration': found[1]})

view = final_classes['Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;']
host = final_classes['Lcom/hozonauto/netahome/dockcard/media/LyricHost;']
require('setTextColors(II)V' in view and 'applyColors()V' not in view, 'Final lyric color setter missing')
require(host.count('->getCurrentTextColor()I') == 4 and host.count('->setTextColors(II)V') == 2,
        'Final initialization/preDraw title/subtitle color wiring differs')
require(len(build['artifacts']) == 4, 'Incomplete four-artifact closure')
for row in build['artifacts']:
    path = Path(row['path']).resolve()
    require(path.parent == ROOT / 'out' and path.stat().st_size == row['size'] and sha(path) == row['sha256'],
            'Artifact changed: ' + str(path))
require(sha(Path(final['finalApk'])) == final['sha256'], 'Final APK changed')
for row in read(Path(__file__).with_name('diagnostics-v211-release.json'))['artifacts']:
    path = Path(row['path'])
    require(path.stat().st_size == row['size'] and sha(path) == row['sha256'], 'V211 artifact changed')
require(inventory() == frozen['inputs'], 'Frozen production changed')
require(all(sha(ROOT / p) == expected for p, expected in frozen['evidence'].items()), 'Frozen evidence changed')
require(all(sha(Path(p)) == h for p, h in invocation['protectedHashes'].items()), 'Invocation input changed')
value = {'status': 'passed', 'at': datetime.now().astimezone().isoformat(), 'revision': 'V2.0.12',
    'buildId': entry['buildId'], 'sourceCommit': frozen['sourceCommit'], 'freezeSha256': sha(FREEZE),
    'inputCount': len(frozen['inputs']), 'inputSetSha256': frozen['inputSetSha256'],
    'audit': audit.relative_to(ROOT).as_posix(), 'entryResult': entry,
    'finalVerificationSha256': sha(audit / 'final-verification.json'), 'featureClasses': 94,
    'artifacts': build['artifacts'], 'v211ArtifactsPreserved': True,
    'themeColorFinalDexWiringVerified': True, 'inheritedPlatformMemberResolution': inherited,
    'sdkSha256': sha(sdk), 'frozenInputsStillMatch': True, 'runtimeVerified': False, 'unitTestsRun': False}
with OUT.open('x', encoding='utf-8') as output:
    output.write(json.dumps(value, ensure_ascii=False, indent=2) + '\n')
print(json.dumps({'status': 'passed', 'receipt': str(OUT), 'buildId': entry['buildId'], 'artifacts': build['artifacts']}, ensure_ascii=False))
