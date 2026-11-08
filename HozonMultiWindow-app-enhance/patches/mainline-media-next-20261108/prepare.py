"""Verify sealed deliveries and merge source deltas into this review directory only."""
from pathlib import Path
import difflib
import hashlib
import json
import sys
from datetime import datetime

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
DELIVERIES = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
DIAGNOSTICS = DELIVERIES / 'offline-diagnostics-20261108'
PICKER = DELIVERIES / 'picker-delta-20261108'
sys.path.insert(0, str(ROOT / 'scripts'))
from snapshot_log_methods import parse_methods

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def require(ok, message):
    if not ok:
        raise RuntimeError(message)

def sealed(folder, expected=None):
    manifest = folder / 'manifest.json'
    if expected:
        require(sha(manifest) == expected, 'Unknown manifest: ' + str(manifest))
    data = read(manifest)
    for item in data['files']:
        p = (folder / item['path']).resolve()
        require(p.is_relative_to(folder.resolve()), 'Manifest path escapes delivery')
        require(sha(p) == item['sha256'], 'Sealed bytes changed: ' + str(p))
        size = item.get('bytes', item.get('size'))
        if size is not None:
            require(p.stat().st_size == size, 'Sealed size changed: ' + str(p))
    return {'manifestSha256': sha(manifest), 'verifiedFiles': len(data['files'])}, data

def lines(path):
    return path.read_text(encoding='utf-8').splitlines(keepends=True)

def delta(before, after, origin):
    return [(i, j, after[a:b], origin) for op, i, j, a, b in
            difflib.SequenceMatcher(a=before, b=after, autojunk=False).get_opcodes() if op != 'equal']

def merge(base, edits):
    # Both deliveries have the same recorded baseline. Reject overlapping edits;
    # only disjoint ranges and distinct insertions at range boundaries are composed.
    result, cursor = [], 0
    previous = None
    for start, end, replacement, origin in sorted(edits, key=lambda e: (e[0], e[1])):
        require(start >= cursor, 'Overlapping semantic ranges require review: ' + origin)
        require(not (previous and start == end == previous[0] == previous[1]),
                'Concurrent insertion at one baseline boundary')
        result.extend(base[cursor:start])
        result.extend(replacement)
        cursor = end
        previous = (start, end)
    result.extend(base[cursor:])
    return result

require(not (HERE / 'preflight.json').exists(), 'Keep the existing preflight and candidate')
diagnostic_seal, _ = sealed(DIAGNOSTICS, '92ba20e5fb186d6a4401f55708521fc718ecc0af5f795cc4db27a51cf2c64a72')
picker_seal, picker_manifest = sealed(PICKER, '5305ba02d0847f5d4b0779706a41b694f0f5fea2c34d002e1848de3a57ae968b')
parent_seal, _ = sealed(DELIVERIES)
receipt = read(DIAGNOSTICS / 'evidence/validation-receipt.json')
require(sha(DIAGNOSTICS / receipt['compileReport']) == receipt['compileReportSha256']
        == '394d720a8688b88e194fee6f27a18a9fc460306223d649a36096767cfa2707db', 'Diagnostic compile receipt changed')
diagnostic_compile = read(DIAGNOSTICS / receipt['compileReport'])
require(diagnostic_compile['status'] == 'passed'
        and all(c['exitCode'] == 0 for c in diagnostic_compile['commands']), 'Diagnostic compile did not pass')
require(sha(PICKER / picker_manifest['currentCompileReport']) == picker_manifest['currentCompileReportSha256'],
        'Picker compile receipt changed')
require(read(PICKER / picker_manifest['currentCompileReport'])['status'] == 'passed', 'Picker compile did not pass')

by_path = {}
for item in read(DIAGNOSTICS / 'patches/manifest.json')['files']:
    path = ROOT / item['path']
    require((sha(path) if path.exists() else None) == item['beforeSha256'], 'Production drift: ' + item['path'])
    require(sha(DIAGNOSTICS / item['after']) == item['afterSha256'], 'Diagnostic source changed')
    if item['before']:
        require(sha(DIAGNOSTICS / item['before']) == item['beforeSha256'], 'Diagnostic before changed')
    by_path.setdefault(item['path'], []).append(('diagnostics', DIAGNOSTICS / item['after']))

picker_receipt = read(PICKER / picker_manifest['receipt'])
for item in picker_receipt['sources']:
    relative = 'target/java/com/hozonauto/netahome/dockcard/media/sources/' + item['name']
    path = ROOT / relative
    require((sha(path) if path.exists() else None) == item['baselineSha256'], 'Picker production drift: ' + relative)
    after = PICKER / 'java/com/hozonauto/netahome/dockcard/media/sources' / item['name']
    require(sha(after) == item['deltaSha256'], 'Picker source changed')
    by_path.setdefault(relative, []).append(('picker', after))

methods = []
for item in read(PICKER / 'host-patches/manifest.json')['methods']:
    path = ROOT / 'target/decoded' / item['path']
    owner, parsed = parse_methods(path.read_bytes())
    before = parsed[item['method']]['text'].replace('\r\n', '\n').rstrip('\n')
    require(before == (PICKER / item['before']).read_text(encoding='utf-8').rstrip('\n'), 'Host method changed')
    require(hashlib.sha256(before.encode()).hexdigest() == item['beforeMethodSha256Lf'], 'Before method digest mismatch')
    after = (PICKER / item['after']).read_text(encoding='utf-8').rstrip('\n')
    require(hashlib.sha256(after.encode()).hexdigest() == item['afterMethodSha256Lf'], 'After method digest mismatch')
    methods.append({**item, 'currentFileSha256': sha(path), 'owner': owner})

sources = []
prepared = {}
for relative, variants in sorted(by_path.items()):
    current = ROOT / relative
    base = lines(current) if current.exists() else []
    edits = [edit for origin, source in variants for edit in delta(base, lines(source), origin)]
    combined = merge(base, edits)
    prepared[relative] = ''.join(combined)
    sources.append({'path': relative, 'beforeSha256': sha(current) if current.exists() else None,
                    'origins': [origin for origin, _ in variants], 'editRanges': [
                        {'start': a, 'end': b, 'origin': origin} for a, b, _, origin in edits]})

# Preserve all current Java in the compile-only view, then overlay reviewed source ranges.
for current in sorted((ROOT / 'target/java').rglob('*.java')):
    relative = current.relative_to(ROOT).as_posix()
    if relative not in prepared:
        prepared[relative] = current.read_text(encoding='utf-8')
for relative, text in prepared.items():
    destination = HERE / 'candidate' / relative
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(text, encoding='utf-8', newline='\n')
for source in sources:
    path = HERE / 'candidate' / source['path']
    source['candidateSha256'] = sha(path)
    current = ROOT / source['path']
    patch = ''.join(difflib.unified_diff(lines(current) if current.exists() else [], lines(path),
                fromfile=source['path'], tofile='candidate/' + source['path'], n=3))
    diff = HERE / 'diffs' / (source['path'] + '.diff')
    diff.parent.mkdir(parents=True, exist_ok=True)
    diff.write_text(patch, encoding='utf-8', newline='\n')

report = {'status': 'candidate_prepared_requires_review_corrections_and_combined_compile',
          'at': datetime.now().astimezone().isoformat(), 'diagnostics': diagnostic_seal,
          'picker': picker_seal, 'sealedParent': parent_seal, 'sources': sources,
          'hostMethods': methods, 'productionJava': {p.relative_to(ROOT).as_posix(): sha(p)
             for p in sorted((ROOT / 'target/java').rglob('*.java'))},
          'productionWrites': False, 'apkBuildStarted': False, 'unitTestsRun': False,
          'runtimeVerified': False}
(HERE / 'preflight.json').write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'status': report['status'], 'changedOrNewJava': len(sources), 'hostMethods': len(methods),
                  'sealedFiles': diagnostic_seal['verifiedFiles'] + picker_seal['verifiedFiles'] + parent_seal['verifiedFiles'],
                  'sharedSources': [s['path'] for s in sources if len(s['origins']) > 1]}, ensure_ascii=False))
