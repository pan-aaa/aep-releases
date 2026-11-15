"""Record one authorized original default build and its unchanged freeze checks."""
from pathlib import Path
from datetime import datetime, timezone, timedelta
import hashlib
import json
import subprocess
import sys
import traceback

R = Path(__file__).resolve().parents[2]
P = Path(__file__).resolve().parent
PY = Path('E:/WorkBuddy/resources/vendor/python/python.exe')


def now():
    return datetime.now(timezone(timedelta(hours=8))).isoformat(timespec='milliseconds')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(name, value):
    with (P / name).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2)
        stream.write('\n')


def main():
    assert Path.cwd() == R and Path(sys.executable).resolve() == PY.resolve()
    assert sys.dont_write_bytecode and not sys.flags.optimize
    authorization = json.loads((P / 'AUTHORIZATION-AND-PINS.json').read_bytes())
    # Exclusive marker: this orchestration must never start a second full entry.
    save('ONCE-START.json', dict(at=now(), defaultEntryInvocationsAuthorized=1,
                               command=[str(PY), '-X', 'utf8', '-B', str(R / 'scripts/build_release.py')]))
    commands = []
    entry_count = 0
    try:
        def verify_pins():
            for name, row in authorization['pins'].items():
                assert sha(R / name) == row['sha256'], name

        def run(label, command):
            row = dict(label=label, command=command, cwd=str(R), startedAt=now(),
                       stdout=label + '.stdout.txt', stderr=label + '.stderr.txt')
            with (P / row['stdout']).open('xb') as output, (P / row['stderr']).open('xb') as error:
                child = subprocess.Popen(command, cwd=R, stdout=output, stderr=error,
                                         creationflags=subprocess.CREATE_NO_WINDOW)
                save(label + '.START.json', dict(row, pid=child.pid))
                print(now() + ' ' + label + ' pid=' + str(child.pid), flush=True)
                row['pid'] = child.pid
                row['exitCode'] = child.wait()
            row['endedAt'] = now()
            commands.append(row)
            save(label + '.RESULT.json', row)
            print(now() + ' ' + label + ' exitCode=' + str(row['exitCode']), flush=True)
            return row

        verify_pins()
        frozen_command = [str(PY), '-X', 'utf8', '-B', str(R / 'patches/v225-release-freeze-20261115/freeze_inputs.py'),
                          '--root-parameters', 'patches/v225-mainline-integration-20261115/ROOT-PARAMETERS.json',
                          '--expected-root-parameters-sha256',
                          '5877fc857953b8ba3fdc9af9ceead10b5cf5c1be3f55587c74605255f1dfbed8', '--check']
        pre = run('freeze-precheck', frozen_command)
        assert pre['exitCode'] == 0, 'Original freeze precheck failed; full build was not started'
        pre_result = json.loads((P / pre['stdout']).read_bytes())
        assert pre_result['freezeSha256'] == authorization['pins']['patches/v225-release-freeze-20261115/FREEZE.json']['sha256']
        assert pre_result['inputSetSha256'] == authorization['freezeInputSetSha256']
        audits_before = {v.name for v in (R / '.work').glob('release-*') if v.is_dir()}
        save('AUDITS-BEFORE.json', sorted(audits_before))
        verify_pins()
        entry_count += 1
        entry = run('original-default-entry', [str(PY), '-X', 'utf8', '-B', str(R / 'scripts/build_release.py')])
        # Perform the same original freeze check even when the full entry reports failure.
        post = run('freeze-postcheck', frozen_command)
        verify_pins()
        post_result = json.loads((P / post['stdout']).read_bytes()) if post['exitCode'] == 0 else None
        if post_result is not None:
            assert post_result['freezeSha256'] == pre_result['freezeSha256']
            assert post_result['inputSetSha256'] == pre_result['inputSetSha256']
        audits = sorted(v for v in (R / '.work').glob('release-*') if v.is_dir() and v.name not in audits_before)
        assert len(audits) == 1, 'Expected exactly one original entry audit directory'
        audit = audits[0]
        entry_result_path = audit / 'entry-result.json'
        entry_result = json.loads(entry_result_path.read_bytes()) if entry_result_path.is_file() else None
        build_result_path = audit / 'build-result.json'
        build_result = json.loads(build_result_path.read_bytes()) if build_result_path.is_file() else None
        passed = entry['exitCode'] == post['exitCode'] == 0 and entry_result is not None and entry_result['exitCode'] == 0
        save('EXECUTION.json', dict(status='passed-original-default-entry-and-freeze-checks' if passed else 'failed-retained-no-rerun',
             at=now(), entryInvocations=entry_count, commands=commands, auditDirectory=str(audit),
             entryResult=entry_result, buildResult=build_result,
             freezeSha256=pre_result['freezeSha256'], inputSetSha256=pre_result['inputSetSha256'],
             freezePrecheckExitCode=pre['exitCode'], entryExitCode=entry['exitCode'],
             freezePostcheckExitCode=post['exitCode'], fullBuildRepeated=False,
             metadataWritten=False, gitWritten=False, deviceOperations=0, published=False, runtimeVerified=False))
        assert passed, 'Original entry or postcheck failed; retained evidence, no second build'
    except BaseException as error:
        save('FAILURE.json', dict(at=now(), errorType=type(error).__name__, error=str(error),
             traceback=traceback.format_exc(), entryInvocations=entry_count, commands=commands,
             noRetry=True, retained=True))
        raise


if __name__ == '__main__':
    main()
