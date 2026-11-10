"""Read-only source comparisons and bounded receipt extraction for this audit."""
from __future__ import annotations

import difflib
import hashlib
import json
import re
from pathlib import Path

ROOT = Path('E:/muwindown')
OUT = Path(__file__).resolve().parent
PROJ = ROOT / 'HozonMultiWindow-app-enhance'
BASE = ROOT / 'specs/enhancement-roadmap/parallel-20261107/geometry-lcc/output-ownership-20261109'


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def save(name: str, data: object) -> None:
    (OUT / name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', 'utf-8')


def normalize(text: str) -> list[str]:
    debug = ('.line ', '.local ', '.end local ', '.restart local ', '.param ', '.end param', '.prologue')
    return [line.strip() for line in text.splitlines()
            if line.strip() and not line.strip().startswith(('#',) + debug)]


def methods(text: str) -> dict[str, tuple[int, str]]:
    lines = text.splitlines(keepends=True)
    found = {}
    start = None
    for index, line in enumerate(lines):
        if line.startswith('.method '):
            start = index
        elif line.strip() == '.end method' and start is not None:
            key = lines[start].strip().split()[-1]
            if key in found:
                raise ValueError('Duplicate method: ' + key)
            found[key] = (start + 1, ''.join(lines[start:index + 1]))
            start = None
    return found


def main() -> None:
    # The large receipt is parsed once; only selected keys and source digest are retained here.
    receipt_path = PROJ / 'patches/v218-mainline-integration-20261110/production-verification.json'
    raw = receipt_path.read_bytes()
    receipt = json.loads(raw)
    keys = ['status', 'revision', 'featureGeneration', 'combinedVerification', 'featureClasses',
            'changedProductionFiles', 'preservedInputs', 'independentReviews', 'receptionSha256',
            'reviewedReleaseApproved', 'fullBuildStarted', 'runtimeVerified', 'unitTestsRun',
            'sourceFollowIncluded', 'pauseRetentionIncluded', 'srRecoveryProven',
            'strictNativeSupplyComplete', 'srPositionDiagnosticsIncluded']
    extracted = {key: receipt[key] for key in keys}
    # inputs embeds the entire input inventory; it is intentionally excluded.
    save('V218-RECEIPT-EXTRACT.json', {'source': receipt_path.relative_to(ROOT).as_posix(),
         'sourceBytes': len(raw), 'sourceSha256': digest(raw), 'selected': extracted,
         'notRerun': 'No build, generation, validation or independent review executed by this audit.'})

    index_path = BASE / 'METHODS/PREIMAGES.json'
    index_raw = index_path.read_bytes()
    index = json.loads(index_raw)
    selections = {
        'Lcom/hozonauto/sr/unity/data/EnvironmentData;': None,
        'Lcom/hozonauto/sr/util/SrUnityHelper;': ('sendSRData(',),
        'Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;': ('sendData2Unity(',),
        'Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;': None,
        'Lcom/hozonauto/commonbase/task/TaskProxy;': ('postBackgroundTask(',),
        'Lcom/hozonauto/unitymessage/AndroidToUnity;': ('InitInterface(', 'SendObjToUnity('),
        'Lcom/hozonauto/bridge/bean/CarMapData;': None,
    }
    current_roots = [PROJ / 'target/decoded' / key for key in ['smali', 'smali_classes2', 'smali_classes3']]
    selected = []
    added_sources = set()
    differences = []
    for owner, names in selections.items():
        relative = owner[1:-1] + '.smali'
        candidates = [root / relative for root in current_roots if (root / relative).is_file()]
        if len(candidates) != 1:
            raise ValueError('Current owner not unique: ' + owner)
        path = candidates[0]
        content = path.read_text('utf-8-sig')
        live_methods = methods(content)
        added_sources.add(path.relative_to(ROOT).as_posix())
        entries = [item for item in index['methods'] if item['version'] == 'final'
                   and item['method'].split('->')[0] == owner
                   and (names is None or item['method'].split('->')[1].startswith(names))]
        if not entries:
            raise ValueError('No baseline entries for ' + owner)
        for item in entries:
            signature = item['method'].split('->')[1]
            before_path = BASE / item['methodPreimage']
            before_raw = before_path.read_bytes()
            if digest(before_raw) != item['sha256']:
                raise ValueError('Baseline preimage hash mismatch: ' + str(before_path))
            added_sources.add(before_path.relative_to(ROOT).as_posix())
            before = before_raw.decode('utf-8-sig')
            if signature not in live_methods:
                raise ValueError('Missing current method: ' + signature)
            line, after = live_methods[signature]
            equal = normalize(before) == normalize(after)
            result = {'method': item['method'], 'baseline': before_path.relative_to(ROOT).as_posix(),
                      'baselineSha256': item['sha256'], 'current': path.relative_to(ROOT).as_posix(),
                      'line': line, 'currentMethodSha256': digest(after.encode('utf-8')),
                      'equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly': equal}
            selected.append(result)
            if not equal:
                differences.extend(difflib.unified_diff(normalize(before), normalize(after),
                    fromfile=item['method'] + ' V215', tofile=item['method'] + ' current', lineterm=''))
                differences.append('')
    (OUT / 'OWNERSHIP-CURRENT-DIFF.txt').write_text('\n'.join(differences) + '\n', 'utf-8')
    save('OWNERSHIP-CURRENT-COMPARISON.json', {
        'scope': 'Selected Java bridge/writer method text only; no native re-analysis or runtime execution.',
        'baselineIndex': index_path.relative_to(ROOT).as_posix(), 'baselineIndexSha256': digest(index_raw),
        'methodCount': len(selected), 'equalCount': sum(item['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly'] for item in selected),
        'changedCount': sum(not item['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly'] for item in selected),
        'normalization': 'Strip blank lines, outer whitespace, full-line comments and debug directives only; no instruction, numeric, register or label rewrite.',
        'methods': selected})
    # Extend the explicit source list for subsequent byte snapshots.
    source_list = OUT / 'SOURCES.txt'
    existing = source_list.read_text('utf-8').splitlines()
    source_list.write_text('\n'.join(existing + sorted(added_sources - set(existing))) + '\n', 'utf-8')

    # Hash only the two accepted logger Java inputs against the formal receipt.
    logging_receipt_path = ROOT / 'specs/enhancement-roadmap/evidence/logging-contract-20261108/receipt.json'
    logger = json.loads(logging_receipt_path.read_text('utf-8'))
    logging = []
    for item in logger['currentInputs']:
        if item['path'].endswith('.java'):
            data = (PROJ / item['path']).read_bytes()
            logging.append({'path': item['path'], 'expectedSha256': item['sha256'],
                            'currentSha256': digest(data), 'equal': digest(data) == item['sha256']})
    save('LOGGER-CURRENT-COMPARISON.json', {'scope': 'Two authoritative Java inputs only, no recompile or runtime isolation.', 'files': logging})
    print(json.dumps({'selectedOwnershipMethods': len(selected),
          'unchanged': sum(item['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly'] for item in selected),
          'changed': [item['method'] for item in selected if not item['equalIgnoringWhitespaceCommentsAndDebugDirectivesOnly']],
          'loggerSourcesMatchAcceptedReceipt': all(item['equal'] for item in logging)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
