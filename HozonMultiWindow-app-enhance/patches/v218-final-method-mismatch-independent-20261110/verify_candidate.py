"""Verify embedded candidate on the fixed real source/final method pairs only."""
import ast
import datetime
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
from diagnose import HERE, ROOT, AUDIT, OWNER, Dex, sha, load, save


def main():
    arguments = [arg for arg in sys.argv[1:] if arg not in {'--check', '--snapshots-only'}]
    check_only = '--check' in sys.argv
    snapshots_only = '--snapshots-only' in sys.argv
    assert not snapshots_only or check_only
    suffix = '' if not arguments else '-' + arguments[0]
    assert suffix in {'', '-r2'}
    pins = {row['path']: row for row in load(HERE / 'SOURCE-PINS.json')['sources']}

    def fixed(relative):
        row = pins[relative]
        raw = (HERE / row['snapshot']).read_bytes() if snapshots_only else (ROOT / relative).read_bytes()
        assert sha(raw) == row['sha256']
        if 'snapshot' in row:
            assert (HERE / row['snapshot']).read_bytes() == raw
        return raw

    runtime_relative = '.tools/app-enhance/scripts/aep_runtime.py'
    nodes = [n for n in ast.parse(fixed(runtime_relative).decode('utf-8')).body
             if isinstance(n, ast.FunctionDef) and n.name in {'uncomment', 'canonical_smali'}]
    namespace = {'re': re}
    exec(compile(ast.Module(body=nodes, type_ignores=[]), runtime_relative, 'exec'), namespace)
    canonical = namespace['canonical_smali']
    baseline = json.loads(fixed('metadata/build-baseline.json'))
    node = next(n for n in ast.parse(baseline['normalizedSource']).body if isinstance(n, ast.FunctionDef) and n.name == 'normalized')
    namespace = {'re': re, 'canonical_smali': canonical}
    exec(compile(ast.Module(body=[node], type_ignores=[]), 'frozen-normalizedSource', 'exec'), namespace)
    original = namespace['normalized']
    candidate = load(HERE / ('CANDIDATE' + suffix + '.json'))
    candidate_paths = {row['target']: row for row in candidate['targets']}
    verification_text = (HERE / candidate_paths['scripts/verify_release.py']['candidate']).read_text(encoding='utf-8')
    original_text = fixed('scripts/verify_release.py').decode('utf-8')
    wrapper_start = verification_text.index('# Keep the historical baseline bytes unchanged.')
    wrapper_end = verification_text.index("inv=json.loads((AUDIT/'invocation.json')", wrapper_start)
    wrapper = verification_text[wrapper_start:wrapper_end]
    # Only wrapper insertion is allowed; the entire existing verifier is retained.
    assert verification_text[wrapper_start - 1] == '\n'
    removed = verification_text[:wrapper_start - 1] + verification_text[wrapper_end:]
    assert removed == original_text.replace('\r\n', '\n')
    exec(compile(ast.parse(wrapper), 'candidate-embedded-wrapper', 'exec'), namespace)
    embedded = namespace['normalized']
    parser_relative = 'scripts/snapshot_log_methods.py'
    parser_nodes = [node for node in ast.parse(fixed(parser_relative).decode('utf-8')).body
                    if isinstance(node, ast.FunctionDef) and node.name in {'sha256', 'parse_methods'}]
    assert len(parser_nodes) == 2
    parser_namespace = {'re': re, 'hashlib': hashlib}
    exec(compile(ast.Module(body=parser_nodes, type_ignores=[]), parser_relative, 'exec'), parser_namespace)
    parse_methods = parser_namespace['parse_methods']
    result = load(HERE / 'RESULT.json')
    counts = dict(methods=0, realConst4Rows=0, normalizedTextRows=0, exactComparisons=0)
    cases = []
    for row in result['classSurvey']:
        source_raw, final_raw = fixed(row['source']), fixed(row['final'])
        _, source = parse_methods(source_raw)
        _, final = parse_methods(final_raw)
        for signature in source:
            left_original = original(source[signature]['text'], signature)
            right_original = original(final[signature]['text'], signature)
            left = embedded(source[signature]['text'], signature)
            right = embedded(final[signature]['text'], signature)
            assert left[0] == right[0]
            assert left[1] == left_original[1] and right[1] == right_original[1]
            counts['methods'] += 1
            counts['exactComparisons'] += 1
            for before, after in [(left_original[0], left[0]), (right_original[0], right[0])]:
                old_lines, new_lines = before.splitlines(), after.splitlines()
                assert len(old_lines) == len(new_lines)
                counts['normalizedTextRows'] += len(old_lines)
                for old, new in zip(old_lines, new_lines):
                    matched = namespace['_const4_literal'].fullmatch(old)
                    if matched:
                        value = int(matched[2], 16 if '0x' in matched[2] else 10)
                        assert -8 <= value <= 7 and new == matched[1] + str(value)
                        counts['realConst4Rows'] += 1
                    else:
                        assert old == new
            if left_original[0] != right_original[0]:
                cases.append(dict(owner=row['owner'], signature=signature,
                                  originalUnequal=True, embeddedWrapperEqual=True))
    assert counts['methods'] == 1579 and len(cases) == 3

    # Exact raw DEX readback for the third mismatch, including its receiver field.
    dex_raw = fixed('.work/release-20261110T204757016/final-extracted/classes2.dex')
    dex = Dex(dex_raw)
    owner = 'Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;'
    code = dex.code(dex.codes(owner)['sPositionTerminal()V'])
    units = code['codeUnits']
    assert code['registers'] == 3 and code['incoming'] == 1 and code['outgoing'] == 2
    assert len(units) == 9 and units[0] == 0x2054 and units[2] == 0x2112
    assert units[3] == 0x206e and units[5:] == [0x0010, 0x000e, 0x000d, 0x000e]
    assert dex.method(units[4]) == (OWNER, 'sPosition(I)V')
    field_count, field_offset = dex.u32(80), dex.u32(84)
    field_index = units[1]
    assert field_index < field_count
    at = field_offset + field_index * 8
    field = dict(owner=dex.type(dex.u16(at)), type=dex.type(dex.u16(at + 2)),
                 name=dex.string(dex.u32(at + 4)), index=field_index)
    assert field['owner'] == owner and field['type'] == OWNER and field['name'] == 'this$0'
    assert code['tryRegions'] == [dict(start=0, length=6, handlers=[dict(type='Ljava/lang/Throwable;', target=7)])]
    terminal = dict(dexSha256=sha(dex_raw), owner=owner, signature='sPositionTerminal()V',
                                  code=code, exactField=field,
                                  decodedExactShape=['iget-object v0, v2, ' + owner + '->this$0:' + OWNER,
                                                     'const/4 v1, 2', 'invoke-virtual {v0, v1}, ' + OWNER + '->sPosition(I)V',
                                                     'return-void', 'move-exception v0', 'return-void'])
    if (HERE / 'DEX-TERMINAL.json').exists():
        assert load(HERE / 'DEX-TERMINAL.json') == terminal
    else:
        save('DEX-TERMINAL.json', terminal)

    before_reverify_path = HERE / candidate_paths['scripts/reverify_release.py']['preimage']
    before_reverify = before_reverify_path.read_bytes()
    assert sha(before_reverify) == candidate_paths['scripts/reverify_release.py']['beforeSha256']
    after_reverify = (HERE / candidate_paths['scripts/reverify_release.py']['candidate']).read_bytes()
    old_ast, new_ast = ast.parse(before_reverify), ast.parse(after_reverify)
    old_functions = {n.name: n for n in old_ast.body if isinstance(n, ast.FunctionDef)}
    new_functions = {n.name: n for n in new_ast.body if isinstance(n, ast.FunctionDef)}
    assert new_functions.keys() == old_functions.keys() | {'validate_v218'}
    preserved = []
    for name in old_functions:
        if name == 'validate':
            dispatch = new_functions[name]
            candidates = [i for i, n in enumerate(dispatch.body) if isinstance(n, ast.If)
                          and 'verify-const4-v218-20261110/FREEZE.json' in ast.unparse(n.test)]
            assert len(candidates) == 1
            del dispatch.body[candidates[0]]
        assert ast.dump(old_functions[name], include_attributes=False) == ast.dump(new_functions[name], include_attributes=False), name
        preserved.append(name)
    for row in candidate['targets']:
        assert sha((HERE / row['candidate']).read_bytes()) == row['afterSha256']
        assert sha((HERE / row['preimage']).read_bytes()) == row['beforeSha256']
        if not snapshots_only:
            assert sha((ROOT / row['target']).read_bytes()) == row['beforeSha256']
    output = dict(status='passed-fixed-real-materials', embeddedWrapperComparisons=counts, resolvedOriginalMismatches=cases,
                  remainingMismatches=0, sameOriginalPaddingResults=True,
                  originalNonConstRowsUnchanged=True, originalExceptionTableRowsUnchanged=True,
                  v218ResumeBranchParsed=True, existingReverifyFunctionsUnchanged=preserved,
                  reverifyValidateChange='one exact V218 path dispatch only',
                  branchApprovalReviewAndFreezePending=True, v218ResumeValidateExecuted=False,
                  completeVerificationResumed=False, productionChanged=False, unitTestsRun=0,
                  compilationsRun=0, runtimeVerified=False)
    if check_only:
        assert load(HERE / ('CANDIDATE-VERIFICATION' + suffix + '.json')) == output
    else:
        save('CANDIDATE-VERIFICATION' + suffix + '.json', output)
    if check_only:
        output = dict(output, verifierWrites=False, usingOnlyFixedSnapshots=snapshots_only)
    print(json.dumps(output, ensure_ascii=False))


if __name__ == '__main__':
    main()
