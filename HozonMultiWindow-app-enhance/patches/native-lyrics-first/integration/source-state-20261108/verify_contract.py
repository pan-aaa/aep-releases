"""Compile the new producer contract only; never exercise player/contract code."""
from pathlib import Path
import json
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile
from inspect_sources import ROOT, PROJECT, digest, require

sys.path[:0] = [str(PROJECT / 'scripts'), str(PROJECT.parent / 'specs/enhancement-roadmap/parallel-20261107/lyrics')]
from regenerate_logging import dex_types, DEX_SYSTEM_ANNOTATIONS
from platform_abi import contract
from smali_static_checks import definition, check


def main():
    require(Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve(), 'Pinned Python')
    summary_path = ROOT / 'contract-verification.json'
    require(not summary_path.exists(), 'Preserve previous contract verification')
    sealed = PROJECT.parent / 'specs/enhancement-roadmap/parallel-20261107/lyrics'
    old_path = sealed / 'compile-1pln8pf3/report.json'
    require(digest(old_path) == '02de7685204c64c5ebe0da68fa799468f84623467c6885b5299a3e8d7ed9612f', 'Compiler report')
    old = json.loads(old_path.read_text(encoding='utf-8'))
    tools = {k: Path(v['path']) for k, v in old['tools'].items()}
    for key, path in tools.items():
        require(digest(path) == old['tools'][key]['sha256'], 'Pinned tool: ' + key)
    work = Path(tempfile.mkdtemp(prefix='netease-source-contract-', dir=PROJECT / '.work'))
    for name in ['classes', 'dex', 'smali', 'assembly-src', 'assembled', 'logs', 'tmp', 'user-home', 'empty-sourcepath']:
        (work / name).mkdir()
    env = os.environ.copy()
    for key in ['JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS', 'JDK_JAVA_OPTIONS', 'CLASSPATH']:
        env.pop(key, None)
    env.update({'TMP': str(work / 'tmp'), 'TEMP': str(work / 'tmp'),
                'JAVA_TOOL_OPTIONS': '-Dfile.encoding=UTF-8 -XX:-UsePerfData -Duser.home=' + str(work / 'user-home')})
    sources = sorted((ROOT / 'java').rglob('*.java'))
    report = {'status': 'failed', 'tools': old['tools'], 'commands': [],
              'scope': 'Immutable producer contract; AtomicReader has no implementation and no host wiring',
              'unitTestsRun': False, 'applicationExecuted': False, 'sourceCaptureImplemented': False,
              'playerApkBuilt': False, 'productionIntegrated': False,
              'inputs': {str(p): digest(p) for p in sources + [Path(__file__), old_path]}}

    def run(label, args):
        argv = list(map(str, args))
        result = subprocess.run(argv, cwd=work, env=env, capture_output=True)
        for suffix, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
            (work / 'logs' / (label + '.' + suffix + '.txt')).write_bytes(data)
        report['commands'].append({'label': label, 'argv': argv, 'exitCode': result.returncode})
        require(result.returncode == 0, label + ' failed; see ' + str(work / 'logs'))

    try:
        run('javac', [tools['javac'], '-encoding', 'UTF-8', '--release', '8', '-proc:none', '-sourcepath', work / 'empty-sourcepath', '-d', work / 'classes', *sources])
        classes = sorted((work / 'classes').rglob('*.class'))
        run('javap', [tools['javap'], '-p', '-s', *classes])
        run('d8', [tools['java'], '-cp', tools['d8'], 'com.android.tools.r8.D8', '--min-api', '28', '--lib', tools['android'], '--output', work / 'dex', *classes])
        manifest = json.loads((sealed / 'manifest.json').read_text(encoding='utf-8'))
        driver = old_path.parent / 'driver'
        for name in ['RuntimeDex.class', 'CandidateAssembler.class']:
            path = driver / name
            entry = next(x for x in manifest['artifacts'] if (sealed / x['path']).resolve() == path.resolve())
            require(digest(path) == entry['sha256'], 'Driver changed: ' + name)
            report['inputs'][str(path)] = digest(path)
        cp = os.pathsep.join(map(str, [tools['apktool'], driver]))
        owners, refs = set(), set()
        for path in sorted((work / 'dex').glob('*.dex')):
            found, referenced = dex_types(path)
            require(not owners & found, 'Duplicate DEX class')
            owners |= found
            refs |= referenced
            run('disassemble-' + path.stem, [tools['java'], '-cp', cp, 'RuntimeDex', path, work / 'smali' / path.stem])
        generated = {}
        for path in sorted((work / 'smali').rglob('*.smali')):
            obj = definition(path.read_bytes())
            generated[obj['owner']] = obj
            target = work / 'assembly-src' / (obj['owner'][1:-1] + '.smali')
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(path, target)
        expected = {'L' + p.relative_to(work / 'classes').as_posix()[:-6] + ';' for p in classes}
        require(expected == owners == set(generated), 'Generated closure mismatch')
        platform = {}
        with zipfile.ZipFile(tools['android']) as archive:
            for name in sorted(n for n in archive.namelist() if n.endswith('.class')):
                obj = contract(archive.read(name))
                platform[obj['owner']] = obj
        require(not refs - owners - set(platform) - DEX_SYSTEM_ANNOTATIONS, 'Unresolved dependency')
        report['staticChecks'] = check({**platform, **generated}, {owner: None for owner in generated})
        require(not report['staticChecks']['errors'] and not report['staticChecks']['unresolvedInheritedMembers'], 'Static gate')
        run('assemble', [tools['java'], '-cp', cp, 'CandidateAssembler', work / 'assembly-src', work / 'assembled/contract.dex'])
        assembled, _ = dex_types(work / 'assembled/contract.dex')
        require(assembled == owners, 'Assembled closure mismatch')
        require(all(digest(Path(p)) == value for p, value in report['inputs'].items()), 'Inputs changed')
        report.update({'status': 'passed', 'classCount': len(owners), 'classes': sorted(owners), 'sourceCount': len(sources),
                       'candidateDex': {'path': str(work / 'assembled/contract.dex'), 'sha256': digest(work / 'assembled/contract.dex')}})
    except Exception as error:
        report['error'] = str(error)
        raise
    finally:
        path = work / 'report.json'
        path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        report['reportPath'] = str(path)
        report['reportSha256'] = digest(path)
        summary_path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(json.dumps({'status': report['status'], 'classCount': report.get('classCount'), 'report': str(path)}))


if __name__ == '__main__':
    main()
