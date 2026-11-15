"""Read fixed local sources and inventory pause boundaries; never executes app behavior.

No ADB, network, imports of project code, log replay, compilation, tests or Git writes.
The check mode verifies recorded file hashes and repeats the lexical inventory only.
"""
import argparse
import hashlib
import json
import re
from pathlib import Path

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
MEDIA = 'target/java/com/hozonauto/netahome/dockcard/media/'
SMALI = 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/'
JAVA = [
    'McLyricEngine.java', 'HistoricalLyricProvider.java', 'LyricProtocol.java',
    'LyricHost.java', 'SmallLyricView.java', 'LyricFrame.java', 'LyricHealth.java',
    'ExternalLyrics.java', 'OfflineMusicDiagnostics.java', 'LyricDiagnosticStore.java',
    'sources/OemMetadataSnapshot.java', 'sources/SelectionGuard.java',
    'sources/BrowserSession.java', 'sources/PlaybackSourceFollower.java',
    'sources/SelectedObservationOwner.java', 'sources/SourceRuntime.java',
]
HOST = ['MediaStatusManager$5.smali', 'MediaManager.smali', 'MediaStatusManager.smali',
        'DockCardMediaHolder.smali']
EXPORTERS = ['offline_music_export.py', 'export_lyric_health.py', 'lyric_frame_export.py',
             'export_music_route.py', 'capture_music_monitor.py']
DOCS = [
    '../specs/enhancement-roadmap/spec.md', '../specs/enhancement-roadmap/map.md',
    '../specs/enhancement-roadmap/tickets/10-lyrics-migration.md',
    'patches/v225-mainline-integration-20261115/ACCEPTANCE-STATUS.md',
    'patches/v225-existing-behavior-evidence-20261115/ACCEPTANCE.md',
    'patches/v225-existing-behavior-evidence-20261115/REPORT.md',
    'patches/v225-existing-behavior-evidence-20261115/LOCAL-LOG-SUMMARY.json',
    'patches/v225-pause-runtime-investigation-20261115/CHECKPOINT.md',
    'patches/v225-pause-runtime-investigation-20261115/INPUTS.json',
    'docs/media-v225-local-release.md',
]
PATHS = [MEDIA + name for name in JAVA] + [SMALI + name for name in HOST]
PATHS += ['scripts/' + name for name in EXPORTERS] + DOCS
PINS = {
    'patches/v225-pause-runtime-investigation-20261115/CHECKPOINT.md':
        'd20f43d0bb3491dd2f266a76369b14eab1d9a2a91007ca98cef419ca563efdf8',
    'patches/v225-pause-runtime-investigation-20261115/INPUTS.json':
        '5b519631cd7ecbc4bf4cb7791a72efb336fb1ea17c124cb8249758271421275d',
}

# Literal anchors identify reviewed boundaries. They are not behavioral assertions or tests.
ANCHORS = {
    'track_content_comparison': (MEDIA + 'LyricProtocol.java', 'boolean sameSong(Track other)'),
    'session_event_identity': (MEDIA + 'LyricProtocol.java', 'if (closed || version != VERSION || identity != track'),
    'oem_ingress': (MEDIA + 'McLyricEngine.java', 'public static synchronized void onNativeIngress()'),
    'metadata_capture': (MEDIA + 'McLyricEngine.java', 'public static NativeMetadataPause captureNativeMetadataPause('),
    'metadata_confirm': (MEDIA + 'McLyricEngine.java', 'public static void acceptNativeMetadataPause('),
    'metadata_rebuild': (MEDIA + 'McLyricEngine.java', 'if (!next.sameSong(track) || trackIngress != revision)'),
    'track_clear': (MEDIA + 'McLyricEngine.java', 'private static void clearTrack(int diagnosticReason)'),
    'progress_position': (MEDIA + 'McLyricEngine.java', 'public static void onProgress(int positionMs)'),
    'retire_gates': (MEDIA + 'McLyricEngine.java', 'static boolean retireHistoricalPause('),
    'refusal_log_filter': (MEDIA + 'McLyricEngine.java', 'if (confirmedPauseSelection != null && sender != null && sender == session'),
    'confirmed_position_gate': (MEDIA + 'McLyricEngine.java', '|| confirmedPause.positionMs != sample.positionMs || !pauseDocumentAvailable())'),
    'held_record': (MEDIA + 'McLyricEngine.java', 'private static final class PausedDisplay'),
    'held_validity': (MEDIA + 'McLyricEngine.java', 'private static PausedDisplay retainedPause()'),
    'held_render_owner': (MEDIA + 'McLyricEngine.java', 'selected==nativeWindow?selected:held!=null && selected==held.document?held:session,track);'),
    'stale_sample_exit': (MEDIA + 'HistoricalLyricProvider.java', 'if (now - sample.observedElapsedMs > MAX_AGE_MS)'),
    'retire_preconditions': (MEDIA + 'HistoricalLyricProvider.java', 'if (sample == last && documentSent && sample.state == LyricProtocol.PAUSED'),
    'frame_owner_equality': (MEDIA + 'LyricFrame.java', 'return !retired && document==doc && owner==source && track==song'),
    'frame_owner_replacement': (MEDIA + 'LyricHost.java', 'if(frame==null || !frame.matches(doc,source,track))'),
    'external_valid_state': (MEDIA + 'ExternalLyrics.java', 'private static boolean validState('),
    'external_cancel': (MEDIA + 'ExternalLyrics.java', 'void cancel() { if (request != null)'),
    'bound_pause_continuation': (MEDIA + 'sources/PlaybackSourceFollower.java', '// A bound source may pause normally; only discovery requires PLAYING.'),
    'external_delegate_same_token': (MEDIA + 'sources/BrowserSession.java', 'if(!controller.getSessionToken().equals(only.getSessionToken())) return delegateConfirm(5,selected,lease);'),
    'boolean_pause_callback': (SMALI + 'MediaStatusManager$5.smali', '.method public onPlayStateChanged(IZ)V'),
    'metadata_callback': (SMALI + 'MediaStatusManager$5.smali', '.method public onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V'),
}
MUTATION = re.compile(
    r'\b(?:providerDocument|nativeWindow|pausedDisplay|confirmedPause|historicalSample)\s*=(?!=)'
    r'|\b(?:document|request)\s*=\s*null\b|\b(?:view\.)?clear\(LyricFrame\.'
    r'|\bhost\.view\.clear\(|\bExternalLyrics\.(?:stop|close)\('
)
TIMERS = re.compile(r'postDelayed|sendEmptyMessageDelayed|\b(?:MAX_AGE_MS|LEASE_MS|NATIVE_LEASE_MS)\b')
HOST_CALL = re.compile(r'LyricEngine;->(?:onNativeIngress|onPlaybackState|onProgress|onMetadataChanged|'
                       r'onMetadataRemoved|onSourceChanged|guardProgressTask|onSeek|beforeHostUpdate|afterHostUpdate)\(')


def digest(path):
    data = path.read_bytes()
    return {'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}


def inventory():
    facts = {'anchors': {}, 'mutation_sites': [], 'timer_sites': [], 'host_calls': []}
    for key, (name, anchor) in ANCHORS.items():
        lines = (ROOT / name).read_text(encoding='utf-8').splitlines()
        hits = [{'line': i, 'code': line.strip()} for i, line in enumerate(lines, 1) if anchor in line]
        if len(hits) != 1:
            raise RuntimeError('anchor_not_unique:' + key + ':' + str(len(hits)))
        facts['anchors'][key] = {'file': name, **hits[0]}
    for name in [MEDIA + item for item in JAVA]:
        for i, line in enumerate((ROOT / name).read_text(encoding='utf-8').splitlines(), 1):
            if MUTATION.search(line): facts['mutation_sites'].append({'file': name, 'line': i, 'code': line.strip()})
            if TIMERS.search(line): facts['timer_sites'].append({'file': name, 'line': i, 'code': line.strip()})
    for name in [SMALI + item for item in HOST]:
        method = None
        for i, line in enumerate((ROOT / name).read_text(encoding='utf-8').splitlines(), 1):
            if line.startswith('.method '): method = line.strip()
            if HOST_CALL.search(line): facts['host_calls'].append({'file': name, 'method': method, 'line': i, 'code': line.strip()})
    return facts


def checkpoint_receipt():
    for name, expected in PINS.items():
        if digest(ROOT / name)['sha256'] != expected: raise RuntimeError('checkpoint_pin:' + name)
    names = json.loads((ROOT / DOCS[8]).read_text(encoding='utf-8'))['inputs']
    drift = [name for name, expected in names.items() if digest(ROOT / name) != expected]
    if drift: raise RuntimeError('checkpoint_input_drift:' + ','.join(drift))
    return {'inputs_checked': len(names), 'input_bytes': sum(v['bytes'] for v in names.values()), 'drift': drift}


def write_new(name, value):
    with (OUT / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    if args.check:
        manifest = json.loads((OUT / 'MANIFEST.json').read_text(encoding='utf-8'))
        for name, expected in manifest.items():
            if digest(OUT / name) != expected: raise RuntimeError('output_drift:' + name)
        inputs = json.loads((OUT / 'INPUTS.json').read_text(encoding='utf-8'))
        for name, expected in inputs.items():
            if digest(ROOT / name) != expected: raise RuntimeError('input_drift:' + name)
        saved = json.loads((OUT / 'SOURCE-FACTS.json').read_text(encoding='utf-8'))
        if saved != inventory(): raise RuntimeError('inventory_drift')
        receipt = checkpoint_receipt()
        print(json.dumps({'status': 'static_binding_verified', 'files': len(inputs),
                          'anchors': len(saved['anchors']), 'mutation_sites': len(saved['mutation_sites']),
                          'host_calls': len(saved['host_calls']), 'checkpoint': receipt,
                          'new_business_defect_confirmed': False, 'runtime_verified': False}))
        return
    receipt = checkpoint_receipt()
    inputs = {name: digest(ROOT / name) for name in PATHS}
    facts = inventory()
    # Re-read after inventory to expose concurrent writes to these specific inputs.
    if inputs != {name: digest(ROOT / name) for name in PATHS}: raise RuntimeError('input_changed_during_audit')
    write_new('INPUTS.json', inputs)
    write_new('SOURCE-FACTS.json', facts)
    generation_path = OUT / 'candidate/project/.work/feature-generation-beot8xrt/report.json'
    validation_path = OUT / 'validation-candidate/REPORT.json'
    compatibility_path = OUT / 'EXPORT-COMPATIBILITY.json'
    generation = json.loads(generation_path.read_bytes())
    validation = json.loads(validation_path.read_bytes())
    compatibility = json.loads(compatibility_path.read_bytes())
    assert generation['status'] == validation['status'] == compatibility['status'] == 'passed'
    assert generation['inputsUnchanged'] and not generation['stubInDex']
    assert validation['strictDebugOnlyReadbackEqual'] and validation['actualTargetUnchangedDuringValidation']
    write_new('RESULT.json', {
        'date': '2026-11-15', 'scope': 'pause-static-dataflow-and-identity-contract',
        'baseline_head_from_assignment': 'bd8b81a8cb022682099614eaf35b9a4fbb418585',
        'checkpoint': receipt, 'static_inventory_generated': True,
        'new_business_defect_confirmed': False, 'business_candidate_created': False,
        'diagnostic_candidate_created': True, 'production_written': False,
        'git_written': False, 'device_operations': False, 'old_twenty_log_rescan': False,
        'old_log_parser_compatibility_windows': 2,
        'tests_or_simulation_run': False, 'sdk_abi_readback_rerun': True,
        'generation': {'path': str(generation_path.relative_to(OUT)), **digest(generation_path), 'sources': len(generation['sources']), 'classes': len(generation['generated'])},
        'sdk_abi_readback': {'path': str(validation_path.relative_to(OUT)), **digest(validation_path), 'host_definitions': validation['actualTargetDefinitions'], 'sdk_definitions': validation['sdkDefinitions'], 'strict_equal': True},
        'old_export_compatibility': {'path': str(compatibility_path.relative_to(OUT)), **digest(compatibility_path), 'old_outputs_byte_equal': len(compatibility['compatibility']), 'new_runtime_rows': 0},
        'runtime_verified': False, 'incident_status': 'open_await_recurrence_window',
        'static_status': 'diagnostic_candidate_ready_for_independent_review_no_safe_business_delta',
        'diagnostic_limit': '39/refused is non-exhaustive and has no exact gate or raw confirmation/progress pair.',
        'next': 'Mainline independently reviews six-file diagnostic candidate. No production application/full APK here. Use actual recurrence interval before any business change.',
    })
    names = ['audit_static.py', 'STATIC-TRACE.md', 'NEXT-EVIDENCE.md', 'INPUTS.json', 'SOURCE-FACTS.json', 'RESULT.json']
    write_new('MANIFEST.json', {name: digest(OUT / name) for name in names})
    print(json.dumps({'status': 'static_inventory_written', 'files': len(inputs),
                      'anchors': len(facts['anchors']), 'mutation_sites': len(facts['mutation_sites']),
                      'host_calls': len(facts['host_calls']), 'checkpoint': receipt}))


if __name__ == '__main__':
    main()
