"""Read-only input audit. Only creates new evidence under this review directory."""
from pathlib import Path
import ast
import hashlib
import json
import subprocess
import sys
from datetime import datetime, timezone, timedelta

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
CANDIDATE = ROOT / 'patches/search-diagnostics-20261109'
HOST = ROOT / 'patches/search-diagnostics-host-20261109'
EXPECTED_SEAL = 'eda9f9287184a5ac9fe97b06bfbe68e7076cabe70c974c88884d4410ec5ea9c4'

def digest(data):
    return hashlib.sha256(data).hexdigest()

def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as f:
        for block in iter(lambda: f.read(1048576), b''):
            h.update(block)
    return h.hexdigest()

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def write(name, data):
    path = HERE / name
    with path.open('x', encoding='utf-8', newline='\n') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.write('\n')

def tree(path):
    return {p.relative_to(path).as_posix(): {'sha256': sha(p), 'size': p.stat().st_size}
            for p in sorted(path.rglob('*')) if p.is_file()}

def git(*args):
    p = subprocess.run(['git', '--no-optional-locks', *args], cwd=ROOT, capture_output=True)
    if p.returncode:
        raise RuntimeError(str(args) + ': ' + p.stderr.decode('utf-8', errors='replace'))
    return p.stdout

def main():
    assert Path(sys.executable).resolve() == Path('E:/WorkBuddy/resources/vendor/python/python.exe').resolve()
    assert not sys.flags.optimize and sys.dont_write_bytecode
    assert sha(CANDIDATE / 'OUTPUT-SHA256.json') == EXPECTED_SEAL
    seal = read(CANDIDATE / 'OUTPUT-SHA256.json')
    candidate_files = tree(CANDIDATE)
    assert all(candidate_files[rel] == row for rel, row in seal['files'].items())
    candidate_commit = git('rev-parse', '8250194').decode().strip()
    host_commit = git('rev-parse', '6e97f1b').decode().strip()
    tracked_candidate = {}
    for rel, row in candidate_files.items():
        committed = git('cat-file', 'blob', candidate_commit + ':HozonMultiWindow-app-enhance/'
                        + CANDIDATE.relative_to(ROOT).as_posix() + '/' + rel)
        assert digest(committed) == row['sha256'], rel
        tracked_candidate[rel] = row
    host_files = tree(HOST)
    for rel, row in host_files.items():
        assert digest(git('cat-file', 'blob', host_commit + ':HozonMultiWindow-app-enhance/'
                          + HOST.relative_to(ROOT).as_posix() + '/' + rel)) == row['sha256'], rel
    cfg = read(ROOT / 'metadata/local-tools.json')
    jdk = Path(cfg['jdk'])
    tools = {'python': Path(sys.executable), 'java': jdk / 'bin/java.exe',
             'javac': jdk / 'bin/javac.exe', 'javap': jdk / 'bin/javap.exe',
             'modules': jdk / 'lib/modules', 'release': jdk / 'release', 'ct.sym': jdk / 'lib/ct.sym',
             'android': Path(cfg['androidJar']),
             'd8': Path(cfg['sdk']) / 'build-tools' / cfg['buildTools'] / 'lib/d8.jar',
             'apktool': ROOT / cfg['apktoolJar']}
    node = next(n for n in ast.parse((ROOT / 'scripts/regenerate_logging.py').read_bytes()).body
                if isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id == 'TOOL_HASHES' for t in n.targets))
    expected_tools = ast.literal_eval(node.value)
    tool_files = {k: {'path': str(p), 'sha256': sha(p), 'size': p.stat().st_size} for k, p in tools.items()}
    assert all(tool_files[k]['sha256'] == value for k, value in expected_tools.items())
    host_report = read(HOST / 'REPORT.json')
    assert host_report['candidateSealSha256'] == EXPECTED_SEAL
    assert host_report['sdkSha256'] == tool_files['android']['sha256']
    reader = ROOT / 'patches/car1-v213-observation-20261109/intro-candidate-review/integration/platform_abi.snapshot.py'
    assert sha(reader) == host_report['readerSha256']
    support_paths = [reader, ROOT / 'scripts/smali_static_checks.py', ROOT / 'scripts/release_contract.py',
                     ROOT / 'scripts/snapshot_log_methods.py', ROOT / 'scripts/regenerate_logging.py',
                     ROOT / 'scripts/reverify_release.py', ROOT / 'scripts/verify_release.py',
                     ROOT / '.tools/app-enhance/scripts/aep_runtime.py',
                     ROOT.parent / 'specs/enhancement-roadmap/spec.md',
                     Path('C:/Users/W/.agents/skills/app-enhance/SKILL.md'),
                     Path('C:/Users/W/.agents/skills/app-enhance/references/sop.md'),
                     Path('C:/Users/W/.agents/skills/app-enhance/references/smali.md'),
                     Path('C:/Users/W/.agents/skills/code-review/SKILL.md')]
    support = {str(p): {'sha256': sha(p), 'size': p.stat().st_size} for p in support_paths}
    baseline_paths = ['.work/feature-generation-rpxi0xbm/classes', '.work/feature-generation-rpxi0xbm/stub-classes',
                      '.work/feature-generation-rpxi0xbm/driver', '.work/media-integration-check-dayihdxe/driver']
    baseline = {rel: tree(ROOT / rel) for rel in baseline_paths}
    assert all(baseline.values())
    production = {}
    for rel in ('target', 'metadata', 'scripts'):
        for p in sorted((ROOT / rel).rglob('*')):
            if p.is_file() and not any(x in {'build', 'dist', '__pycache__'} for x in p.relative_to(ROOT / rel).parts):
                production[p.relative_to(ROOT).as_posix()] = sha(p)
    prior = host_report['productionInputs']
    changes = {rel: {'host': prior.get(rel), 'now': production.get(rel)} for rel in sorted(prior.keys() | production.keys())
               if prior.get(rel) != production.get(rel)}
    input_rows = read(CANDIDATE / 'INPUT.json')['inputs']
    original_inputs = {row['path']: {'expected': row['sha256'], 'observed': sha(ROOT / row['path'])} for row in input_rows}
    assert all(v['expected'] == v['observed'] for v in original_inputs.values())
    replay = read(CANDIDATE / 'EXPORT-REPLAY.json')
    replay_inputs = {rel: {'expected': expected, 'observed': sha(ROOT / rel)} for rel, expected in replay['inputHashes'].items()}
    assert all(v['expected'] == v['observed'] for v in replay_inputs.values())
    write('PRODUCTION-AT-START.json', {'capturedAt': datetime.now(timezone(timedelta(hours=8))).isoformat(),
                                     'scope': 'Read-only current target/metadata/scripts snapshot, excludes build/dist/__pycache__',
                                     'files': production, 'hostReportComparison': changes})
    write('INPUT-AUDIT.json', {'candidateCommit': candidate_commit, 'hostCommit': host_commit,
          'candidateSealSha256': EXPECTED_SEAL, 'sealedFileCount': len(seal['files']),
          'candidateFiles': candidate_files, 'hostFiles': host_files, 'tools': tool_files,
          'support': support, 'compileDependencies': baseline, 'originalInputs': original_inputs,
          'replayInputs': replay_inputs, 'git': {'head': git('rev-parse', 'HEAD').decode().strip(),
          'indexPath': git('rev-parse', '--path-format=absolute', '--git-path', 'index').decode().strip(),
          'indexSha256': sha(Path(git('rev-parse', '--path-format=absolute', '--git-path', 'index').decode().strip())),
          'candidateMatchesCommit': True, 'hostMatchesCommit': True},
          'applicableAgents': [], 'agentsSearch': 'rg --files --hidden --no-ignore -g AGENTS.md E:/muwindown; explicit E:/AGENTS.md and workspace AGENTS checks; none present',
          'boundary': 'Hashes and static provenance only; no runtime execution, unit tests, network or devices.'})
    print(json.dumps({'candidateFiles': len(candidate_files), 'sealedFiles': len(seal['files']),
                      'hostFiles': len(host_files), 'productionFiles': len(production),
                      'hostProductionDiff': len(changes), 'toolsVerified': len(tool_files), 'status': 'passed'}))

if __name__ == '__main__':
    main()
