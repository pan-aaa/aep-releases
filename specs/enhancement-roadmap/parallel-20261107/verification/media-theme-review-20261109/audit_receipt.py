"""Read-only production audit; write snapshots and a review receipt in this directory only."""
from pathlib import Path
from datetime import datetime
import difflib
import hashlib
import json
import os
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
PATCH = ROOT / 'patches/theme-next-20261109'
SDK = Path('C:/Users/W/AppData/Local/Android/Sdk/sources/android-36.1')
sys.path.insert(0, str(ROOT / 'scripts'))
from reverify_release import inventory


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    return digest(path.read_bytes())


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def write(relative, data):
    path = (HERE / relative).resolve()
    if not path.is_relative_to(HERE):
        raise ValueError('Output escapes review directory')
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data if isinstance(data, bytes) else data.encode('utf-8'))
    return path


def write_json(relative, value):
    return write(relative, json.dumps(value, ensure_ascii=False, indent=2) + '\n')


def require(value, message):
    if not value:
        raise ValueError(message)


def rel(path):
    return Path(os.path.relpath(path, ROOT)).as_posix()


def main():
    require(not (HERE / 'INDEPENDENT-REVIEW.json').exists(), 'Preserve completed review')
    current = inventory()
    production_path = PATCH / 'production-verification.json'
    production = read(production_path)
    reception = read(PATCH / 'RECEPTION.json')
    require(production['status'] == 'passed' and production['inputs'] == current,
            'Final production receipt does not equal current full inventory')
    require(not production['runtimeVerified'] and not production['unitTestsRun'], 'Wrong verification boundary')
    require(production['featureClasses'] == 94 and production['themeColorFixIncluded'], 'Theme generation missing')
    old_approval = ROOT / reception['supersedesApproval']['path']
    require(sha(old_approval) == reception['supersedesApproval']['sha256'], 'Old approval modified')
    plan = read(ROOT / 'metadata/release-plan.json')
    require(plan['enhancementRevision'] == 'V2.0.12' and not plan['reviewed'], 'Wrong pre-approval plan')

    base = reception['inputsBefore']
    delta = {p for p in base.keys() | current.keys() if base.get(p) != current.get(p)}
    java_paths = {'target/java/com/hozonauto/netahome/dockcard/media/' + n
                  for n in ['SmallLyricView.java', 'LyricHost.java']}
    smali_paths = {'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/' + n
                   for n in ['SmallLyricView.smali', 'LyricHost.smali', 'LyricHost$Rebind.smali']}
    expected_delta = java_paths | smali_paths | {'metadata/aep.json', 'metadata/release-plan.json'}
    require(delta == expected_delta, 'Unexpected production change outside two Java/generated classes/metadata')
    require(not base.keys() - current.keys(), 'Production input deleted')
    require(set(production['themeDelta']) == delta, 'Final delta receipt differs')
    for p, record in production['themeDelta'].items():
        require(record == {'beforeSha256': base[p], 'afterSha256': current[p]}, 'Theme delta hash differs: ' + p)

    diffs = []
    for p in sorted(java_paths):
        before_path = PATCH / 'before' / p
        before, after = before_path.read_bytes(), (ROOT / p).read_bytes()
        require(digest(before) == reception['writes'][p]['beforeSha256'] == base[p], 'Bad Java baseline: ' + p)
        require(digest(after) == reception['writes'][p]['afterSha256'] == current[p], 'Bad current Java: ' + p)
        write('snapshots/before/' + p, before)
        write('snapshots/after/' + p, after)
        diffs.extend(difflib.unified_diff(before.decode('utf-8').splitlines(True),
                                         after.decode('utf-8').splitlines(True),
                                         fromfile='before/' + p, tofile='after/' + p))
    write('TWO-JAVA.diff', ''.join(diffs))

    verification_path = PATCH / 'verification.json'
    verification = read(verification_path)
    combined_path = ROOT / verification['report']
    require(verification['status'] == 'passed', 'Combined pointer not passed')
    require(sha(combined_path) == verification['sha256'] ==
            '02991a58344a5de6579a174649f1c87d16976e943efa035f08d1c1bfbd2cd59e', 'Combined report changed')
    combined = read(combined_path)
    require(combined['status'] == 'passed' and combined['checkedClasses'] == 102, 'Combined ABI report failed')
    require(not combined['staticChecks']['errors'] and not combined['staticChecks']['unresolvedInheritedMembers'],
            'Combined ABI errors')
    require(all(current[p] == h for p, h in combined['inputs'].items()), 'Combined production inputs changed')
    feature_path = ROOT / combined['featureReport']
    require(sha(feature_path) == combined['featureReportSha256'] ==
            '4622db6d071f0dac7993d0afa23c20ea329b228ac1a3287accdd659d1fce6146', 'Generation report changed')
    require(plan['featureGeneration'] == {'report': rel(feature_path), 'sha256': sha(feature_path)},
            'Release plan does not use reviewed generation')
    feature = read(feature_path)
    require(feature['status'] == 'passed' and feature['installed'] and feature['inputsUnchanged']
            and not feature['stubInDex'], 'Central generation failed')
    require(len(feature['generated']) == len(feature['dexClasses']) == 94, 'Feature closure differs')
    require(all(c['exitCode'] == 0 for c in feature['commands'] + combined['commands']), 'Upstream command failed')
    tracked = feature['sources'] + feature['hostContracts'] + feature['preservedHostClasses'] + [feature['configuration']]
    require(all(current[row['path']] == row['sha256'] for row in tracked), 'Generation sources/hosts/config changed')
    for row in feature['generated']:
        require(current[row['path']] == row['sha256'] == sha(ROOT / row['generatedPath']),
                'Installed generated class differs: ' + row['path'])
    for row in feature['classInputs']:
        require(sha(ROOT / feature['work'] / row['path']) == row['sha256'], 'Compiled class input changed')
    for row in feature['compileOnlyStubs'] + feature['dex']:
        require(sha(ROOT / row['path']) == row['sha256'], 'Compile-only stub or feature DEX changed')
    combined_dex = combined_path.parent / 'combined.dex'
    require(sha(combined_dex) == combined['assembledDexSha256'], 'Combined DEX changed')

    supporting = [
        'target/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java',
        'target/decoded/res/layout/dock_card_item_media.xml',
        'target/decoded/smali_classes2/com/hozonauto/commonbase/widget/HzTextView.smali',
        'target/decoded/smali_classes2/com/hozonauto/commonbase/widget/HzViewHelper.smali',
    ] + sorted(smali_paths)
    for p in supporting:
        write('snapshots/context/' + p, (ROOT / p).read_bytes())

    framework = []
    regions = {
        'android/widget/TextView.java': [(5605, 5609), (5649, 5652), (6994, 7023)],
        'android/view/ViewRootImpl.java': [(4487, 4564)],
        'android/view/ViewOverlay.java': [(280, 311), (334, 370)],
    }
    for p, spans in regions.items():
        data = (SDK / p).read_bytes()
        lines = data.decode('utf-8').splitlines()
        excerpt = '\n\n'.join('\n'.join(f'{n}: {lines[n-1]}' for n in range(a, b+1)) for a, b in spans) + '\n'
        write('evidence/sdk36.1/' + p + '.txt', excerpt)
        framework.append({'source': str(SDK / p), 'sha256': digest(data), 'lineRanges': spans,
                          'boundary': 'Local Android SDK 36.1 reference; vehicle framework not extracted.'})
    write_json('evidence/FRAMEWORK-SOURCES.json', framework)

    immutable = [production_path, PATCH / 'RECEPTION.json', PATCH / 'verification.json',
                 PATCH / 'prepare.py', PATCH / 'finalize.py', PATCH / 'verify_combined.py',
                 feature_path, combined_path, combined_dex, old_approval]
    immutable += [ROOT / row['path'] for row in feature['compileOnlyStubs'] + feature['dex']]
    immutable += [ROOT / row['generatedPath'] for row in feature['generated']]
    immutable += [ROOT / feature['work'] / row['path'] for row in feature['classInputs']]
    # Preserve copies of the controlling receipts, without relying on mutable maps or work logs.
    for p in [production_path, PATCH / 'RECEPTION.json', feature_path, combined_path]:
        write('evidence/receipts/' + p.parent.name + '-' + p.name, p.read_bytes())

    result = {
        'status': 'passed', 'at': datetime.now().astimezone().isoformat(),
        'productionInputs': len(current), 'themeChangedInputs': len(delta),
        'themePreservedInputs': sum(current.get(p) == h for p, h in base.items()),
        'cumulativeChangedInputs': len(production['changedProductionFiles']),
        'cumulativePreservedInputs': production['preservedProductionFiles'],
        'featureClasses': len(feature['generated']), 'combinedClasses': combined['checkedClasses'],
        'verifiedGenerationSourceRecords': len(tracked),
        'upstreamCommandsPassed': len(feature['commands']) + len(combined['commands']),
        'standardsBlockingFindings': 0, 'specBlockingFindings': 0,
        'runtimeVerified': False, 'unitTestsRun': False, 'fullBuildStarted': False,
        'scope': 'Two Java actual diff; final full production inventory and immutable generation/assembly chain.',
        'productionVerification': {'path': rel(production_path), 'sha256': sha(production_path)},
    }
    write_json('AUDIT.json', result)
    write_json('PRODUCTION-INPUTS.json', current)
    require(inventory() == current, 'Production changed during independent review')

    local = [p for p in HERE.rglob('*') if p.is_file()
             and p.name not in ['INDEPENDENT-REVIEW.json', 'MANIFEST.json', 'DELIVERY-CHECK.json']]
    artifacts = {rel(p): sha(p) for p in sorted(set(immutable + local))}
    require(not (set(artifacts) & set(current)), 'Production inputs duplicated in artifacts')
    require(all((ROOT / p).is_file() and sha(ROOT / p) == h for p, h in artifacts.items()),
            'Immutable review artifact changed')
    receipt = {
        'status': 'passed',
        'reviewType': 'independent existing builder chat; sequential standards and spec of exact two-Java theme diff; no new agents',
        'productionVerification': result['productionVerification'],
        'inputs': current, 'artifacts': artifacts,
        'standardsBlockingFindings': 0, 'specBlockingFindings': 0,
        'fullBuildStarted': False, 'unitTestsRun': False, 'runtimeVerified': False,
        'approvalScope': 'Mainline may receive the static review, then approve and issue a new freeze before the unique builder runs.',
    }
    review_path = write_json('INDEPENDENT-REVIEW.json', receipt)
    local = [p for p in HERE.rglob('*') if p.is_file() and p.name not in ['MANIFEST.json', 'DELIVERY-CHECK.json']]
    manifest_path = write_json('MANIFEST.json', {rel(p): sha(p) for p in sorted(local)})
    check = {'status': 'passed', 'reviewSha256': sha(review_path), 'manifestSha256': sha(manifest_path),
             'productionInputs': len(current), 'immutableArtifacts': len(artifacts),
             'manifestFiles': len(local), 'inventoryUnchanged': True,
             'runtimeVerified': False, 'unitTestsRun': False, 'fullBuildStarted': False}
    write_json('DELIVERY-CHECK.json', check)
    print(json.dumps({**result, 'reviewSha256': check['reviewSha256'],
                      'manifestSha256': check['manifestSha256'], 'immutableArtifacts': len(artifacts)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
