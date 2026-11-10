"""Prepare V218 verification tools from the fixed V217 workflow, without approval."""
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
OLD = ROOT / 'patches/v217-mainline-integration-20261110'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_bytes())


def replace_once(text, before, after):
    assert text.count(before) == 1, before
    return text.replace(before, after, 1)


def main():
    assert not (HERE / 'TOOLS-PREPARATION.json').exists()
    receipt_path = HERE / 'RECEPTION.json'
    receipt = load(receipt_path)
    generation_path = ROOT / '.work/feature-generation-bwgs2wk8/report.json'
    generation = load(generation_path)
    expected = receipt['expectedGeneration']
    assert generation['status'] == 'passed' and generation['installed'] and generation['inputsUnchanged']
    assert len(generation['sources']) == expected['sources'] == 35
    assert len(generation['generated']) == len(generation['dexClasses']) == expected['classes'] == 136
    for field, expected_field in [('sources', 'sourceSha256'), ('generated', 'generatedSha256')]:
        actual = {row['path']: row['sha256'] for row in generation[field]}
        assert actual == expected[expected_field], field
        assert all(sha(ROOT / path) == value for path, value in actual.items())
    old_receipt = load(OLD / 'RECEPTION.json')
    scope = {row['class']: dict(row) for row in old_receipt['hostVerificationScope']}
    # Entire touched host methods are checked, including new private helpers.
    import sys
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(ROOT / 'scripts'))
    from smali_static_checks import definition
    for row in receipt['targets']:
        if row['methods'] is not None:
            path = ROOT / row['target']
            owner = definition(path.read_bytes())['owner']
            scope[owner] = {'class': owner, 'path': row['target'], 'methods': None}
    for row in scope.values():
        path = ROOT / row['path']
        assert definition(path.read_bytes())['owner'] == row['class']
        row['sha256'] = sha(path)
    surface = old_receipt['actualFrameworkSurface']
    assert sha(ROOT / surface['path']) == surface['sha256']
    receipt['hostVerificationScope'] = sorted(scope.values(), key=lambda row: row['class'])
    receipt['actualFrameworkSurface'] = surface
    outputs = {}
    for name in ('verify_combined.py', 'finalize_production.py', 'freeze_inputs.py'):
        source = OLD / name
        destination = HERE / name
        assert not destination.exists()
        text = source.read_text(encoding='utf-8')
        assert 'V217' in text or 'v217' in text or 'V2.0.17' in text
        text = text.replace('V217', 'V218').replace('v217', 'v218').replace('V2.0.17', 'V2.0.18')
        if name == 'finalize_production.py':
            text = replace_once(text,
                "allowed = targets | generated | {'metadata/release-plan.json', 'metadata/aep.json'}",
                "allowed = targets | generated | {'metadata/release-plan.json', 'metadata/aep.json', 'metadata/feature-generation.json'}")
            text = replace_once(text,
                "'srRecoveryProven': False, 'strictNativeSupplyComplete': False}",
                "'srRecoveryProven': False, 'strictNativeSupplyComplete': False,\n          'srPositionDiagnosticsIncluded': True}")
        if name == 'freeze_inputs.py':
            text = replace_once(text,
                "and not frozen['srRepairIncluded'], 'Wrong freeze/scope')",
                "and frozen['srPositionDiagnosticsIncluded']\n            and not frozen['srRepairIncluded'], 'Wrong freeze/scope')")
            text = replace_once(text,
                "and not receipt['srRecoveryProven'], 'Wrong production verification')",
                "and receipt['srPositionDiagnosticsIncluded']\n            and not receipt['srRecoveryProven'], 'Wrong production verification')")
            text = replace_once(text,
                "'srDiagnosticsIncluded': True, 'srRepairIncluded': False, 'strictNativeComplete': False,",
                "'srDiagnosticsIncluded': True, 'srPositionDiagnosticsIncluded': True,\n              'srRepairIncluded': False, 'strictNativeComplete': False,")
        compile(text, str(destination), 'exec')
        destination.write_text(text, encoding='utf-8', newline='\n')
        outputs[name] = {'source': source.relative_to(ROOT).as_posix(),
                         'sourceSha256': sha(source), 'sha256': sha(destination)}
    # Receipt remains mutable only until production finalization binds its digest.
    receipt_path.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    result = {'status': 'passed', 'generationReport': generation_path.relative_to(ROOT).as_posix(),
              'generationSha256': sha(generation_path), 'exactSources': 35, 'exactGeneratedClasses': 136,
              'hostVerificationScope': len(scope), 'tools': outputs,
              'releaseApproved': False, 'runtimeVerified': False, 'srRecoveryProven': False}
    (HERE / 'TOOLS-PREPARATION.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
