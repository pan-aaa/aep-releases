"""Pin this static audit and prepare one isolated source draft; never execute app code."""
from pathlib import Path
import difflib
import hashlib
import json
import subprocess

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
HEAD = 'df3d80e6ec317ab7bb4b5dff181265e61124fd05'
JAVA = 'target/java/com/hozonauto/netahome/dockcard/media/'
SMALI = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
SOURCE = JAVA + 'ExternalLyrics.java'
GEN = '.work/feature-generation-z0e39p5d/report.json'
INTEGRATION = 'patches/pause-boundary-mainline-20261115/INTEGRATION.json'
VALIDATION = 'patches/pause-boundary-mainline-20261115/validation-candidate/REPORT.json'
DEX = 'patches/pause-boundary-mainline-20261115/validation-candidate/candidate-host.dex'
ABI = 'patches/pause-boundary-mainline-20261115/validation-candidate/SDK-ACTUAL-HOST-ABI.json'


def read(relative):
    return json.loads((ROOT / relative).read_text(encoding='utf-8-sig'))


def digest(relative):
    data = (ROOT / relative).read_bytes()
    return {'path': relative, 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}


def save(relative, value):
    with (OUT / relative).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    commands = []
    for argv in [['git', 'rev-parse', 'HEAD'],
                 ['git', 'diff', '--quiet', '--', 'target', 'scripts', 'metadata', 'out']]:
        result = subprocess.run(argv, cwd=ROOT, capture_output=True, text=True)
        commands.append({'argv': argv, 'exitCode': result.returncode,
                         'stdout': result.stdout.strip(), 'stderr': result.stderr.strip()})
    if commands[0]['exitCode'] != 0 or commands[0]['stdout'] != HEAD:
        raise SystemExit('Fixed HEAD changed; no candidate written')
    if commands[1]['exitCode'] != 0:
        raise SystemExit('Production paths differ from HEAD; no candidate written')
    sources = [JAVA + value + '.java' for value in [
        'ExternalLyrics', 'HistoricalLyricsClient', 'McLyricEngine',
        'OfflineMusicDiagnostics', 'LyricHealth', 'LyricProtocol',
        'sources/BrowserSession', 'sources/SelectedObservationOwner',
        'sources/SourceRuntime', 'sources/SelectionGuard',
        'sources/SourceAvailability', 'sources/SourceCapabilities',
    ]]
    generation = read(GEN)
    source_pins = {row['path']: row['sha256'] for row in generation['sources']}
    generated = [row for row in generation['generated'] if row['path'].startswith(SMALI + 'ExternalLyrics')]
    inputs = []
    for relative in sources:
        row = digest(relative)
        row['generationSha256'] = source_pins[relative]
        row['matchesGeneration'] = row['sha256'] == source_pins[relative]
        inputs.append(row)
    for pin in generated:
        row = digest(pin['path'])
        row['generationSha256'] = pin['sha256']
        row['matchesGeneration'] = row['sha256'] == pin['sha256']
        inputs.append(row)
    before = (ROOT / SOURCE).read_bytes()
    before_sha = hashlib.sha256(before).hexdigest()
    if before_sha != '61add9a21be6ccdc4939171e2da562d5d3279277827de500aba65c0783c7e27a':
        raise SystemExit('ExternalLyrics input changed; no candidate written')
    old = b'if (current == null || current.stamp != stamp || !current.token.equals(controller.getSessionToken())) {'
    new = b'if (current == null || current.closed || current.stamp != stamp || !current.token.equals(controller.getSessionToken())) {'
    if before.count(old) != 1:
        raise SystemExit('Exact edit anchor not unique; no candidate written')
    after = before.replace(old, new, 1)
    (OUT / 'candidate').mkdir()
    with (OUT / 'candidate/ExternalLyrics.java').open('xb') as stream:
        stream.write(after)
    diff = ''.join(difflib.unified_diff(
        before.decode('utf-8').replace('\r\n', '\n').splitlines(keepends=True),
        after.decode('utf-8').replace('\r\n', '\n').splitlines(keepends=True),
        fromfile='a/' + SOURCE, tofile='b/' + SOURCE))
    with (OUT / 'ExternalLyrics.closed-binding.diff').open('x', encoding='utf-8', newline='\n') as stream:
        stream.write(diff)
    integration = read(INTEGRATION)
    validation = read(VALIDATION)
    abi = read(ABI)
    checks = {
        'generationPassed': generation['status'] == 'passed',
        'all12SourcesAnd7ExternalClassesMatchGeneration': len(inputs) == 19 and len(generated) == 7 and all(row['matchesGeneration'] for row in inputs),
        'generationReportMatchesIntegrationAndValidation': digest(GEN)['sha256'] == integration['generation']['sha256'] == validation['sourceGenerationSha256'],
        'validationReportMatchesIntegration': digest(VALIDATION)['sha256'] == integration['validation']['sha256'],
        'inheritedFiveCommandsExitZero': len(validation['commands']) == 5 and all(row['exitCode'] == 0 for row in validation['commands']),
        'inheritedStrictReadbackEqual': validation['strictDebugOnlyReadbackEqual'] is True,
        'inheritedAbiHasNoErrors': abi['errors'] == [] and abi['unresolvedInheritedMembers'] == [],
        'inheritedDexStillMatches': digest(DEX)['sha256'] == validation['assembledDexSha256'] == integration['assembledDexSha256'],
    }
    references = [GEN, INTEGRATION, VALIDATION, ABI, DEX,
        'patches/lyrics-open-audit-20261115/INPUTS.json',
        'patches/lyrics-open-audit-20261115/REPORT.md',
        'patches/coldstart-independent-audit-20261115/REVIEW-COMBINED-FINAL.md',
        'patches/coldstart-independent-audit-20261115/REVIEW-COMBINED-RESULT.json',
        'patches/v225-follow-album-closure-chat-20261115/INPUTS.json',
        'patches/v225-follow-album-closure-chat-20261115/REPORT.md',
        'patches/v225-follow-album-closure-chat-20261115/RESULT.json',
        'docs/media-static-closure-20261116.md',
        'docs/media-v225-v224-comparison.md',
        'patches/v225-existing-behavior-evidence-20261115/ACCEPTANCE.md',
    ]
    save('INPUTS.json', {'head': HEAD, 'inputs': inputs,
                        'references': [digest(path) for path in references]})
    save('CANDIDATE.json', {
        'source': SOURCE, 'beforeSha256': before_sha,
        'candidatePath': 'candidate/ExternalLyrics.java',
        'afterSha256': hashlib.sha256(after).hexdigest(),
        'beforeBytes': len(before), 'afterBytes': len(after),
        'edit': 'Add current.closed to the existing observe replacement condition; retain original stop/new Binding/refresh.',
        'diffSha256': hashlib.sha256(diff.encode('utf-8')).hexdigest(),
        'compiled': False, 'productionModified': False, 'runtimeVerified': False,
    })
    save('RESULT.json', {
        'status': 'static-finding-candidate-frozen' if all(checks.values()) else 'binding-failed',
        'findingCount': 1, 'finding': 'Closed Binding remains current and same-stamp/token Browser publication cannot replace it.',
        'evidenceChecks': checks, 'readOnlyGitCommands': commands,
        'newCompilation': False, 'unitTestsRun': False, 'appOrMediaExecution': False,
        'networkOrAdbOperations': False, 'productionOrGitWrites': False,
        'fieldRootCauseConfirmed': False,
    })
    print(json.dumps({'checks': checks, 'candidateSha256': hashlib.sha256(after).hexdigest()}, ensure_ascii=False))
    return 0 if all(checks.values()) else 1


if __name__ == '__main__':
    raise SystemExit(main())
