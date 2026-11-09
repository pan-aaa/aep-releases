"""Read-only independent audit of corrected intro-preview-v2 candidates. No compilation."""
from pathlib import Path
from datetime import datetime
import ast
import hashlib
import json
import re
import sys
import zipfile

HERE = Path(__file__).resolve().parent
CANDIDATE = HERE.parent
ROOT = HERE.parents[2]
sys.dont_write_bytecode = True
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import load_normalizer, outside_methods
from snapshot_log_methods import parse_methods
from regenerate_logging import dex_types, TOOL_HASHES
from reverify_release import inventory
from smali_static_checks import definition, check
from aep_runtime import canonical_smali


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def write(name, data):
    (HERE / name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def main():
    assert Path.cwd() == ROOT and not sys.flags.optimize
    cfg = read(ROOT / 'metadata/local-tools.json')
    assert Path(sys.executable).resolve() == Path(cfg['python']).resolve()
    frozen_path = ROOT / 'patches/lyrics-next-20261109/FREEZE.json'
    assert sha(frozen_path) == 'ccf242a1823468337b5b1195dcf614aa3f14a783c1e4f0b5d34655d060c4bb25'
    frozen = read(frozen_path)
    current = inventory()
    assert current == frozen['inputs']
    bound = {frozen_path.relative_to(ROOT).as_posix(): sha(frozen_path)}
    seal = read(CANDIDATE / 'OUTPUT-SHA256.json')
    assert seal['status'] == 'sealed-candidate' and len(seal['files']) == 57
    assert not seal['runtimeVerified'] and not seal['productionIntegrated'] and seal['supersedesFirstPreview']
    for path, expected in seal['files'].items():
        actual = CANDIDATE / path
        assert sha(actual) == expected, path
        bound[actual.relative_to(ROOT).as_posix()] = expected
    bound[(CANDIDATE / 'OUTPUT-SHA256.json').relative_to(ROOT).as_posix()] = sha(CANDIDATE / 'OUTPUT-SHA256.json')
    input_record = read(CANDIDATE / 'INPUT.json')
    sources = []
    for item in input_record['inputs']:
        production = ROOT / item['path']
        assert sha(production) == item['sha256'] == current[item['path']]
        relative = production.relative_to(ROOT / 'target/java')
        baseline = CANDIDATE / 'before' / relative
        source = CANDIDATE / 'java' / relative
        assert production.read_bytes().replace(b'\r\n', b'\n') == baseline.read_bytes().replace(b'\r\n', b'\n')
        sources.append({'production': item['path'], 'baselineSha256': sha(baseline),
                        'candidate': source.relative_to(ROOT).as_posix(), 'candidateSha256': sha(source)})
        bound[item['path']] = item['sha256']
    report = read(CANDIDATE / 'VERIFICATION.json')
    assert report['status'] == 'passed' and report['sourceCount'] == 3 and report['classCount'] == 10
    assert not report['runtimeVerified'] and not report['productionChanged'] and not report['unitTestsRun']
    assert len(report['commands']) == 5 and all(r['exitCode'] == 0 for r in report['commands'])
    assert not report['staticChecks']['errors'] and len(report['staticChecks']['unresolvedInheritedMembers']) == 36
    work = ROOT / report['work']
    assert work.is_relative_to(CANDIDATE)
    assert sha(work / 'assembled.dex') == report['assembledDexSha256']
    normalizer = load_normalizer(read(ROOT / 'metadata/build-baseline.json'), canonical_smali)
    node = next(n for n in ast.parse((ROOT / 'scripts/verify_release.py').read_bytes()).body
                if isinstance(n, ast.FunctionDef) and n.name == 'canonical_class')
    namespace = {'re': re, 'parse_methods': parse_methods, 'outside_methods': outside_methods}
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'independent-preview-canonical', 'exec'), namespace)
    canonical = namespace['canonical_class']
    smali_files = sorted((work / 'smali').rglob('*.smali'))
    owners = set()
    for path in smali_files:
        relative = path.relative_to(work / 'smali')
        a = canonical(path.read_bytes(), normalizer, canonical_smali)
        b = canonical((work / 'readback' / relative).read_bytes(), normalizer, canonical_smali)
        assert a == b
        owners.add(a[0])
    assert len(owners) == 10 and dex_types(work / 'assembled.dex')[0] == dex_types(work / 'dex/classes.dex')[0] == owners

    baseline_report_path = ROOT / input_record['baselineGeneration']
    assert sha(baseline_report_path) == '53296ef18e104eaf5d0b82b27da91f8c18be0068c6b38e8c567f1029382b3ae7'
    baseline_report = read(baseline_report_path)
    bound[input_record['baselineGeneration']] = sha(baseline_report_path)
    baseline_work = ROOT / baseline_report['work']
    for row in baseline_report['classInputs']:
        path = baseline_work / row['path']
        assert sha(path) == row['sha256']
        bound[path.relative_to(ROOT).as_posix()] = row['sha256']
    for group in ['sources', 'compileOnlyStubs', 'hostContracts']:
        for row in baseline_report[group]:
            assert sha(ROOT / row['path']) == row['sha256']
            bound[row['path']] = row['sha256']
    for p in (baseline_work / 'stub-classes').rglob('*.class'):
        bound[p.relative_to(ROOT).as_posix()] = sha(p)
    tools = {}
    for key in ['java', 'javac', 'android', 'd8', 'apktool']:
        row = baseline_report['tools'][key]
        assert sha(Path(row['path'])) == row['sha256'] == TOOL_HASHES[key]
        tools[key] = row
    support = ROOT.parent / 'specs/enhancement-roadmap/parallel-20261107/third-party-lyrics/implementation-20261108'
    reader = support / 'platform_abi.py'
    sdk_receipt = read(CANDIDATE / 'SDK-INHERITED-RESOLUTION.json')
    assert sha(reader) == sdk_receipt['readerSha256']
    assert tools['android']['sha256'] == sdk_receipt['sdkSha256']
    (HERE / 'platform_abi.snapshot.py').write_bytes(reader.read_bytes())
    sys.path.insert(0, str(support))
    from platform_abi import contract
    collection = {}
    for directory in (ROOT / 'target/decoded').glob('smali*'):
        for path in directory.rglob('*.smali'):
            item = definition(path.read_bytes())
            assert item['owner'] not in collection
            collection[item['owner']] = item
    for path in smali_files:
        item = definition(path.read_bytes())
        collection[item['owner']] = item
    with zipfile.ZipFile(tools['android']['path']) as archive:
        for name in archive.namelist():
            if name.endswith('.class'):
                item = contract(archive.read(name))
                collection.setdefault(item['owner'], item)
    static = check(collection, {owner: None for owner in owners})
    assert not static['errors'] and not static['unresolvedInheritedMembers']
    write('INDEPENDENT-SDK-HOST-STATIC.json', static)
    sdk_members = []
    for advisory in report['staticChecks']['unresolvedInheritedMembers']:
        visited = set()
        def resolve(owner):
            if owner is None or owner in visited:
                return None
            visited.add(owner)
            item = collection[owner]
            method = item['methods'].get(advisory['member'])
            if method:
                assert ' public ' in method['declaration']
                return owner
            found = resolve(item['super'])
            if found:
                return found
            for interface in item['interfaces']:
                found = resolve(interface)
                if found:
                    return found
            return None
        resolved = resolve(advisory['target'])
        assert resolved is not None
        sdk_members.append(dict(advisory, resolvedOwner=resolved))
    assert sdk_members == sdk_receipt['members'] and len(sdk_members) == sdk_receipt['resolvedCount'] == 36
    write('INDEPENDENT-SDK-RESOLUTION.json', {'status': 'passed', 'members': sdk_members,
          'resolvedCount': 36, 'unresolved': 0, 'sdkSha256': tools['android']['sha256'], 'readerSha256': sha(reader)})
    context_names = ['LyricDocument', 'McLyricEngine', 'ExternalLyrics', 'LyricDiagnostics', 'OfflineMusicDiagnostics']
    (HERE / 'context').mkdir(exist_ok=True)
    for name in context_names:
        path = ROOT / 'target/java/com/hozonauto/netahome/dockcard/media' / (name + '.java')
        bound[path.relative_to(ROOT).as_posix()] = sha(path)
        (HERE / 'context' / path.name).write_bytes(path.read_bytes())
    for path in [ROOT / 'scripts/verify_release.py', ROOT / 'scripts/smali_static_checks.py',
                 ROOT / 'scripts/snapshot_log_methods.py', ROOT / 'metadata/build-baseline.json',
                 ROOT / '.tools/app-enhance/scripts/aep_runtime.py']:
        bound[path.relative_to(ROOT).as_posix()] = sha(path)
    assert inventory() == current
    for path, expected in bound.items():
        assert sha(ROOT / path) == expected, path
    write('EVIDENCE-CHECKS.json', {'schemaVersion': 1, 'status': 'passed-evidence-checks',
          'at': datetime.now().astimezone().isoformat(timespec='milliseconds'),
          'candidateSealSha256': sha(CANDIDATE / 'OUTPUT-SHA256.json'), 'candidateSealedFiles': 57,
          'sources': sources, 'classes': sorted(owners), 'canonicalReadbackEqual': True,
          'recordedCommands': [{'label': r['label'], 'exitCode': r['exitCode']} for r in report['commands']],
          'independentStatic': {'errors': 0, 'unresolvedInheritedMembers': 0, 'counts': static['counts']},
          'productionInputs': len(current), 'productionInputSetSha256': frozen['inputSetSha256'],
          'boundInputs': bound, 'tools': tools, 'productionChanged': False, 'candidateChanged': False,
          'buildsRun': False, 'compilationRun': False, 'unitTestsRun': False, 'deviceAccess': False,
          'boundary': 'Evidence authenticity and static checks only; product Spec findings are independent of successful static verification.'})
    print(json.dumps({'status': 'passed-evidence-checks', 'sealedFiles': 57, 'boundInputs': len(bound),
                      'sdkResolved': 36, 'staticErrors': 0, 'staticUnresolved': 0,
                      'counts': static['counts']}, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
