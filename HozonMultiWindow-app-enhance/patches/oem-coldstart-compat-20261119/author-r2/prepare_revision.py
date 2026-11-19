from pathlib import Path
import difflib, hashlib, json, shutil

P = Path(__file__).resolve().parent
R = P.parents[2]
A = P.parent / 'author'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def row(p): return dict(path=p.relative_to(R).as_posix(), sha256=sha(p), bytes=p.stat().st_size)
def save(p, value):
    assert not p.exists()
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

assert sha(A / 'SOURCE-SEAL.json') == '67e4aedc51982ad4936c1a7a254f1d3ec5f0039e07178d9ee9d8cfbb0c68f4f0'
assert not (P / 'candidate').exists() and not (P / 'INPUTS.json').exists()
old = json.loads((A / 'INPUTS.json').read_bytes())
seal = json.loads((A / 'SOURCE-SEAL.json').read_bytes())
assert all(sha(R / x['path']) == x['sha256'] for key in ['sourceInputs', 'hostInputs', 'watchedFiles', 'baselineReceipts', 'designInputs'] for x in old[key])
assert all(sha(R / x['path']) == x['sha256'] for x in seal['sourceClosure'] + seal['hostClosure'])
for item in seal['sourceClosure'] + seal['hostClosure']:
    src = R / item['path']
    dst = P / 'candidate' / src.relative_to(A / 'candidate')
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dst)

java = P / 'candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery.java'
before = java.read_bytes()
needle = b'            try { queue(captured.manager.get(), new GlobalPlan(captured)); }\n'
replacement = b'''            try {
                if (!liveConnection(captured)) return;
                Object owner = captured.manager.get();
                // Preserve the original BT failure default before the first read-only query.
                SourceDirectory.set(owner, "mBtConnectState", Integer.valueOf(0));
                queue(owner, new GlobalPlan(captured));
            }
'''
assert before.count(needle) == 1
after = before.replace(needle, replacement)
java.write_bytes(after)

for name in ['prepare_generation.py', 'prepare_validation.py', 'seal_candidate.py', 'verify_reflection.py', 'finalize_verification.py']:
    shutil.copyfile(A / name, P / name)
design_suffix = '''
## r2: retain the original BT query failure default

The real original connection worker sets mBtConnectState to 0 before its first Bluetooth query. This is observable when that query throws: controlMediaPlay(1) stops only when the value is 0, and the holder also uses 0/1 for its disconnected/panel decisions. The first candidate omitted this default and could retain the constructor's 20 or an earlier connection's 1.

In r2, acceptConnection runs on main, validates the exact live generation, singleton, common interface and binder, writes only mBtConnectState=0, and then queues that connection's GlobalPlan. No extra UI event is emitted. The worker therefore starts its first query only after the reset, while its existing generation checks still reject revoked connections and successful results retain the existing state delivery path. All three host files and all other source bytes are identical to r1.
'''
(P / 'DESIGN.md').write_text((A / 'DESIGN.md').read_text(encoding='utf-8') + design_suffix, encoding='utf-8', newline='\n')
(P / 'REVIEW-NOTES.md').write_text((A / 'REVIEW-NOTES.md').read_text(encoding='utf-8') + '\nThe r2 increment must independently verify main/liveConnection gate → BT default 0 → queue GlobalPlan ordering, no default-reset UI event, and exact equality of all other source and host files. The earlier source seal and both earlier configuration artifacts remain untouched.\n', encoding='utf-8', newline='\n')
old['sourceRoot'] = (P / 'candidate/target/java').relative_to(R).as_posix()
old['designInputs'] = [row(P / name) for name in ['DESIGN.md', 'REVIEW-NOTES.md']]
old['baselineReceipts'].append(row(A / 'SOURCE-SEAL.json'))
old['designRevision'] = 'r2: preserve original BT failure default on main before first GlobalPlan query; all earlier source/config evidence untouched.'
save(P / 'INPUTS.json', old)
diff = ''.join(difflib.unified_diff(before.decode().splitlines(True), after.decode().splitlines(True),
                fromfile=(A / 'candidate' / java.relative_to(P / 'candidate')).relative_to(R).as_posix(),
                tofile=java.relative_to(R).as_posix()))
(P / 'R1-TO-R2.diff').write_text(diff, encoding='utf-8', newline='\n')
save(P / 'REVISION-DELTA.json', dict(previousSourceSeal=row(A / 'SOURCE-SEAL.json'),
    changedSource=row(java), beforeSha256=hashlib.sha256(before).hexdigest(), changedSourceFiles=1,
    hostFilesUnchanged=True, otherSourceFilesUnchanged=True, diff=row(P / 'R1-TO-R2.diff'),
    productionWrites=False, generationStartedForR1=False, unitTestsRun=False, syntheticEvents=False))
(P / 'REVISION.md').write_text('''# r2 source revision

The first candidate omitted the original Bluetooth failure default: original MediaStatusManager.smali:2173 sets mBtConnectState to 0 before getMediaSourceState(1,0). The constructor sets it to 20 at line 109. controlMediaPlay(1), lines 1651–1698, returns only for 0; nonzero reaches the control worker at 1702. DockCardMediaHolder.smali:1434 and :2946 also distinguish 0/1. An exception before the first success can therefore preserve stale control eligibility.

The only r1→r2 implementation change resets that real field on main after the exact liveConnection gate and before queueing GlobalPlan. It emits no UI event and does not change any host worker or OEM plan. Source recovery, setter authorization, revocation, global queries and successful result delivery keep the reviewed r1 behavior.

No r1 generation was started. All r1 source, source seal and both configuration versions remain at their original paths. The fixed CRLF-preserving configuration will be rebound separately to the r2 source seal; it retains exactly the same candidate host hashes. Verification uses actual fixed-tool generation and SDK/host/API28 static evidence; no unit, synthetic-event, full-APK, device or runtime claim is introduced.
''', encoding='utf-8', newline='\n')
print(json.dumps(dict(inputsSha256=sha(P / 'INPUTS.json'), changedSourceSha256=sha(java), diffSha256=sha(P / 'R1-TO-R2.diff'))))
