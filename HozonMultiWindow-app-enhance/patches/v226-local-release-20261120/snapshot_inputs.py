"""Read-only V226 inventory capture/check; never approve or build a release."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import argparse
import hashlib
import json
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
assert Path.cwd().resolve() == R
assert sys.dont_write_bytecode and not sys.flags.optimize
sys.path.insert(0, str(R / 'scripts'))
from release_contract import (load_plan, check_changes, check_feature_generation,
                              check_historical_hosts, verify_versions)


def sha(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1048576), b''):
            h.update(block)
    return h.hexdigest()


def paths():
    result = [p for p in (R / 'target/decoded').rglob('*') if p.is_file()
              and not any(s in {'build', 'dist', '__pycache__'}
                          for s in p.relative_to(R / 'target/decoded').parts)]
    for folder, pattern in [('target/java', '*.java'), ('scripts', '*.py'), ('metadata', '*.json')]:
        result.extend((R / folder).rglob(pattern))
    return sorted(result)


def inventory():
    selected = paths()
    def one(p):
        assert p.resolve().is_relative_to(R) and not p.is_symlink()
        return p.relative_to(R).as_posix(), sha(p)
    with ThreadPoolExecutor(max_workers=8) as pool:
        result = dict(pool.map(one, selected))
    assert len(result) == len(selected) and selected == paths(), 'Inventory moved'
    return dict(sorted(result.items()))


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('mode', choices=['capture', 'check'])
parser.add_argument('record', type=Path)
args = parser.parse_args()
assert args.record.resolve().parent == P
record_path = args.record.resolve()
config = json.loads((R / 'metadata/local-tools.json').read_bytes())
assert Path(sys.executable).resolve() == Path(config['python']).resolve()
_, plan, previous = load_plan(ready=False)
assert plan['enhancementRevision'] == 'V2.0.26'
verify_versions(plan, json.loads((R / 'metadata/aep.json').read_bytes()))
current = inventory()
assert len(current) == 14748
baseline_path = R / 'patches/oem-coldstart-compat-mainline-20261120/PRODUCTION-INPUTS-FINAL.json'
baseline = json.loads(baseline_path.read_bytes())
assert set(baseline) == set(current)
assert all(v == current[k] for k, v in baseline.items()
           if k not in {'metadata/aep.json', 'metadata/release-plan.json'})
changed = check_changes(plan, previous)
features = check_feature_generation(plan)
protected, _ = check_historical_hosts(plan)
assert len(changed) == 264 and len(features['sources']) == 50 and len(features['generated']) == 221
preservation_path = R / 'patches/pause-boundary-mainline-20261115/PRESERVATION.json'
preservation = json.loads(preservation_path.read_bytes())
for name, item in preservation['unrelatedFiles'].items():
    file = R / name
    assert sha(file) == item['sha256'] and file.stat().st_size == item['bytes'], name
for item in preservation['retainedCandidateArtifacts']:
    file = R / item['path']
    assert sha(file) == item['sha256'] and file.stat().st_size == item['bytes']
tools = sorted(p for folder in ['scripts', 'assets']
               for p in (R / '.tools/app-enhance' / folder).rglob('*')
               if p.is_file() and '__pycache__' not in p.parts)
extra_paths = [Path(p) for p in protected] + tools + [Path(__file__).resolve(), baseline_path, preservation_path]
extra = {p.relative_to(R).as_posix(): sha(p) for p in extra_paths}
value = dict(revision='V2.0.26', reviewed=plan['reviewed'], inputs=current,
             evidence=extra, allowedChanges=len(changed), sources=len(features['sources']),
             generatedClasses=len(features['generated']), runtimeVerified=False)
if args.mode == 'capture':
    with record_path.open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
else:
    assert json.loads(record_path.read_bytes()) == value, 'Frozen inputs changed'
assert inventory() == current, 'Inputs moved during verification'
print(json.dumps(dict(status='passed', mode=args.mode, record=record_path.name,
                     recordSha256=sha(record_path), inputs=len(current), evidence=len(extra),
                     reviewed=plan['reviewed'], allowedChanges=len(changed),
                     sources=len(features['sources']), generatedClasses=len(features['generated']),
                     runtimeVerified=False), ensure_ascii=False))
