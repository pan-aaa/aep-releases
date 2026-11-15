"""Run the unchanged generator; shorten only overlong argv paths relative to its cwd."""
from pathlib import Path
import hashlib
import json
import runpy
import subprocess
import sys

P = Path(__file__).resolve().parent
C = P / 'candidate/project'
generator = C / 'scripts/regenerate_features.py'
original_run = subprocess.run
receipt = dict(generatorSha256=hashlib.sha256(generator.read_bytes()).hexdigest(),
               adaptation='Only absolute paths below subprocess cwd become equivalent relative paths when argv exceeds 30000 characters. Argument order, tool, environment, all inputs and generator predicates remain unchanged.',
               commands=[])

def bounded_run(argv, *args, **kwargs):
    before = list(map(str, argv))
    after = before[:]
    cwd = Path(kwargs['cwd']).resolve()
    if len(subprocess.list2cmdline(before)) > 30000:
        for index, value in enumerate(before[1:], 1):
            path = Path(value)
            if path.is_absolute() and path.is_relative_to(cwd):
                short = str(path.relative_to(cwd))
                assert (cwd / short).resolve() == path.resolve()
                after[index] = short
    receipt['commands'].append(dict(original=before, effective=after,
        originalChars=len(subprocess.list2cmdline(before)), effectiveChars=len(subprocess.list2cmdline(after))))
    assert len(subprocess.list2cmdline(after)) < 32767
    try:
        result = original_run(after, *args, **kwargs)
        receipt['commands'][-1]['exitCode'] = result.returncode
        return result
    finally:
        (P / 'GENERATION-ARGUMENTS.json').write_text(json.dumps(receipt, indent=2) + '\n', encoding='utf-8')

subprocess.run = bounded_run
sys.path.insert(0, str(C / 'scripts'))
sys.argv = [str(generator), '--install']
try:
    runpy.run_path(str(generator), run_name='__main__')
finally:
    subprocess.run = original_run
