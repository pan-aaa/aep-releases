"""Materialize two-file candidates; never apply them to production."""
import ast
import difflib
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]

WRAPPER = '''
# Keep the historical baseline bytes unchanged. Only const/4 spelling changes;
# retain its opcode, register, signed nibble value, and all other normalized rows.
_historical_normalized = normalized
_const4_literal = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')

def normalized(text, signature):
    result, padding = _historical_normalized(text, signature)
    rows = []
    for line in result.splitlines():
        matched = _const4_literal.fullmatch(line)
        if matched:
            literal = matched[2]
            value = int(literal, 16 if '0x' in literal else 10)
            if not -8 <= value <= 7:
                raise ValueError('const/4 literal outside signed nibble: ' + signature)
            line = matched[1] + str(value)
        rows.append(line)
    return '\\n'.join(rows), padding

'''


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def main():
    suffix = '' if len(sys.argv) == 1 else '-' + sys.argv[1]
    assert suffix in {'', '-r2'}
    frozen = json.loads((ROOT / 'patches/v218-mainline-integration-20261110/FREEZE.json').read_bytes())
    branch = (HERE / 'v218_reverify_branch.py').read_text(encoding='utf-8')
    branch = branch[branch.index('\ndef validate_v218'):]
    candidates = []
    for relative in ['scripts/verify_release.py', 'scripts/reverify_release.py']:
        before = (ROOT / relative).read_bytes()
        assert sha(before) == frozen['inputs'][relative]
        snapshot = HERE / 'sources' / relative
        if snapshot.exists():
            assert snapshot.read_bytes() == before
        else:
            snapshot.parent.mkdir(parents=True, exist_ok=True)
            with snapshot.open('xb') as stream:
                stream.write(before)
        text = before.decode('utf-8')
        ending = '\r\n' if b'\r\n' in before else '\n'
        if relative.endswith('/verify_release.py'):
            anchor = "exec(compile(ast.Module(body=[node],type_ignores=[]),str(ROOT/'metadata/build-baseline.json'),'exec'))" + ending
            assert text.count(anchor) == 1
            after = text.replace(anchor, anchor + WRAPPER.replace('\n', ending), 1)
        else:
            anchor = "    if freeze_path == ROOT / 'patches/verify-fields-v213-20261109/FREEZE.json':" + ending
            assert text.count(anchor) == 1
            addition = ("    if freeze_path == ROOT / 'patches/verify-const4-v218-20261110/FREEZE.json':\n"
                        "        return validate_v218(old_audit, freeze_path, plan_path, config, receipt)\n").replace('\n', ending)
            after = text.replace(anchor, addition + anchor, 1)
            anchor = 'def run(old_audit_value, freeze_value, plan_path):' + ending
            assert after.count(anchor) == 1
            after = after.replace(anchor, branch.replace('\n', ending) + ending + ending + anchor, 1)
        raw = after.encode('utf-8')
        ast.parse(after, filename=relative)
        destination = HERE / ('candidate' + suffix) / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        with destination.open('xb') as stream:
            stream.write(raw)
        diff = ''.join(difflib.unified_diff(text.splitlines(keepends=True), after.splitlines(keepends=True),
                                           fromfile='before/' + relative, tofile='candidate/' + relative))
        diff_path = HERE / ('diffs' + suffix) / (Path(relative).name + '.diff')
        diff_path.parent.mkdir(parents=True, exist_ok=True)
        with diff_path.open('x', encoding='utf-8', newline='') as stream:
            stream.write(diff)
        candidates.append(dict(target=relative, beforeSha256=sha(before), afterSha256=sha(raw),
                               candidate=destination.relative_to(HERE).as_posix(),
                               preimage=snapshot.relative_to(HERE).as_posix(), diff=diff_path.relative_to(HERE).as_posix()))
    result = dict(status='candidate-only-not-applied', targets=candidates, sharedFilesChanged=False,
                  metadataChanged=False, baselineNormalizedSourceChanged=False,
                  verificationFreezePath='patches/verify-const4-v218-20261110/FREEZE.json',
                  baseFreeze=dict(path='patches/v218-mainline-integration-20261110/FREEZE.json',
                                  sha256='d0b9a58e811bdd91a19fd81311bf9d1b54ed267bf1d992f88f528a11e28a0018'),
                  independentReviewPending=True, approved=False, frozen=False, resumed=False)
    with (HERE / ('CANDIDATE' + suffix + '.json')).open('x', encoding='utf-8', newline='\n') as stream:
        json.dump(result, stream, ensure_ascii=False, indent=2); stream.write('\n')
    print(json.dumps(result, ensure_ascii=False))


if __name__ == '__main__':
    main()
