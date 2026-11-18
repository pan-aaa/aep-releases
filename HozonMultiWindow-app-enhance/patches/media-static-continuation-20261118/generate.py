"""Run the unchanged production generator once; never create a full package."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

P = Path(__file__).resolve().parent
R = P.parent.parent
assert sys.dont_write_bytecode and not sys.flags.optimize
assert not (P / 'PRODUCTION-GENERATION-EXECUTION.json').exists()
assert json.loads((P / 'APPLICATION.json').read_bytes())['status'] == 'reviewed_source_applied'
assert json.loads((R / 'metadata/release-plan.json').read_bytes())['reviewed'] is False
old_reports = set((R / '.work').glob('feature-generation-*/report.json'))
argv = [sys.executable, '-X', 'utf8', '-B', str(R / 'scripts/regenerate_features.py'), '--install']
result = subprocess.run(argv, cwd=R, capture_output=True, creationflags=subprocess.CREATE_NO_WINDOW)
for suffix, data in [('stdout', result.stdout), ('stderr', result.stderr)]:
    (P / ('production-generation.' + suffix + '.txt')).write_bytes(data)
reports = set((R / '.work').glob('feature-generation-*/report.json')) - old_reports
receipt = dict(argv=argv, exitCode=result.returncode, productionGeneratorExecutions=1,
    newReports=[p.relative_to(R).as_posix() for p in sorted(reports)], fullApkBuilt=False, runtimeVerified=False)
if len(reports) == 1:
    report = reports.pop()
    receipt.update(report=report.relative_to(R).as_posix(), sha256=hashlib.sha256(report.read_bytes()).hexdigest())
with (P / 'PRODUCTION-GENERATION-EXECUTION.json').open('x', encoding='utf-8', newline='\n') as stream:
    json.dump(receipt, stream, ensure_ascii=False, indent=2)
    stream.write('\n')
assert result.returncode == 0 and 'report' in receipt, receipt
print(json.dumps(receipt, ensure_ascii=False))
