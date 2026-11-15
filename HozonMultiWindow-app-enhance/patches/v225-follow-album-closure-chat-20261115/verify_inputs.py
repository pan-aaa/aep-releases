"""Focused read-only source/evidence binding. Does not execute app code or replay media."""
import hashlib
import json
from datetime import datetime, timezone, timedelta
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
JAVA = 'target/java/com/hozonauto/netahome/dockcard/media/'
SMALI = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
CORE = [
    'sources/BrowserSession', 'sources/PlaybackSourceFollower',
    'sources/SelectedObservationOwner', 'sources/SourceRuntime',
    'sources/SourceDirectory', 'sources/SelectionGuard', 'sources/SourceAvailability',
    'sources/FollowDiagnostics', 'ExternalLyrics', 'HistoricalLyricsClient',
    'OfflineMusicDiagnostics', 'AlbumTieDiagnostics',
]
HOSTS = [
    'target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali',
    SMALI + 'DockCardMediaHolder.smali', SMALI + 'voiceanim/SoundIconViewHelper.smali',
    SMALI + 'MediaStatusManager$5.smali',
]
SCRIPTS = [
    'scripts/offline_music_export.py', 'scripts/album_tie_export.py',
    'scripts/export_delegate.py', 'scripts/export_music_identity.py',
    'scripts/export_music_route.py', 'scripts/f10_contract.py',
]
INTEGRATION = 'patches/v225-mainline-integration-20261115/'
REFERENCES = [
    INTEGRATION + 'FINAL-RELEASE-INPUTS.json',
    INTEGRATION + 'INTEGRATION-VERIFICATION.json',
    INTEGRATION + 'validation-candidate/REPORT.json',
    INTEGRATION + 'validation-candidate/SDK-ACTUAL-HOST-ABI.json',
    'patches/v225-album-tie-resolution-20261115-r2/VALIDATION.json',
    'patches/v225-final-reception-root-20261115/FINAL-RECEPTION.json',
    '.work/feature-generation-ka_x46ao/report.json',
]


def read_json(relative):
    return json.loads((ROOT / relative).read_text(encoding='utf-8-sig'))


def digest(relative):
    data = (ROOT / relative).read_bytes()
    return {'path': relative, 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}


def save(name, value):
    with (OUT / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    pins = read_json(INTEGRATION + 'FINAL-RELEASE-INPUTS.json')
    generated = read_json('.work/feature-generation-ka_x46ao/report.json')
    source_pins = {row['path']: row['sha256'] for row in generated['sources']}
    focused = [JAVA + name + '.java' for name in CORE]
    # Base smali only; the already completed 207-class closure is referenced, not regenerated.
    focused += [SMALI + name + '.smali' for name in CORE]
    focused += HOSTS + SCRIPTS
    inputs = []
    failures = []
    for relative in focused:
        row = digest(relative)
        row['release_input_sha256'] = pins.get(relative)
        row['matches_release_input'] = row['sha256'] == pins.get(relative)
        if relative in source_pins:
            row['matches_generation_source'] = row['sha256'] == source_pins[relative]
        if not row['matches_release_input'] or row.get('matches_generation_source') is False:
            failures.append(relative)
        inputs.append(row)
    inherited = read_json(INTEGRATION + 'INTEGRATION-VERIFICATION.json')
    report = read_json(INTEGRATION + 'validation-candidate/REPORT.json')
    abi = read_json(INTEGRATION + 'validation-candidate/SDK-ACTUAL-HOST-ABI.json')
    album = read_json('patches/v225-album-tie-resolution-20261115-r2/VALIDATION.json')
    generation_hash = digest('.work/feature-generation-ka_x46ao/report.json')['sha256']
    dex = digest(INTEGRATION + 'validation-candidate/candidate-host.dex')
    evidence_checks = {
        'generation_report_passed': generated['status'] == 'passed',
        'generation_hash_matches_integration': generation_hash == inherited['generationSha256'],
        'generation_hash_matches_static_readback_report': generation_hash == report['sourceGenerationSha256'],
        'sdk_actual_host_abi_has_no_errors': abi['errors'] == [] and abi['unresolvedInheritedMembers'] == [],
        'prior_five_static_commands_exited_zero': len(report['commands']) == 5 and all(row['exitCode'] == 0 for row in report['commands']),
        'prior_strict_readback_equal': report['strictDebugOnlyReadbackEqual'] is True,
        'prior_assembled_dex_still_matches': dex['sha256'] == report['assembledDexSha256'] == inherited['assembledDexSha256'],
        'album_prior_real_log_validation_passed': album['status'] == 'passed' and album['unitTestsRun'] is False and album['simulatedRows'] is False,
        'album_prior_54_legacy_outputs_equal': len(album['compatibility']) == 54 and all(row['byteEqual'] for row in album['compatibility']),
    }
    failures += [key for key, passed in evidence_checks.items() if not passed]
    anchors = {}
    tokens = {
        JAVA + 'sources/SelectedObservationOwner.java': [
            'private boolean completeInitialAnchor()', 'void cardDelegated(',
            '@Override public void run()', 'private Scan read(', 'boolean captureComplete()',
            'void delegateDiagnostic(',
        ],
        JAVA + 'sources/BrowserSession.java': [
            'private int delegateConfirm(', 'private boolean delegateIdentity()',
            'private static boolean delegateSameMetadata(', 'int reconcileDelegated(',
            'private boolean valid()', 'private void publish()',
        ],
        JAVA + 'sources/PlaybackSourceFollower.java': [
            'boolean acceptsOem(', 'private Sample read(boolean reconcile,boolean allowRecovery)',
            'boolean captureComplete()', 'private void log(',
        ],
        JAVA + 'sources/SourceRuntime.java': [
            'public static void desktopCreated(', 'public static boolean prepareCard(',
            'private static void attachCard(', 'static void directoryChanged(',
            'public static void onOemSourceChanged(', 'private static void deliverPendingOem(',
            'private static void followSelection(', 'static boolean followPublic(',
            'public static void restoreSelection(', 'static boolean acceptObservation(',
            'static boolean delegateCurrent(', 'static void reconcileDelegated(',
        ],
        JAVA + 'HistoricalLyricsClient.java': [
            'Document fetch(', 'private static long match(', 'private static long albumChoice(',
            'private static String candidateAlbum(', 'private static String normalizeAlbum(',
        ],
        'scripts/offline_music_export.py': ['def observation_append(', 'def main():', 'export_album_tie(a.logs,a.out)'],
        'scripts/export_delegate.py': ['def parse_line(', 'def export(', 'def main():'],
        'scripts/album_tie_export.py': ['def parse_line(', 'def encoded(', 'def export('],
    }
    for relative, sought in tokens.items():
        lines = (ROOT / relative).read_text(encoding='utf-8').splitlines()
        anchors[relative] = {
            token: [index for index, line in enumerate(lines, 1) if token in line]
            for token in sought
        }
    save('INPUTS.json', {
        'schema': 'v225-follow-album-focused-inputs-v1',
        'at': datetime.now(timezone(timedelta(hours=8))).isoformat(),
        'head_observed': subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip(),
        'inputs': inputs, 'references': [digest(path) for path in REFERENCES],
        'prior_assembled_dex': dex, 'anchors': anchors,
        'scope': 'Only listed source, base generated classes, four host seams, six exporters and seven existing evidence references. No full inventory, regeneration or archival copy.',
    })
    result = {
        'status': 'focused-static-binding-passed' if not failures else 'focused-static-binding-failed',
        'current_source_files_checked': len(inputs),
        'current_source_pin_mismatches': [row['path'] for row in inputs if not row['matches_release_input']],
        'inherited_evidence_checks': evidence_checks, 'failures': failures,
        'new_compile_or_abi_execution': False, 'new_full_apk_build': False,
        'unit_tests_run': False, 'application_or_media_simulated': False,
        'device_operations': 0, 'production_or_git_writes': False,
        'new_behavior_defects_proved_in_covered_scope': 0,
        'behavior_candidate_created': False,
        'neta_silent_control_reconciliation': 'Existing event-driven contract limitation; not a proved contract defect or field root cause. No Browser change or polling added.',
        'new_v9_real_samples_in_inherited_evidence': album['newV9RuntimeSamples'],
        'runtime_verified': False,
        'disposition': 'Static investigation delivered. Natural cold-start/reopen, callback silence, legitimate joined public/OEM A-to-B-to-A and album v9 branches remain unaccepted. Both cars have overlapping symptoms; car label is not a cause.',
    }
    save('RESULT.json', result)
    print(json.dumps({key: result[key] for key in ('status', 'current_source_files_checked', 'failures', 'runtime_verified')}, ensure_ascii=False))
    return 0 if not failures else 1


if __name__ == '__main__':
    raise SystemExit(main())
