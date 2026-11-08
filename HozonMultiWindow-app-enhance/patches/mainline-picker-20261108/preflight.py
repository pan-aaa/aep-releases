"""Verify the sealed picker delta against the current production without writing production."""
from pathlib import Path
import hashlib
import json
import re
import sys
from datetime import datetime

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
DELTA = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108/picker-delta-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from release_contract import read_json, sha, require
from snapshot_log_methods import parse_methods

manifest = read_json(DELTA / 'manifest.json')
require(sha(DELTA / 'manifest.json') == '5305ba02d0847f5d4b0779706a41b694f0f5fea2c34d002e1848de3a57ae968b', 'Unrecognized picker manifest')
for item in manifest['files']:
    path = DELTA / item['path']
    require(path.resolve().is_relative_to(DELTA.resolve()), 'Path escapes sealed delta')
    require(path.stat().st_size == item['size'] and sha(path) == item['sha256'], 'Sealed delta drift: ' + item['path'])
parent = read_json(DELTA.parent / 'manifest.json')
for item in parent['files']:
    require(sha(DELTA.parent / item['path']) == item['sha256'], 'Sealed parent drift: ' + item['path'])
receipt = read_json(DELTA / manifest['receipt'])
compile_report = read_json(DELTA / manifest['currentCompileReport'])
require(sha(DELTA / manifest['currentCompileReport']) == manifest['currentCompileReportSha256']
        and compile_report['status'] == 'passed', 'Candidate compile receipt changed')
java_root = ROOT / 'target/java/com/hozonauto/netahome/dockcard/media/sources'
source_items = []
for item in receipt['sources']:
    current = java_root / item['name']
    candidate = DELTA / 'java/com/hozonauto/netahome/dockcard/media/sources' / item['name']
    require(sha(candidate) == item['deltaSha256'], 'Candidate source differs: ' + item['name'])
    if item['baseline']:
        require(current.resolve() == Path(item['baseline']).resolve(), 'Baseline path differs')
        require(sha(current) == item['baselineSha256'], 'Current source requires merge: ' + item['name'])
    else:
        require(not current.exists(), 'New source already exists: ' + item['name'])
    source_items.append({'path': current.relative_to(ROOT).as_posix(), 'candidate': str(candidate),
                         'beforeSha256': item['baselineSha256'], 'afterSha256': item['deltaSha256']})
methods = []
for item in read_json(DELTA / 'host-patches/manifest.json')['methods']:
    path = ROOT / 'target/decoded' / item['path']
    owner, parsed = parse_methods(path.read_bytes())
    method = parsed[item['method']]
    text = method['text'].replace('\r\n', '\n').rstrip('\n')
    before = (DELTA / item['before']).read_text(encoding='utf-8').rstrip('\n')
    after = (DELTA / item['after']).read_text(encoding='utf-8').rstrip('\n')
    require(text == before and hashlib.sha256(before.encode()).hexdigest() == item['beforeMethodSha256Lf'],
            'Current method requires merge: ' + item['method'])
    require(hashlib.sha256(after.encode()).hexdigest() == item['afterMethodSha256Lf'], 'After method drift')
    require(re.findall(r'(?m)^\s*\.(?:locals|registers)\s+\d+', before)
            == re.findall(r'(?m)^\s*\.(?:locals|registers)\s+\d+', after), 'Frame unexpectedly changed')
    if item['method'] in ('showIconView(ZZZ)V', 'setHasNetEaseSource(Z)V'):
        old_call = 'Lcom/hozonauto/commonbase/utils/XNGsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;'
        new_call = 'Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->legacyJson(Ljava/lang/Object;)Ljava/lang/String;'
        require(before.count(old_call) == 1 and before.replace(old_call, new_call) == after, 'Unexpected helper overlay')
    else:
        require(before.replace('    return-void', '    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V\n    return-void') == after,
                'Unexpected holder overlay')
    methods.append({'path': item['path'], 'owner': owner, 'method': item['method'], 'fileSha256': sha(path),
                    'wholeFileMatchesCandidateBaseline': sha(path) == item['inputFileSha256'],
                    'beforeMethodSha256': method['sha256'], 'beforeLfSha256': item['beforeMethodSha256Lf'],
                    'afterLfSha256': item['afterMethodSha256Lf'], 'before': str(DELTA / item['before']), 'after': str(DELTA / item['after'])})
layouts = []
for family in receipt['layoutFamilies'].values():
    for item in family['inputs']:
        require(sha(Path(item['path'])) == item['sha256'], 'Layout anchors need review')
        layouts.append(item)
drift = []
for path, expected in compile_report['inputs'].items():
    if sha(Path(path)) != expected:
        drift.append({'path': path, 'beforeSha256': expected, 'currentSha256': sha(Path(path))})
abi_path = DELTA / compile_report['hostAbiInputs']['path']
require(sha(abi_path) == compile_report['hostAbiInputs']['sha256'], 'ABI inventory drift')
abi_drift = []
for path, expected in read_json(abi_path).items():
    if sha(Path(path)) != expected:
        abi_drift.append({'path': path, 'beforeSha256': expected, 'currentSha256': sha(Path(path))})
changed_names = {Path(item['path']).name for item in source_items}
preserved = {p.relative_to(ROOT).as_posix(): sha(p) for p in sorted((ROOT / 'target/java').rglob('*.java')) if p.name not in changed_names}
report = {'status': 'ready_for_method_merge_after_release_thaw', 'checkedAt': datetime.now().astimezone().isoformat(),
          'manifestSha256': sha(DELTA / 'manifest.json'), 'sealedFilesVerified': len(manifest['files']),
          'sealedParentFilesVerified': len(parent['files']), 'sources': source_items, 'methods': methods, 'layouts': layouts,
          'preservedJava': preserved, 'candidateCompileInputsDrift': drift, 'candidateAbiInputsDrift': abi_drift,
          'fullProductionRegenerationRequired': True, 'productionWrites': False, 'installed': False, 'unitTestsRun': False,
          'boundary': 'Only merge preflight. No APK rebuild, UI execution, or claim that prior candidate compile covers current production.'}
out = HERE / 'preflight.json'
require(not out.exists(), 'Preserve earlier preflight; use a new explicit snapshot')
out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': report['status'], 'sealedFiles': len(manifest['files']), 'sources': len(source_items),
                  'methods': len(methods), 'compileInputDrift': len(drift), 'abiInputDrift': len(abi_drift), 'report': str(out)}, ensure_ascii=False))
