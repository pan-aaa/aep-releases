"""Bounded, read-only music diagnostic snapshots from the explicitly selected car."""
import argparse
import csv
from datetime import datetime
import json
from pathlib import Path
import subprocess
import sys
import time


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--adb', required=True, type=Path)
    parser.add_argument('--serial', required=True)
    parser.add_argument('--out', required=True, type=Path)
    parser.add_argument('--samples', type=int, default=20)
    parser.add_argument('--interval', type=int, default=15)
    args = parser.parse_args()
    if not 1 <= args.samples <= 40 or not 5 <= args.interval <= 60:
        parser.error('Use 1..40 samples and 5..60 seconds between samples')
    args.out.mkdir(parents=True, exist_ok=False)
    command = "grep -F -e ' | music_diag | ' -e ' | music_follow | ' /storage/emulated/0/Download/zq-log/Mutwindown/mutwindown-*.log"
    exporter = Path(__file__).with_name('offline_music_export.py')
    seen = set()
    results = []
    interesting = {'selection', 'browser_connect', 'browser_close', 'session_compat',
                   'request_started', 'request_failed', 'request_matched', 'document_accepted',
                   'document_rejected', 'host_geometry', 'capability', 'manual_veto_retired',
                   'selected_recovery', 'native_pause_receipt', 'pause_document_retire', 'pause_display_invalidated'}
    try:
        for index in range(args.samples):
            prefix = args.out / ('sample-%03d' % index)
            row = {'sample': index, 'capturedAt': datetime.now().astimezone().isoformat()}
            try:
                result = subprocess.run([str(args.adb), '-s', args.serial, 'shell', command],
                                        capture_output=True, timeout=30)
                prefix.with_suffix('.stdout.txt').write_bytes(result.stdout)
                prefix.with_suffix('.stderr.txt').write_bytes(result.stderr)
                row['adbExitCode'] = result.returncode
                if result.returncode == 0:
                    exported = subprocess.run([sys.executable, '-X', 'utf8', '-B', str(exporter),
                                               str(prefix.with_suffix('.stdout.txt')), '--out', str(prefix)],
                                              capture_output=True, timeout=30)
                    prefix.with_suffix('.export.stdout.txt').write_bytes(exported.stdout)
                    prefix.with_suffix('.export.stderr.txt').write_bytes(exported.stderr)
                    row['exportExitCode'] = exported.returncode
                    if exported.returncode == 0:
                        summary = json.loads((prefix / 'summary.json').read_text(encoding='utf-8'))
                        row.update({key: summary[key] for key in ['records', 'rejected_or_truncated', 'input_errors']})
                        changes = []
                        with (prefix / 'timeline.csv').open(encoding='utf-8-sig', newline='') as stream:
                            for event in csv.DictReader(stream):
                                identity = tuple(event.values())
                                if identity in seen:
                                    continue
                                seen.add(identity)
                                if event['stage'] in interesting:
                                    changes.append({key: event[key] for key in ['process', 'source', 'selection',
                                                    'connection', 'flow', 'request', 'wall_ms', 'stage', 'reason']})
                        row['newEvents'] = changes
                        observation = json.loads((prefix / 'selected_observation_summary.json').read_text(encoding='utf-8'))
                        row['selectedObservation'] = observation
                        observation_changes = []
                        with (prefix / 'selected_observation.csv').open(encoding='utf-8-sig', newline='') as stream:
                            for event in csv.DictReader(stream):
                                identity = ('v5',) + tuple(event.values())
                                if identity in seen: continue
                                seen.add(identity)
                                observation_changes.append({key: event[key] for key in ['process','source','selection','connection',
                                    'desktop_epoch','card_epoch','observation_epoch','observed_track_epoch','intent_origin','stage','reason','wall_ms']})
                        row['newSelectedObservationEvents'] = observation_changes
                        row['strictOwner'] = json.loads((prefix / 'strict_owner_summary.json').read_text(encoding='utf-8'))
                        owner_changes = []
                        with (prefix / 'strict_owner.csv').open(encoding='utf-8-sig', newline='') as stream:
                            for event in csv.DictReader(stream):
                                identity = ('v7',) + tuple(event.values())
                                if identity in seen: continue
                                seen.add(identity)
                                owner_changes.append({key: event[key] for key in ['process','selection','connection','desktop_epoch',
                                    'card_epoch','owner_revision','owner_ticket','owner_cause','owner_route','owner_record','owner_pending',
                                    'stage','reason','wall_ms']})
                        row['newStrictOwnerEvents'] = owner_changes
                        row['lyricFrames'] = json.loads((prefix / 'lyric_frames_summary.json').read_text(encoding='utf-8'))
                        frame_changes = []
                        with (prefix / 'lyric_frames.csv').open(encoding='utf-8-sig', newline='') as stream:
                            for event in csv.DictReader(stream):
                                identity = ('v8',) + tuple(event.values())
                                if identity in seen: continue
                                seen.add(identity)
                                frame_changes.append({key: event[key] for key in ['process','source','selection','connection',
                                    'flow','request','document_seq','view_revision','frame_kind','frame_cause','row_index',
                                    'raw_position_ms','projected_position_ms','transition','stage','wall_ms']})
                        row['newLyricFrameEvents'] = frame_changes
            except (subprocess.TimeoutExpired, OSError) as error:
                row['error'] = type(error).__name__
            results.append(row)
            (args.out / 'capture.json').write_text(json.dumps({'serial': args.serial, 'readOnly': True,
                'completed': False, 'samples': results}, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
            print(json.dumps(row, ensure_ascii=False), flush=True)
            if index + 1 < args.samples:
                time.sleep(args.interval)
    finally:
        (args.out / 'capture.json').write_text(json.dumps({'serial': args.serial, 'readOnly': True,
            'completed': len(results) == args.samples, 'samples': results}, ensure_ascii=False, indent=2)
            + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
