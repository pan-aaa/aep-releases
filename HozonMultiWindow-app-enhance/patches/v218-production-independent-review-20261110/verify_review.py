"""Read-only review integrity audit; --sources additionally checks live inputs.

Default mode remains valid after mainline's explicit approval changes metadata.
An expected manifest digest must be supplied independently, not read from SEAL.
"""
from pathlib import Path
import argparse
import hashlib
import json
import sys

sys.dont_write_bytecode = True
ROOT = Path('E:/muwindown/HozonMultiWindow-app-enhance')
HERE = Path(__file__).resolve().parent
EXCLUDED = {'SHA256.json', 'SEAL.json'}
PRODUCTION_PIN = 'd00ace1a5153ec31b46e6b52ea8393fdbe9bdf2953c91a4565907d81554060e3'


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load(path):
    return json.loads(Path(path).read_bytes())


def snapshot_manifest(relative, expected, count):
    folder = HERE / 'captured' / relative
    assert sha(folder / 'SHA256.json') == expected, relative
    rows = load(folder / 'SHA256.json')['files']
    if isinstance(rows, dict):
        rows = [dict(path=k, **v) if isinstance(v, dict) else dict(path=k, sha256=v)
                for k, v in rows.items()]
    assert len(rows) == count, relative
    for row in rows:
        path = folder / row['path']
        assert path.resolve().is_relative_to(folder.resolve())
        assert sha(path) == row['sha256'], str(path)
        size = row.get('bytes', row.get('sizeBytes'))
        assert size is None or path.stat().st_size == size


def check_material(sources=False):
    assert not sys.flags.optimize
    inputs = load(HERE / 'INPUTS.json')
    assert len(inputs) == 14634
    source_count = 0
    for name in ['SOURCE-BINDINGS.json', 'ADDITIONAL-SOURCE-BINDINGS.json',
                 'MEDIA-BASELINE-SOURCE-BINDINGS.json']:
        records = load(HERE / name)['sources']
        source_count += len(records)
        for relative, row in records.items():
            capture = HERE / row['captured']
            assert capture.resolve().is_relative_to(HERE.resolve()), relative
            assert sha(capture) == row['sha256'] and capture.stat().st_size == row['sizeBytes'], relative
            if sources:
                origin = Path(relative)
                if not origin.is_absolute():
                    origin = ROOT / relative
                assert sha(origin) == row['sha256'] and origin.stat().st_size == row['sizeBytes'], relative
    pins = load(HERE / 'PINS.json')
    for relative, row in pins['fixedFiles'].items():
        assert sha(HERE / row['snapshot']) == row['sha256']
    for relative, value in pins['suppliedPins'].items():
        assert sha(HERE / 'captured' / relative) == value
        if sources:
            assert sha(ROOT / relative) == value
    receipt = load(HERE / 'captured/patches/v218-mainline-integration-20261110/production-verification.json')
    assert receipt['inputs'] == inputs and receipt['revision'] == 'V2.0.18'
    assert sha(HERE / 'captured/patches/v218-mainline-integration-20261110/production-verification.json') == PRODUCTION_PIN
    run_records = [('AUDIT-RUN.json', 'audit', 1), ('AUDIT-R2-RUN.json', 'audit-r2', 0),
                   ('READBACK-RUN.json', 'readback', 0), ('AXES-RUN.json', 'axes', 0)]
    for name, prefix, code in run_records:
        record = load(HERE / name)
        assert record['exitCode'] == code
        for stream in ['stdout', 'stderr']:
            assert sha(HERE / (prefix + '.' + stream + '.txt')) == record[stream + 'Sha256']
    fix = load(HERE / 'AUDITOR-FIX.json')
    assert sha(HERE / 'audit_production.py') == fix['oldScriptSha256']
    assert sha(HERE / 'audit_production_r2.py') == fix['newScriptSha256']
    assert fix['firstAttemptExitCode'] == 1 and not fix['productionModified']
    assert fix['originalScriptAndLogsPreserved']
    production = load(HERE / 'PRODUCTION-CHECK.json')
    expected = dict(inputCount=14634, changedFiles=21, preservedFiles=14613,
                    directTargets=9, selectedMethods=15, unchangedHostMethods=78,
                    javaSources=35, generatedClasses=136, combinedClasses=287,
                    combinedUnresolvedMembers=0, hostVerificationScope=282,
                    preservedOemUtilClasses=23, preservedMediaFiles=262)
    for key, value in expected.items():
        assert production[key] == value, key
    for flag in ['productionWrites', 'productionToolsExecuted', 'compilationRun',
                 'fullBuildStarted', 'unitTestsRun', 'deviceRun', 'runtimeVerified', 'srRecoveryProven']:
        assert production[flag] is False, flag
    for name in ['STANDARDS.json', 'SPEC.json', 'TOOLS.json']:
        axis = load(HERE / name)
        assert axis['status'] == 'passed' and axis['findingCount'] == 0 and axis['findings'] == [], name
    spec = load(HERE / 'SPEC.json')
    assert spec['routingAssessment']['originalSpecAlreadyLimitsToThree'] is True
    assert spec['routingAssessment']['knownDistantParentCovered'] is False
    assert spec['routingAssessment']['upstreamCausalIdPresent'] is False
    assert spec['realSrPositionPositiveSamples'] == 0 and not spec['runtimeVerified']
    tool = load(HERE / 'TOOLS-EVIDENCE.json')
    assert len(tool['tools']) == 5 and len(tool['exactInheritedTransformations']) == 3
    assert not tool['productionToolsExecuted'] and tool['compilerInvocations'] == 0
    readback = load(HERE / 'READBACK-CHECK.json')
    assert readback['status'] == 'passed' and readback['generatedClasses'] == 136
    assert readback['combinedClasses'] == 287 and readback['touchedHostMethodsPresent'] == 15
    assert readback['generatedReadbackMatchesAuthorOutput'] and readback['allGeneratedClassesMatchInsideCombined']
    for row in readback['commands']:
        label = row['label']
        assert row['exitCode'] == 0 and row['compilationRun'] is False
        for stream in ['stdout', 'stderr']:
            assert sha(HERE / 'readback/commands' / (label + '.' + stream + '.txt')) == row[stream + 'Sha256']
        files = {p.relative_to(HERE / 'readback' / label).as_posix(): sha(p)
                 for p in (HERE / 'readback' / label).rglob('*.smali')}
        assert files == row['files'] and len(files) == row['classes']
    snapshot_manifest('patches/sr-position-observer-candidate-20261110-r2',
                      '89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42', 240)
    snapshot_manifest('patches/sr-position-observer-independent-review-20261110-r2',
                      '7ccd613a9990f7f79b17fe4a71fa45503ac9e4c2f9f3d89b0660751f04bdaf69', 324)
    snapshot_manifest('patches/v218-standards-independent-review-20261110',
                      'b8a3847d5d7db02899b8a6d88796f43f39d37c6820902a5adb3a6bf2c485d679', 564)
    media = load(HERE / 'MEDIA-BASELINE-RECEPTION.json')
    assert media['verifiedExistingCommandOutputs'] and not media['deviceCommandsRunHere']
    assert media['mountedApkSha256'] == '7ca72d5284ca66f575f191f2b86cc6e1281ce9f02575fe4f0adc758fcf46df65'
    assert media['baselineVersionAsMappedByMainline'] == 'V2.0.15'
    if sources:
        sys.path.insert(0, str(ROOT / 'scripts'))
        from reverify_release import inventory
        assert inventory() == inputs, 'Live production inventory drift'
        assert not load(ROOT / 'metadata/release-plan.json')['reviewed']
        assert not (ROOT / 'patches/v218-mainline-integration-20261110/FREEZE.json').exists()
        assert not (ROOT / 'patches/v218-mainline-integration-20261110/REVIEW-RECEIPT.json').exists()
    return dict(status='passed', sourceBindings=source_count, inputCount=len(inputs),
                currentInputsChecked=sources, realSrPositionPositiveSamples=0,
                compilerInvocations=0, productionToolsExecuted=False, deviceRun=False)


def check_seal(expected, sources=False):
    assert len(expected) == 64 and all(c in '0123456789abcdef' for c in expected)
    assert sha(HERE / 'SHA256.json') == expected, 'Expected seal mismatch'
    seal = load(HERE / 'SEAL.json')
    manifest = load(HERE / 'SHA256.json')
    assert seal['manifestSha256'] == expected and seal['status'] == 'sealed'
    actual = {p.relative_to(HERE).as_posix() for p in HERE.rglob('*')
              if p.is_file() and p.relative_to(HERE).as_posix() not in EXCLUDED}
    rows = manifest['files']
    assert actual == rows.keys(), 'Seal missing/extra payload files'
    for relative, row in rows.items():
        path = HERE / relative
        assert path.resolve().is_relative_to(HERE.resolve())
        assert sha(path) == row['sha256'] and path.stat().st_size == row['sizeBytes'], relative
    assert len(rows) == seal['payloadFiles']
    assert sum(x['sizeBytes'] for x in rows.values()) == seal['payloadBytes']
    review = load(HERE / 'REVIEW.json')
    assert sha(HERE / 'REVIEW.json') == seal['reviewSha256']
    assert review['status'] == 'passed' and review['finalReleaseReview'] is True
    assert review['revision'] == 'V2.0.18' and review['inputs'] == load(HERE / 'INPUTS.json')
    assert review['productionVerificationSha256'] == PRODUCTION_PIN
    for key, filename in [('standards', 'STANDARDS.json'), ('spec', 'SPEC.json'), ('tools', 'TOOLS.json')]:
        expected_axis = {k: load(HERE / filename)[k] for k in ['status', 'findingCount', 'findings']}
        assert review[key] == expected_axis
    prefix = HERE.relative_to(ROOT).as_posix() + '/'
    expected_artifacts = {prefix + p: row['sha256'] for p, row in rows.items() if p != 'REVIEW.json'}
    assert review['artifacts'] == expected_artifacts
    assert not review['artifacts'].keys() & review['inputs'].keys()
    result = check_material(sources)
    result.update(manifestSha256=expected, reviewSha256=seal['reviewSha256'],
                  payloadFiles=seal['payloadFiles'], payloadBytes=seal['payloadBytes'])
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--expected-seal', required=True)
    parser.add_argument('--sources', action='store_true')
    args = parser.parse_args()
    print(json.dumps(check_seal(args.expected_seal, args.sources), ensure_ascii=False))
