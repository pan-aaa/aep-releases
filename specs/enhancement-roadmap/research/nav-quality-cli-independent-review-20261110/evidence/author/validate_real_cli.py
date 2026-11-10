"""Execute the candidate CLI on existing real captures; no unit tests or synthetic log records."""
import ast
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys

BASE = Path(__file__).resolve().parent
PYTHON = 'E:/WorkBuddy/resources/vendor/python/python.exe'
TOOL = BASE / 'nav_quality_report.py'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_new(path, data):
    with path.open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(json.dumps(data, ensure_ascii=False, indent=2) + '\n')


def main():
    validation = BASE / 'cli-validation-final'
    validation.mkdir(exist_ok=False)
    ast.parse(TOOL.read_text(encoding='utf-8'), filename=str(TOOL))
    tool_sha = digest(TOOL)
    (validation / 'nav_quality_report.py.executed-source').write_bytes(TOOL.read_bytes())
    tails = json.loads((BASE / 'manifests/tails.json').read_bytes())
    controlled = {
        'reverse-tails': {**tails, 'inputs': list(reversed(tails['inputs']))},
        'unscoped-repeat': {**tails, 'inputs': [{k: v for k, v in x.items() if k != 'identity_namespace'}
                                             for x in [tails['inputs'][0], {**tails['inputs'][0], 'id': 'same-tail-unscoped'}]]},
        'digest-mismatch': {**tails, 'inputs': [{**tails['inputs'][0], 'sha256': '0' * 64}]},
        'missing-input': {**tails, 'inputs': [{**tails['inputs'][0], 'path': '../inputs/raw/absent-capture.txt'}]},
        'command-text': {**tails, 'inputs': tails['inputs'][1:6]},
        'duplicate-input-id': {**tails, 'inputs': [tails['inputs'][0], tails['inputs'][0]]},
    }
    for name, descriptor in controlled.items():
        write_new(BASE / 'manifests' / (name + '.json'), descriptor)
    calls = []

    def invoke(name, manifest=None, extra=(), expected=0, output=None):
        argv = [PYTHON, '-X', 'utf8', '-B', str(TOOL)]
        if name == 'help':
            argv += ['--help']
        else:
            argv += ['--manifest', str(BASE / 'manifests' / (manifest + '.json')),
                     '--output', str(output or BASE / 'runs' / ('final-' + name)), *extra]
        started = datetime.now(timezone.utc).isoformat()
        result = subprocess.run(argv, capture_output=True, timeout=30)
        row = {'name': name, 'argv': argv, 'startedAt': started,
               'endedAt': datetime.now(timezone.utc).isoformat(),
               'expectedExitCode': expected, 'actualExitCode': result.returncode,
               'executedToolSha256': tool_sha, 'stdoutSha256': hashlib.sha256(result.stdout).hexdigest(),
               'stderrSha256': hashlib.sha256(result.stderr).hexdigest()}
        (validation / (name + '.stdout')).write_bytes(result.stdout)
        (validation / (name + '.stderr')).write_bytes(result.stderr)
        calls.append(row)
        write_new(validation / (name + '.command.json'), row)
        print(json.dumps({'name': name, 'actualExitCode': result.returncode, 'expected': expected}), flush=True)
        if result.returncode != expected:
            raise AssertionError(f'Unexpected CLI exit: {name}: {result.stderr.decode("utf-8", errors="replace")}')
        if name != 'help' and expected != 2:
            return json.loads((Path(output or BASE / 'runs' / ('final-' + name)) / 'REPORT.json').read_bytes())
        return None

    invoke('help')
    tail = invoke('tails', 'tails')
    head = invoke('heads', 'heads')
    combined = invoke('combined', 'combined')
    repeat = invoke('repeat', 'repeat-tail')
    reverse = invoke('reverse', 'reverse-tails')
    unscoped = invoke('unscoped-repeat', 'unscoped-repeat')
    records = invoke('record-budget', 'tails', ['--max-records', '2'], expected=3)
    total = invoke('total-budget', 'tails', ['--max-total-bytes', '1'], expected=3)
    line = invoke('line-budget', 'tails', ['--max-line-bytes', '512'], expected=3)
    per_file = invoke('input-budget', 'tails', ['--max-input-bytes', '10000'], expected=3)
    mismatch = invoke('digest-mismatch', 'digest-mismatch', expected=3)
    missing = invoke('missing-input', 'missing-input', expected=3)
    command = invoke('command-text', 'command-text')
    original_report_sha = digest(BASE / 'runs/final-tails/REPORT.json')
    invoke('no-overwrite', 'tails', expected=2, output=BASE / 'runs/final-tails')
    assert digest(BASE / 'runs/final-tails/REPORT.json') == original_report_sha
    invoke('output-boundary', 'tails', expected=2, output=BASE / 'forbidden-output')
    assert not (BASE / 'forbidden-output').exists()
    invoke('duplicate-id', 'duplicate-input-id', expected=2)

    assert tail['summary']['sample'] == {'attributedIdentityAnchors': 43, 'conflictedAnchors': 0,
                                         'contentVariants': 43, 'exactContentDuplicateOccurrences': 54}
    assert tail['summary']['health']['attributedIdentityAnchors'] == 47
    assert tail['summary']['health']['exactContentDuplicateOccurrences'] == 61
    assert tail['issueCounts'] == {'tail_leading_fragment_or_invalid_json': 16, 'acquisition_command_text_not_log': 5}
    fab = [row for row in tail['sampleGroups'] if row['group'][3] == 'fab4c17f51c5436b8f8337941d14e10c'][0]
    assert fab['samples'] == 19 and fab['recordedValid']['true'] == 5 and fab['workerOverlapTrue'] == 13
    assert reverse['summary'] == tail['summary'] and reverse['sampleGroups'] == tail['sampleGroups']
    assert head['issueCounts']['head_trailing_fragment_or_invalid_json'] == 10
    assert unscoped['summary']['sample']['attributedIdentityAnchors'] == 2 * repeat['summary']['sample']['attributedIdentityAnchors']
    assert all(r['crossInputAttribution'] == 'unknown-isolated-to-input' for r in unscoped['inputs'])
    assert records['analysisStatus'] == total['analysisStatus'] == line['analysisStatus'] == per_file['analysisStatus'] == 'incomplete-input-processing'
    assert total['summary']['sample']['attributedIdentityAnchors'] == 0 and total['processedBytes'] == 0
    assert line['summary']['sample']['attributedIdentityAnchors'] == 0 and line['issueCounts']['line_byte_budget'] > 0
    assert not mismatch['inputs'][0]['inputTrusted'] and mismatch['summary']['sample']['attributedIdentityAnchors'] == 0
    assert not missing['inputs'][0]['inputTrusted'] and missing['inputs'][0]['failure'] == 'FileNotFoundError'
    assert command['summary']['sample']['attributedIdentityAnchors'] == command['summary']['health']['attributedIdentityAnchors'] == 0
    assert command['dataQualityVerdict'] == 'not assessed as pass/fail'
    assert all(row['diagnosticLossObserved'] == row['samples'] for row in tail['sampleGroups'])
    assert sum(row['inputGroupTruncationObserved'].get('dynamic', 0) for row in tail['sampleGroups']) > 0
    assert digest(TOOL) == tool_sha
    sources = json.loads((BASE / 'SOURCES.json').read_bytes())
    for row in sources['files']:
        assert digest(BASE / row['snapshotPath']) == row['sha256']
        assert digest(Path(row['originalPath'])) == row['sha256']
    result = {
        'status': 'passed-listed-real-cli-acceptance-checks', 'cliCommands': len(calls),
        'toolSha256': tool_sha, 'baselineSampleIdentities': 43, 'baselineHealthContentAnchors': 47,
        'baselineLegacyUnparseableLines': 21,
        'splitLegacyUnparseableLines': tail['issueCounts'],
        'realCombinedSummary': combined['summary'], 'originalFilesRehashedUnchanged': len(sources['files']),
        'coverageNotClaimed': ['same-key different-content conflicts (not observed in real captures)',
                              'complete JSON record missing generation/revision/session (not observed)',
                              'unknown schema/revision, duplicate JSON keys or invalid UTF8 (not observed)',
                              'oversized input growth, concurrent edits and malicious filesystem races',
                              'full-file/whole-trip ingestion, actual sixth-volume eviction or runtime quality'],
        'controlledManifestCases': ['digest mismatch', 'absent input path', 'duplicate input id'],
        'syntheticLogRecords': 0, 'unitTests': 0, 'productionComplete': False,
        'independentReview': 'pending-mainline-assignment', 'commands': calls,
    }
    write_new(validation / 'VERIFICATION.json', result)
    print(json.dumps({k: v for k, v in result.items() if k != 'commands'}, ensure_ascii=False, indent=2))
    return 0


if __name__ == '__main__':
    sys.exit(main())
