"""Receive recorded car1 deployment evidence; no device access or package mutation."""
from pathlib import Path
from datetime import datetime
import hashlib
import json
import re

REPO = Path(__file__).resolve().parents[3]
PROJECT = REPO / 'HozonMultiWindow-app-enhance'
LOCAL = PROJECT / '.work/car1-v212-install-20261109'
OUTPUT = Path(__file__).with_name('car1-v212-deployment-20261109.json')
BUILD = 'multiwindow-05.33.33-20261109-081722089'
APK_SHA = 'd0be4b34e9c5b2a80aaa983e1ba82642c7cb0b4277d64cb1a5f8184a5bce034e'
AEP_SHA = '9d5a5907d8efe258428184c43bf47d27962bcffc7872b07fc2e0f93974caafdb'
REMOTE_AEP = '/data/local/tmp/aep-multiwindow-v212-car1-20261109-0927.aep'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read(name):
    return (LOCAL / name).read_text('utf-8-sig')


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def main():
    require(not OUTPUT.exists(), 'Preserve the original deployment observation')
    release = json.loads(OUTPUT.with_name('media-v212-release.json').read_text('utf-8'))
    require(release['status'] == 'passed' and release['buildId'] == BUILD, 'Final acceptance missing')
    require(sha(PROJECT / 'out' / (BUILD + '.apk')) == APK_SHA, 'Final APK changed')
    aep = PROJECT / 'out/多窗口桌面-哪吒 L（EP32）-V1.3.1-2026-1109-0817.aep'
    require(sha(aep) == AEP_SHA, 'Final AEP changed')
    checks = json.loads(read('terminal-checks.json'))
    require(all(row['exit'] == 0 for row in checks['commands']), 'Terminal read failed')
    require(read('terminal-aep-sha.stdout.txt').split()[0] == AEP_SHA, 'Remote AEP mismatch')
    require(read('terminal-mounted-sha.stdout.txt').split()[0] == APK_SHA, 'Mounted APK mismatch')
    require(read('mounted-sha-after-request.stdout.txt').split()[0] == APK_SHA, 'Initial mounted check mismatch')
    require(read('process-after-request.stdout.txt').strip() == '24756', 'Post-import PID differs')
    require(read('terminal-process.stdout.txt').strip() == '24756', 'Terminal PID differs')
    log = read('import-live.stdout.txt')
    start = log.index('【AEP广播】开始：' + REMOTE_AEP)
    require('【AEP广播】增强成功' in log[start:], 'Correlated success absent')
    require('增强失败' not in log[start:], 'Import failure observed')
    require(BUILD in log[start:], 'Build marker absent')
    require('HozonMultiWindow.apk' in read('target-maps-after-import.stdout.txt'), 'APK mapping absent')
    generic = json.loads(read('export-after-import/summary.json'))
    availability = json.loads(read('export-after-import/netease_availability_summary.json'))
    require(generic['records'] == 7 and availability['records'] == 4, 'Unexpected export counts')
    require(not generic['input_errors'] and generic['rejected_or_truncated'] == 0
            and availability['rejected_or_truncated'] == 0, 'Export rejected rows')
    require(not generic['skipped_files_due_to_budget'], 'Export budget truncation')
    raw = read('f10-tail-after-import.stdout.txt')
    require(raw.count(' | music_diag | ') == 11, 'Raw/export diagnostic count mismatch')
    groups = generic['groups']
    require(all(g['process'] == '24756-202460209996603' for g in groups), 'Wrong process diagnostics')
    fhl = next(g for g in groups if g['source'] == 'app:com.fenghuolun.audio.player')
    require(fhl['last_failure_reason'] == 'disabled', 'FHL availability differs')
    dump = read('package-com.fenghuolun.audio.player.stdout.txt')
    user0 = re.search(r'User 0:([^\r\n]*)', dump)
    require(user0 is not None and 'installed=true' in user0[1]
            and 'suspended=false' in user0[1] and 'enabled=3' in user0[1], 'FHL PM state differs')
    require('lastDisabledCaller: shell:1000' in dump, 'Last disabled caller observation absent')
    luna = next(g for g in groups if g['source'] == 'app:com.luna.music.car')
    require(luna['last_success_stage'] == 'availability', 'Luna availability differs')
    observations = availability['groups'][0]
    require(observations['reasons'] == {'flag_one': 1, 'helper_enabled': 1, 'source8_present': 2},
            'NetEase availability boundary differs')
    filenames = [
        'aep-structure.stdout.txt', 'aep-structure.stderr.txt', 'import-live.stdout.txt',
        'import-live.stderr.txt', 'mounted-sha-after-request.stdout.txt',
        'process-after-request.stdout.txt', 'target-maps-after-import.stdout.txt',
        'target-logcat-after-import.stdout.txt', 'f10-tail-after-import.stdout.txt',
        'package-com.fenghuolun.audio.player.stdout.txt', 'terminal-checks.json',
        'terminal-aep-sha.stdout.txt', 'terminal-mounted-sha.stdout.txt', 'terminal-process.stdout.txt',
        'export-after-import/summary.json', 'export-after-import/netease_availability_summary.json',
        'export-after-import/timeline.csv', 'export-after-import/netease_availability.csv',
    ]
    artifacts = []
    for name in filenames:
        path = LOCAL / name
        artifacts.append({'path': path.relative_to(PROJECT).as_posix(),
                          'bytes': path.stat().st_size, 'sha256': sha(path)})
    result = {
        'status': 'deployment_and_diagnostics_observed',
        'receivedAt': datetime.now().astimezone().isoformat(),
        'serial': '10.66.40.10:35555', 'buildId': BUILD,
        'authorization': 'User confirmed safely parked and authorized V212 import and desktop restart.',
        'aepSha256': AEP_SHA, 'remoteAepPath': REMOTE_AEP, 'remoteAepHashMatches': True,
        'apkSha256': APK_SHA, 'mountedApkHashMatches': True,
        'importStartDeviceLocalTime': '2026-11-09 09:35:01.589',
        'importSuccessDeviceLocalTime': '2026-11-09 09:35:15.562',
        'desktopPidBefore': 22944, 'desktopPidAfter': 24756,
        'importRestartedDesktop': True, 'extraForcedRestartPerformed': False,
        'genericDiagnosticRows': 7, 'neteaseAvailabilityRows': 4,
        'rawMusicDiagRows': 11, 'rejectedRows': 0,
        'selectedSourceObserved': 'oem:netease',
        'lunaAvailabilityObserved': 'ok',
        'fenghuolunAvailabilityObserved': 'disabled',
        'fenghuolunUser0EnabledSetting': 3,
        'fenghuolunLastDisabledCallerObserved': 'shell:1000',
        'fenghuolunHistoricalWriterIdentified': False,
        'neteaseReasons': observations['reasons'],
        'artifacts': artifacts,
        'finalAcceptanceSha256': sha(OUTPUT.with_name('media-v212-release.json')),
        'playbackOrSelectionChangedByCoordinator': False,
        'packageEnabledSettingsChangedByCoordinator': False,
        'runtimeExternalLyricsVerified': False, 'themePixelsVerified': False,
        'limitations': [
            'Raw device logs and package dumps remain local; this receipt contains hashes and bounded conclusions.',
            'F10 tail is a retained point-in-time sample and does not prove absence of unobserved events.',
            'Availability is not connection, lyric matching, drawing or visible pixels.',
            'Current PM lastDisabledCaller does not identify a historical person, task or write time.',
            'Bounded target logcat snapshot is not a long-term crash or stability audit.',
            'The prior pre-install receipt remains historical evidence and is not rewritten.',
        ],
    }
    OUTPUT.write_bytes((json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    print(json.dumps({'status': result['status'], 'rows': 11, 'pid': 24756,
                      'receipt': str(OUTPUT)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
