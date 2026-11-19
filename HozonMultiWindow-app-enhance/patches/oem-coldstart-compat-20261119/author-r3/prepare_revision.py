from pathlib import Path
import difflib, hashlib, json, shutil

P = Path(__file__).resolve().parent
R = P.parents[2]
A = P.parent / 'author-r2'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def row(p): return dict(path=p.relative_to(R).as_posix(), sha256=sha(p), bytes=p.stat().st_size)
def save(p, value):
    assert not p.exists()
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert sha(A / 'SOURCE-SEAL.json') == '58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96'
assert not (P / 'candidate').exists() and not (P / 'INPUTS.json').exists()
old, seal = [json.loads((A / name).read_bytes()) for name in ['INPUTS.json', 'SOURCE-SEAL.json']]
assert all(sha(R / x['path']) == x['sha256'] for key in ['sourceInputs', 'hostInputs', 'watchedFiles', 'baselineReceipts', 'designInputs'] for x in old[key])
assert all(sha(R / x['path']) == x['sha256'] for x in seal['sourceClosure'] + seal['hostClosure'])
for item in seal['sourceClosure'] + seal['hostClosure']:
    src = R / item['path']
    dst = P / 'candidate' / src.relative_to(A / 'candidate')
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dst)

host = P / 'candidate/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali'
before = host.read_bytes()
after = before
counts = dict(recovery=1, global_=1, repeat=3)
for label, count in [('recovery_done', 1), ('global_done', 1), ('repeat_done', 3)]:
    a = ('    goto :' + label + '\n').encode()
    b = ('    goto :' + label + '_goto\n').encode()
    assert after.count(a) == count
    after = after.replace(a, b)
    a = ('    :' + label + '\n    return-void\n').encode()
    b = ('    :' + label + '\n    :' + label + '_goto\n    return-void\n').encode()
    assert after.count(a) == count
    after = after.replace(a, b)
reverse = after
for label in ['recovery_done', 'global_done', 'repeat_done']:
    reverse = reverse.replace(('    :' + label + '_goto\n').encode(), b'')
    reverse = reverse.replace(('    goto :' + label + '_goto\n').encode(), ('    goto :' + label + '\n').encode())
assert reverse == before
host.write_bytes(after)
for name in ['prepare_generation.py', 'prepare_validation.py', 'seal_candidate.py', 'verify_reflection.py', 'finalize_verification.py', 'R1-TO-R2.diff']:
    shutil.copyfile(A / name, P / name)
suffix = '''
## r3: spell both terminal branch aliases

The actual r2 API28 union assembled successfully and resolved all actual SDK/host members, but strict readback rejected five new MediaStatusManager methods. Each used one terminal return label for both conditional and normal goto branches. Baksmali emits distinct condition/goto aliases at that same instruction address; the unchanged strict comparator retains both aliases.

r3 changes only those five normal goto label references and adds their corresponding aliases immediately beside the existing terminal return labels. Every instruction, register, try boundary, conditional target and actual instruction address stays the same. All 50 Java files and the other two host files are byte-identical to accepted r2. The original strict comparator is unchanged. The new assembled union must additionally be byte-identical to the r2 union DEX, providing actual encoding evidence in addition to the reversible source-label transform.
'''
(P / 'DESIGN.md').write_text((A / 'DESIGN.md').read_text(encoding='utf-8') + suffix, encoding='utf-8', newline='\n')
(P / 'REVIEW-NOTES.md').write_text((A / 'REVIEW-NOTES.md').read_text(encoding='utf-8') + '\nr3 increment: only five same-PC goto aliases in MediaStatusManager. Verify exact reversal to r2, all 50 Java/two other host bytes equal, all original strict guards retained, and actual union DEX equal to the preserved r2 assembly.\n', encoding='utf-8', newline='\n')
old['sourceRoot'] = (P / 'candidate/target/java').relative_to(R).as_posix()
old['designInputs'] = [row(P / name) for name in ['DESIGN.md', 'REVIEW-NOTES.md']]
old['baselineReceipts'].extend(row(A / name) for name in ['SOURCE-SEAL.json', 'candidate-generation-z0wtaw0i/report.json', 'validation/REPORT.json', 'validation/READBACK-MISMATCHES.json', 'READBACK-FAILURE.json', 'READBACK-FAILURE.diff'])
old['designRevision'] = 'r3: five same-PC terminal goto aliases; all r2 Java bytes and other two host files unchanged; prior evidence preserved.'
save(P / 'INPUTS.json', old)
diff = ''.join(difflib.unified_diff(before.decode().splitlines(True), after.decode().splitlines(True),
                fromfile=(A / 'candidate' / host.relative_to(P / 'candidate')).relative_to(R).as_posix(), tofile=host.relative_to(R).as_posix()))
(P / 'R2-TO-R3.diff').write_text(diff, encoding='utf-8', newline='\n')
save(P / 'REVISION-DELTA.json', dict(previousSourceSeal=row(A / 'SOURCE-SEAL.json'), changedHost=row(host),
    beforeSha256=hashlib.sha256(before).hexdigest(), changedHostFiles=1, changedMethods=5,
    sourceFilesUnchanged=50, otherHostFilesUnchanged=2, exactLabelTransformReversalEqual=True,
    opcodeRegisterTryAndActualCfgChanges=0, newAliasesAtSameInstruction=True,
    preservedPriorUnionDex=row(A / 'validation/candidate-host.dex'), diff=row(P / 'R2-TO-R3.diff'),
    productionWrites=False, unitTestsRun=False, syntheticEvents=False))
(P / 'REVISION.md').write_text('# r3 encoding revision\n' + suffix + '\nThe r2 generation and failed strict validation remain untouched. Source acceptance applies only after independent r3 increment review; root owns production integration.\n', encoding='utf-8', newline='\n')
print(json.dumps(dict(inputsSha256=sha(P / 'INPUTS.json'), changedHostSha256=sha(host), diffSha256=sha(P / 'R2-TO-R3.diff'), priorUnionDexSha256=sha(A / 'validation/candidate-host.dex'))))
