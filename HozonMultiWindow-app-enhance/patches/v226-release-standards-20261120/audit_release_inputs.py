"""Independent read-only V226 release standards inventory and original gate audit."""
import ast
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
import hashlib
import json
from pathlib import Path
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (load_plan, check_changes, check_feature_generation,
                              check_historical_hosts, verify_versions)


def sha(p):
    value = hashlib.sha256()
    with p.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            value.update(block)
    return value.hexdigest()


def read(p):
    return json.loads(p.read_bytes())


def selected():
    files = [p for p in (R / 'target/decoded').rglob('*') if p.is_file()
             and not any(s in {'build', 'dist', '__pycache__'}
                         for s in p.relative_to(R / 'target/decoded').parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        files.extend((R / folder).rglob(pattern))
    return sorted(files)


def inventory():
    files = selected()
    def one(p):
        assert p.resolve().is_relative_to(R) and not p.is_symlink()
        return p.relative_to(R).as_posix(), sha(p)
    with ThreadPoolExecutor(max_workers=8) as pool:
        result = dict(pool.map(one, files))
    assert len(result) == len(files) and files == selected()
    return dict(sorted(result.items()))


def verify_item(item):
    path = Path(item['path'])
    if not path.is_absolute():
        path = R / path
    assert sha(path) == item['sha256'], str(path)
    if 'bytes' in item:
        assert path.stat().st_size == item['bytes'], str(path)
    return str(path)


config = read(R / 'metadata/local-tools.json')
assert Path(sys.executable).resolve() == Path(config['python']).resolve()
head = subprocess.run(['git', '-c', 'core.longpaths=true', 'rev-parse', 'HEAD'], cwd=R,
                      check=True, capture_output=True, text=True).stdout.strip()
assert head == 'f19a37665a8f05a31930e355de61b36fcd0d0a94'
current = inventory()
assert len(current) == 14748
base = read(R / 'patches/oem-coldstart-compat-mainline-20261120/PRODUCTION-INPUTS-FINAL.json')
assert set(base) == set(current)
delta = sorted(k for k in current if base[k] != current[k])
assert delta == ['metadata/aep.json', 'metadata/release-plan.json']
review_path = R / 'patches/v226-local-release-20261120/REVIEW-INPUTS.json'
assert sha(review_path) == '205f198d2a6af0463fef9d67ee958a6cff8c693ccf69045dae3dea5ba8bc7256'
review = read(review_path)
assert review['inputs'] == current and review['reviewed'] is False
for name, expected in review['evidence'].items():
    assert sha(R / name) == expected, name

prep = read(R / 'patches/v226-local-release-20261120/PREPARATION.json')
for name, change in prep['metadataChanges'].items():
    before_path = R / 'patches/v226-local-release-20261120/before' / name
    assert sha(before_path) == change['beforeSha256'] == base[name]
    assert current[name] == change['afterSha256']
    before, after = read(before_path), read(R / name)
    fields = sorted(k for k in before.keys() | after.keys() if before.get(k) != after.get(k))
    assert fields == (['description'] if name.endswith('aep.json') else ['enhancementRevision'])
    if name.endswith('aep.json'):
        assert after['description'].endswith(before['description'].split('\n', 1)[1])
    else:
        assert before['enhancementRevision'] == 'V2.0.25' and after['enhancementRevision'] == 'V2.0.26'
        assert before['reviewed'] is after['reviewed'] is False

_, plan, previous = load_plan(ready=False)
assert plan['reviewed'] is False
verify_versions(plan, read(R / 'metadata/aep.json'))
decoded = {k[len('target/decoded/'):]: v for k, v in current.items() if k.startswith('target/decoded/')}
changes = check_changes(plan, previous, current=decoded)
features = check_feature_generation(plan)
protected, overlays = check_historical_hosts(plan)
assert len(changes) == 264 and len(features['sources']) == 50 and len(features['generated']) == 221
assert len(protected) == 14
work = R / '.work/feature-generation-pyuo0b52'
for item in features['classInputs']:
    assert sha(work / item['path']) == item['sha256'], item['path']
for item in features['dex']:
    verify_item(item)
assert len(features['classInputs']) == 221

application = read(R / 'patches/oem-coldstart-compat-mainline-20261120/APPLICATION.json')
for item in application['reviews']:
    verify_item(item)
for key in ('candidateManifest', 'candidateVerification', 'candidateGeneration', 'baseline'):
    verify_item(application[key])
pin_count = 0
historical_pin_count = 0
baseline_receipt = read(R / application['baseline']['path'])
verify_item(baseline_receipt['carriedInventory'])
before_application = read(R / baseline_receipt['carriedInventory']['path'])
assert read(R / 'patches/oem-coldstart-compat-mainline-20261120/PRODUCTION-INPUTS-BEFORE.json') == before_application
def verify_historical_item(item):
    global historical_pin_count
    name = item['path']
    # Upstream independent reviews intentionally pinned pre-application production.
    # Their current candidate payload is checked directly; superseded production
    # pins bind to the preserved, hashed baseline instead of pretending to be live.
    if name in current and current[name] != item['sha256']:
        assert before_application.get(name) == item['sha256'], name
        assert name in application['applied'] or name in delta or name.startswith('target/decoded/'), name
        historical_pin_count += 1
        return 'preserved-pre-application:' + name
    return verify_item(item)
for name in ('SOURCE', 'GENERATED', 'TOOLS'):
    result_path = R / 'patches/oem-coldstart-compat-20261119/standards/r3' / (name + '-RESULT.json')
    result = read(result_path)
    assert result['accepted'] is True and not result['findings']
    assert result['counts'] == dict(P1=0, P2=0, P3=0)
    pin_path = R / result['inputPinsFile']
    assert sha(pin_path) == result['inputPinsSha256']
    pins = read(pin_path)[result['inputPinsArrayKey']]
    assert len(pins) == result['inputPinsCount']
    with ThreadPoolExecutor(max_workers=8) as pool:
        list(pool.map(verify_historical_item, pins))
    pin_count += len(pins)

validation = R / 'patches/oem-coldstart-compat-mainline-20261120/validation'
report = read(validation / 'REPORT.json')
abi = read(validation / 'SDK-ACTUAL-HOST-ABI.json')
assert report['status'] == 'passed' and report['strictDebugOnlyReadbackEqual'] is True
assert all(c['exitCode'] == 0 for c in report['commands']) and len(report['commands']) == 5
assert report['sourceGenerationSha256'] == plan['featureGeneration']['sha256']
assert report['selectedClasses'] == 224 and report['generatedClasses'] == 221 and report['hostClasses'] == 3
assert sha(validation / 'candidate-host.dex') == report['assembledDexSha256']
assert not abi['errors'] and not abi['unresolvedInheritedMembers']
assert read(validation / 'READBACK-MISMATCHES.json') == []
hosts = read(validation / 'ACTUAL-HOST-INPUTS.json')
assert hosts == {k: v for k, v in current.items() if k.startswith('target/decoded/') and k.endswith('.smali')}
assert len(hosts) == report['actualTargetDefinitions'] == 11326

preservation = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
for name, item in preservation['unrelatedFiles'].items():
    assert sha(R / name) == item['sha256'] and (R / name).stat().st_size == item['bytes'], name
for item in preservation['retainedCandidateArtifacts']:
    verify_item(item)

script = R / 'patches/v226-local-release-20261120/snapshot_inputs.py'
ast.parse(script.read_bytes())
check = subprocess.run(['git', '-c', 'core.longpaths=true', 'diff', '--check',
                        '4e07e165b8df83040c6775d7a014c8c78cc36ed2...f19a37665a8f05a31930e355de61b36fcd0d0a94', '--',
                        'HozonMultiWindow-app-enhance/target', 'HozonMultiWindow-app-enhance/scripts',
                        'HozonMultiWindow-app-enhance/metadata'], cwd=R.parent, capture_output=True, text=True)
assert check.returncode == 0, check.stdout + check.stderr
assert inventory() == current
for name, expected in review['evidence'].items():
    assert sha(R / name) == expected, name

pins = dict(current)
for name in ['patches/v226-local-release-20261120/PREPARATION.json',
             'patches/v226-local-release-20261120/REVIEW-INPUTS.json',
             'patches/v226-local-release-20261120/snapshot_inputs.py',
             'docs/media-v226-vehicle-acceptance.md',
             'patches/oem-coldstart-compat-mainline-20261120/validation/REPORT.json',
             'patches/oem-coldstart-compat-mainline-20261120/validation/SDK-ACTUAL-HOST-ABI.json',
             'patches/oem-coldstart-compat-mainline-20261120/validation/READBACK-MISMATCHES.json',
             'patches/oem-coldstart-compat-mainline-20261120/validation/ACTUAL-HOST-INPUTS.json',
             '.work/feature-generation-pyuo0b52/report.json']:
    pins[name] = sha(R / name)
output = dict(schema='v226-standards-read-only-audit-v1', at=datetime.now().astimezone().isoformat(),
              head=head, productionInputs=len(current), metadataDelta=delta,
              reviewInputsSha256=sha(review_path), reviewEvidenceInputs=len(review['evidence']),
              generationSha256=plan['featureGeneration']['sha256'], sources=len(features['sources']),
              generatedClasses=len(features['generated']), classInputs=len(features['classInputs']),
              historicalProtected=len(protected), historicalOverlays=overlays,
              allowedChanges=len(changes), actualHostDefinitions=len(hosts),
              reusedAcceptedStandardsPinsVerified=pin_count, validationCommands=5,
              historicalPreApplicationPins=historical_pin_count,
              liveReviewedPinsRehashed=pin_count-historical_pin_count,
              abiErrors=0, unresolvedInheritedMembers=0, strictReadbackMismatches=0,
              productionUnchangedDuringAudit=True, builderUnchanged=current['scripts/build_release.py']==base['scripts/build_release.py'],
              originalReadOnlyGatesExecuted=True, reviewedAtAudit=False,
              generationRun=False, unitTestsRun=False, syntheticEvents=False,
              deviceOperations=0, fullBuildStarted=False, productionWrites=False, gitMutations=0,
              runtimeVerified=False)
for name, value in [('INPUT-PINS.json', pins), ('AUDIT.json', output)]:
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
print(json.dumps(output, ensure_ascii=False))
