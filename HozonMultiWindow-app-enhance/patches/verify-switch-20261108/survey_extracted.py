"""Survey the existing actual full DEX extraction; no synthesis or app execution."""
from pathlib import Path
import json
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / '.tools/app-enhance/scripts')]
from release_contract import read_json, sha, load_normalizer, canonical_class
from snapshot_log_methods import parse_methods
from aep_runtime import canonical_smali

normalized = load_normalizer(read_json(ROOT / 'metadata/build-baseline.json'), canonical_smali)
root = ROOT / '.work/release-20261108T154033959/final-extracted'
report = {'status': 'running', 'classes': 0, 'methods': 0, 'failures': [], 'differentClasses': [],
          'padding': [], 'baselineSha256': sha(ROOT / 'metadata/build-baseline.json'), 'unitTestsRun': False}
started = time.monotonic()
for folder in sorted(root.glob('classes*')):
    if not folder.is_dir():
        continue
    source_dir = ROOT / 'target/decoded' / ('smali' if folder.name == 'classes' else 'smali_' + folder.name)
    for path in sorted(folder.rglob('*.smali')):
        report['classes'] += 1
        owner, methods = parse_methods(path.read_bytes())
        report['methods'] += len(methods)
        try:
            for signature, method in methods.items():
                _, removed = normalized(method['text'], signature)
                if removed:
                    report['padding'].append({'class': owner, 'method': signature, 'removed': removed})
            source = source_dir / path.relative_to(folder)
            if not source.is_file():
                report['differentClasses'].append({'class': owner, 'reason': 'absent from decoded source'})
            elif canonical_class(source.read_bytes(), normalized, canonical_smali) != canonical_class(path.read_bytes(), normalized, canonical_smali):
                report['differentClasses'].append({'class': owner, 'reason': 'canonical difference'})
        except Exception as error:
            report['failures'].append({'class': owner, 'method': signature, 'error': repr(error)})
    print(json.dumps({'folder': folder.name, 'classes': report['classes'], 'methods': report['methods'], 'failures': len(report['failures']), 'different': len(report['differentClasses'])}), flush=True)
report['status'] = 'passed' if not report['failures'] and not report['differentClasses'] else 'failed'
report['elapsedSeconds'] = round(time.monotonic() - started, 3)
out = ROOT / '.work/verify-switch-20261108/full-extraction-survey.json'
out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({k: report[k] for k in ('status', 'classes', 'methods', 'failures', 'differentClasses', 'elapsedSeconds')}, ensure_ascii=False), flush=True)
assert report['status'] == 'passed'
