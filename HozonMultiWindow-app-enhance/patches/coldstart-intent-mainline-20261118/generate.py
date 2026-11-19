"""Run the unchanged production generator once for the combined C01+C02 source state."""
import subprocess
from common import *

value = contract()
application(value)
assert not (P / 'PRODUCTION-GENERATION-EXECUTION.json').exists()
assert read(R / 'metadata/release-plan.json')['reviewed'] is False
preserve_unrelated()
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
    receipt.update(report=report.relative_to(R).as_posix(), sha256=sha(report))
save(P / 'PRODUCTION-GENERATION-EXECUTION.json', receipt)
assert result.returncode == 0 and 'report' in receipt, receipt
print(json.dumps(receipt, ensure_ascii=False))
