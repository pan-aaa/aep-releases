"""Evidence audit only: exact host reversibility, exporter contract, fixed ABI result, baseline hashes."""
from pathlib import Path
import ast
import hashlib
import importlib.util
import json
import re
import shutil
import struct
import subprocess

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
EVIDENCE = HERE / 'evidence'
EVIDENCE.mkdir(exist_ok=True)
sha = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
manifest = json.loads((HERE / 'hosts.json').read_text())
pointer = json.loads((HERE / 'verification.json').read_text())
report_path = Path(pointer['report'])
assert sha(report_path) == pointer['sha256']
report = json.loads(report_path.read_text())
assert report['status'] == 'passed' and report['readbackIdentical'] and report['inputsUnchanged']
assert all(c['exitCode'] == 0 for c in report['commands'])
assert not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers']
assert not report['readbackStaticChecks']['errors'] and not report['readbackStaticChecks']['unresolvedInheritedMembers']
assert all(sha(Path(p)) == digest for p, digest in report['inputs'].items())

host_count = 0
for host in manifest['hosts']:
    before = HERE / 'before' / host['path']
    after = HERE / 'after' / host['path']
    assert sha(before) == host['beforeSha256'] == sha(PROJECT / 'target/decoded' / host['path'])
    assert sha(after) == host['afterSha256']
    old, new = before.read_text(encoding='utf-8'), after.read_text(encoding='utf-8')
    for method in host['methods']:
        pattern = r'^\.method[^\n]* ' + re.escape(method['method']) + r'\n.*?^\.end method'
        original = re.search(pattern, old, re.M | re.S).group(0)
        candidate = re.search(pattern, new, re.M | re.S).group(0)
        stripped = re.sub(r'    # turn_diag_begin\n.*?    # turn_diag_end\n', '', candidate, flags=re.S)
        stripped = stripped.replace('    .locals ' + str(method['afterLocals']) + '\n',
                                    '    .locals ' + str(method['beforeLocals']) + '\n', 1)
        assert stripped == original
        new = new.replace(candidate, original, 1)
        host_count += 1
    assert new == old, host['path']

for path in HERE.glob('*.py'):
    ast.parse(path.read_text(encoding='utf-8'))
module_spec = importlib.util.spec_from_file_location('turn_export_contract', HERE / 'export_turn_diagnostics.py')
exporter = importlib.util.module_from_spec(module_spec)
module_spec.loader.exec_module(exporter)
authority = (HERE / 'java/com/hozonauto/multiwindow/roadtest/TurnDiagnostics.java').read_text()
stages = re.findall(r'"([a-z0-9_]+)"', re.search(r'final String\[\] stages = \{(.*?)\};', authority, re.S).group(1))
assert tuple(stages) == exporter.STAGES
fields = set(re.findall(r'([a-z_]+)=', authority[authority.index('RoadTestLog.ssLog('):]))
assert fields == exporter.FIELDS
ids = {int(n, 16) for n in re.findall(r'case (0x[0-9a-f]+):', authority)}
assert ids == exporter.PROPERTIES - {0}
sdk = (PROJECT / 'target/decoded/smali/android/car/HzVehiclePropertyIds.smali').read_text().lower()
assert all(re.search(r'^\.field[^\n]*= ' + hex(n) + r'\s*$', sdk, re.M) for n in ids)

# Preserve the original failure and its precise explanation. No old report is rewritten.
failure = PROJECT / '.work/turn-candidate-check-e2r208dt'
for filename in ['report.json', 'dex-layout-differences.json', 'dex-layout-explanation.json', 'readback-differences.json']:
    shutil.copyfile(failure / filename, EVIDENCE / ('initial-' + filename))
shutil.copyfile(report_path, EVIDENCE / 'final-compile-report.json')


def layout_evidence(directory):
    left = (directory / 'candidate.dex').read_bytes()
    right = (directory / 'roundtrip.dex').read_bytes()
    assert len(left) == len(right)
    count, offset = struct.unpack_from('<II', left, 72)
    assert (count, offset) == struct.unpack_from('<II', right, 72)
    def params(data, address):
        if not address:
            return []
        length = struct.unpack_from('<I', data, address)[0]
        return list(struct.unpack_from('<' + 'H' * length, data, address + 4))
    allowed = set(range(8, 32))
    changed = []
    for index in range(count):
        first = struct.unpack_from('<III', left, offset + index * 12)
        second = struct.unpack_from('<III', right, offset + index * 12)
        assert first[:2] == second[:2]
        assert params(left, first[2]) == params(right, second[2])
        if first != second:
            row = params(left, first[2])
            changed.append({'prototypeIndex': index, 'first': first, 'second': second, 'typeIds': row})
            allowed.update(range(offset + index * 12 + 8, offset + index * 12 + 12))
            for address in [first[2], second[2]]:
                allowed.update(range(address, address + 4 + 2 * len(row)))
    different = [i for i, (x, y) in enumerate(zip(left, right)) if x != y]
    assert all(i in allowed for i in different)
    return {'firstSha256': sha(directory / 'candidate.dex'), 'secondSha256': sha(directory / 'roundtrip.dex'),
            'differentOffsets': different, 'prototypeRelocations': changed,
            'allResolvedPrototypeTuplesEqual': True, 'allOtherBytesEqual': True}


layout = layout_evidence(report_path.parent)
freeze = PROJECT / 'patches/mainline-media-next-20261108/FREEZE.json'
assert sha(freeze) == '5cc401348415b4ffab523f158480625d3c7bc3d2b94370e70d2d94e644d23274'
production_diff = subprocess.run(['git', 'diff', 'HEAD', '--name-only', '--', 'target', 'scripts', 'metadata'],
                                 cwd=PROJECT, capture_output=True, check=True, text=True).stdout
assert not production_diff.strip(), production_diff
receipt = {'status': 'passed', 'hostClasses': len(manifest['hosts']), 'methodsExactlyRestored': host_count,
           'stages': len(stages), 'fields': len(fields), 'propertyWhitelist': sorted(ids),
           'finalReportSha256': pointer['sha256'], 'commands': len(report['commands']),
           'finalLayoutEvidence': layout, 'productionTrackedDiffEmpty': True,
           'freezeSha256': sha(freeze), 'unitTestsRun': False, 'runtimeVerified': False,
           'reviewMode': 'mainline serial standards/spec review; no new agents or threads',
           'boundary': 'No APK release, device operation, event simulation or runtime performance claim.'}
(HERE / 'audit.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(receipt, ensure_ascii=False))
