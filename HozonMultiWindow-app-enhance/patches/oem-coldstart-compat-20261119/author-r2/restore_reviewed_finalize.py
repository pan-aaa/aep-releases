from pathlib import Path
import hashlib, json
P = Path(__file__).resolve().parent
R = P.parents[2]
def digest(raw): return hashlib.sha256(raw).hexdigest()
target = P / 'finalize_verification.py'
current = target.read_bytes()
assert digest(current) == 'db687d5226b01b62139988d0a945e38a1c3e1dd2c47d801706a06a374ac8dac3'
before = b"sys.path[:0] = [str(R / 'scripts'), str(R / 'patches/selected-observation-lifecycle-candidate-20261112-r2/support')]"
after = b"sys.path.insert(0, str(R / 'scripts'))"
assert current.count(before) == 1
spec = current.replace(before, after)
assert digest(spec) == '1478447a506136db8d18ee2a6639abc062ed9d1df909a81ed278d7a2c084efd1'
standards = (P.parent / 'author/finalize_verification.py').read_bytes()
assert digest(standards) == '8607170698f301693fb0f15f58c1aee8e99900b19e50e8bbe202ab3b1ae1df7e'
history = P / 'history/finalizer-drift-20261120'
assert not history.exists()
history.mkdir(parents=True)
rows = []
for name, raw in [('post-review-import-fix.py', current), ('spec-pinned.py', spec), ('standards-pinned.py', standards)]:
    path = history / name
    path.write_bytes(raw)
    rows.append(dict(path=path.relative_to(R).as_posix(), sha256=digest(raw), bytes=len(raw)))
target.write_bytes(spec)
assert digest(target.read_bytes()) == digest(spec)
receipt = dict(reason='Author changed the unexecuted finalizer while independent reviewers captured different tool snapshots. The last change added the same support import path used by the actual validator after a diagnostic import failed. Business source/host bytes and actual generation/validation drivers did not change.',
    sourceAndHostSealUnchanged='58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96',
    versions=rows, restoredPath=target.relative_to(R).as_posix(), restoredSha256=digest(spec),
    restoration='Restored exact latest Spec-pinned bytes. Standards had pinned the earlier original version; both distinct snapshots are preserved and no claim is made that both pin sets match one path.',
    finalizerExecuted=False, reviewPinsModified=False, productionWrites=False,
    subsequentRevision='author-r3 uses its own complete tool closure and records this drift history.')
(history / 'RESTORATION.json').write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps(dict(restoredSha256=digest(spec), receiptSha256=digest((history / 'RESTORATION.json').read_bytes()))))
