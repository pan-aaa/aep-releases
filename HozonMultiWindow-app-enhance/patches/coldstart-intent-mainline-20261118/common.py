"""Shared guards for the separately reviewed, fail-closed combined integration tools."""
from pathlib import Path
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
C01 = R / 'patches/coldstart-member-mainline-20261118'
C02 = R / 'patches/coldstart-selection-intent-20261118-r2'
SOURCE = 'target/java/com/hozonauto/netahome/dockcard/media/sources/SourceDirectory.java'
C01_SHA = 'cf6cfb2bae53e21933bd1adf74be2579036016b5e820c79ae4869c20dcec5a14'
JAVA = 'target/java/com/hozonauto/netahome/dockcard/media/sources/'
FILES = {JAVA + name for name in ['SourceDirectory.java', 'SourceRuntime.java', 'FollowDiagnostics.java']}
FILES.update(['scripts/f10_contract.py', 'scripts/export_selection_intent.py'])
TOOLS = ['common.py', 'apply_candidate.py', 'generate.py', 'inspect_generated.py',
         'validate_production.py', 'finalize_production.py', 'CONTRACT.json', 'C01-RECEIPT-PINS.json']
REVIEWS = R / 'patches/coldstart-intent-review-20261118'


def read(path):
    return json.loads(path.read_bytes())


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pin(path):
    return dict(path=path.relative_to(R).as_posix(), sha256=sha(path), bytes=path.stat().st_size)


def save(path, value):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def pins(rows):
    assert isinstance(rows, list) and rows
    result = {}
    for row in rows:
        path = Path(row['path'])
        path = path if path.is_absolute() else R / path
        assert path.is_file() and sha(path) == row['sha256'], row['path']
        assert 'bytes' not in row or path.stat().st_size == row['bytes'], row['path']
        key = path.resolve()
        assert key not in result, row['path']
        result[key] = row['sha256']
    return result


def contract():
    assert Path.cwd().resolve() == R and sys.dont_write_bytecode and not sys.flags.optimize
    value = read(P / 'CONTRACT.json')
    assert value['schema'] == 'coldstart-intent-integration-v1' and value['frozen'] is True
    assert value['candidateDirectory'] == C02.relative_to(R).as_posix()
    assert set(value['candidateFiles']) == FILES and all(len(x) == 64 for x in value['candidateFiles'].values())
    assert value['counts'] == dict(oldInventory=14733, finalInventory=14734, sources=48,
        generatedClasses=209, cumulativeAllowedChanges=250, historicalProtected=14,
        unrelatedDirty=3, actualHostDefinitions=11314, sdkDefinitions=6270)
    assert value['newProductionPaths'] == ['scripts/export_selection_intent.py']
    assert value['removedProductionPaths'] == []
    assert value['beforeFiles'][SOURCE] == C01_SHA
    assert set(value['beforeFiles']) == FILES - {'scripts/export_selection_intent.py'}
    assert set(value['classContracts']) == {
        'Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;',
        'Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;',
        'Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;'}
    assert value['pendingDecisions'] == []
    pins(value['fixedInputPins'])
    pins(read(P / 'C01-RECEIPT-PINS.json')['files'])
    assert sha(C02 / 'SEAL.json') == value['c02SealSha256']
    sealed = pins(read(C02 / 'SEAL.json')['files'])
    assert all(path.is_relative_to(C02.resolve()) for path in sealed)
    assert sealed.keys() == {path.resolve() for path in C02.rglob('*')
                             if path.is_file() and path != C02 / 'SEAL.json'}
    for name, digest in value['candidateFiles'].items():
        assert sha(C02 / 'candidate' / name) == digest, name
    return value


def preserve_unrelated():
    preserved = read(R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json')
    assert len(preserved['unrelatedFiles']) == 3
    for name, row in preserved['unrelatedFiles'].items():
        assert sha(R / name) == row['sha256'] and (R / name).stat().st_size == row['bytes'], name


def full_inventory(decoded=None):
    if decoded is None:
        decoded = {p.relative_to(R / 'target/decoded').as_posix(): sha(p)
                   for p in sorted((R / 'target/decoded').rglob('*'))
                   if p.is_file() and not any(x in {'build', 'dist', '__pycache__'}
                      for x in p.relative_to(R / 'target/decoded').parts)}
    result = {'target/decoded/' + name: digest for name, digest in decoded.items()}
    for root, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        for path in sorted((R / root).rglob(pattern)):
            result[path.relative_to(R).as_posix()] = sha(path)
    return dict(sorted(result.items()))


def application(value):
    result = read(P / 'APPLICATION.json')
    assert result['status'] == 'reviewed_c02_sources_applied_over_c01'
    assert result['sources'] == value['candidateFiles'] and result['reviewed'] is False
    assert result['contractSha256'] == sha(P / 'CONTRACT.json')
    for name, digest in result['sources'].items():
        assert sha(R / name) == digest, name
    assert result['beforeGeneration'] == read(C01 / 'APPLICATION.json')['beforeGeneration']
    return result


def review_inputs(value):
    receipts = []
    required_tools = {(P / name).resolve() for name in TOOLS}
    for axis in ['standards', 'spec']:
        directory = REVIEWS / axis
        result = read(directory / 'RESULT.json')
        assert result['acceptedForStaticIntegration'] is True and result['candidateFiles'] == value['candidateFiles']
        assert all(result[level] == 0 for level in ['P1', 'P2', 'P3']) and result['findings'] == []
        covered = pins(result['inputPins'])
        assert all((C02 / 'candidate' / name).resolve() in covered for name in FILES)
        tool = read(directory / 'TOOLS-REVIEW.json')
        assert tool['accepted'] is True and tool['findings'] == []
        assert all(tool[level] == 0 for level in ['P1', 'P2', 'P3'])
        assert required_tools <= pins(tool['inputPins']).keys()
        receipts.extend([pin(directory / 'RESULT.json'), pin(directory / 'TOOLS-REVIEW.json')])
    return receipts


def generated_reviews(execution):
    required = {R / execution['report'], P / 'GENERATED-DELTAS.json'}
    required.update(P / 'validation-candidate' / name for name in [
        'REPORT.json', 'SDK-ACTUAL-HOST-ABI.json', 'ACTUAL-HOST-INPUTS.json', 'READBACK-MISMATCHES.json'])
    receipts = []
    for axis in ['standards', 'spec']:
        path = REVIEWS / axis / 'GENERATED-RECEPTION.json'
        result = read(path)
        assert result['accepted'] is True and result['generationSha256'] == execution['sha256']
        assert {p.resolve() for p in required} <= pins(result['inputPins']).keys()
        receipts.append(pin(path))
    summary = read(P / 'GENERATED-REVIEW-RECEPTION.json')
    expected_summary = dict(status='both_generated_reviews_received', generationSha256=execution['sha256'],
                            contractSha256=sha(P / 'CONTRACT.json'), reviews=receipts)
    assert summary == expected_summary
    return summary
