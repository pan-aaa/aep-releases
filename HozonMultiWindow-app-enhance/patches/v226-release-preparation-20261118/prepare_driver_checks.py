"""Prepare actual static/help receipts after root supplies finalized business pins.

No approval, freeze, full inventory, build, device or application execution.
Run before seal.py and before the final independent review.
"""
from pathlib import Path
import argparse
import ast
import hashlib
import json
import subprocess
import sys
from _v226_inputs import add_arguments, load

P = Path(__file__).resolve().parent
R = P.parents[1]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    add_arguments(parser)
    args = parser.parse_args()
    configuration = load(args)
    names = ['PREPARATION-CHECK.json', 'driver-help.stdout.txt', 'driver-help.stderr.txt',
             'RESULT.json', 'MANIFEST.json', 'SEAL.json', 'REVIEW-RECEIPT.json', 'FREEZE.json']
    require(not any((P / name).exists() for name in names), 'Do not replace preparation/runtime evidence')
    materialized = json.loads((P / 'materialized/RESULT.json').read_bytes())
    require(materialized['rootParameters'] == configuration['parameterBinding']
            and materialized['reviewed'] is False and materialized['productionWritten'] is False
            and materialized['cumulativeWhitelist'] == configuration['parameters']['expectedCumulativeWhitelist'],
            'Final materialized result differs')
    parsed = {}
    for path in sorted(P.glob('*.py')):
        ast.parse(path.read_bytes(), filename=path.name)
        parsed[path.name] = sha(path)
    origins = json.loads((P / 'ORIGINS.json').read_bytes())['files']
    for name, row in origins.items():
        require(sha(R / name) == sha(P / 'sources' / name) == row['sha256'], 'Origin differs: ' + name)
    result = subprocess.run([sys.executable, '-X', 'utf8', '-B', str(P / 'freeze_inputs.py'), '--help'],
                            cwd=R, capture_output=True, check=False)
    require(result.returncode == 0, 'Real candidate --help failed')
    # These are actual stdout/stderr, never synthesized help or validator evidence.
    for name, data in [('driver-help.stdout.txt', result.stdout), ('driver-help.stderr.txt', result.stderr)]:
        with (P / name).open('xb') as stream:
            stream.write(data)
    report = dict(status='passed-candidate-preparation-only', rootParameters=configuration['parameterBinding'],
                  realHelpExitCode=result.returncode, helpStdoutSha256=sha(P / 'driver-help.stdout.txt'),
                  helpStderrSha256=sha(P / 'driver-help.stderr.txt'), syntaxParsedSources=parsed,
                  originFiles=len(origins), actualMaterializedWhitelist=materialized['cumulativeWhitelist'],
                  productionWritten=False, approvalExecuted=False, freezeExecuted=False, fullBuildStarted=False)
    with (P / 'PREPARATION-CHECK.json').open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(report, stream, ensure_ascii=False, indent=2)
        stream.write('\n')
    print(json.dumps(dict(status=report['status'], productionWritten=False, approvalExecuted=False,
                          freezeExecuted=False, fullBuildStarted=False)))


if __name__ == '__main__':
    main()
