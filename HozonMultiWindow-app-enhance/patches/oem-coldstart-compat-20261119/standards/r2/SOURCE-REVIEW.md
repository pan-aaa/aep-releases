# C03 r2 source standards review

**Accepted for static source review: P1 0 / P2 0 / P3 0.** This receipt accepts SOURCE-SEAL `58c7ae9d996578b23a0b1e55716093da0bcc0adb058a16c14b252da2453f9c96`, INPUTS `68c9b48c5c3df65abca6623b916bd444776280392a59435023a851f1e3b1c5f4`, and the exact four-value configuration binding `d35abc17878dbebd4c434852b7aab405fedd58ce674194bb7369b4feaf82f652`. It does not accept generated output or runtime behavior.

The complete first-source review remains in `standards/INITIAL-SOURCE-REVIEW.md` and `INITIAL-SOURCE-RESULT.json`, accepted=false with P2=1. All 216 initial input pins and the initial receipts were independently rechecked and included in this revision's 295 input pins. Neither the initial rejection nor the superseded configuration bytes were overwritten.

## P2 resolved: inherited BT default

`author-r2/candidate/target/java/com/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery.java:123` enters `acceptConnection` on main. Its initial exact-connection/live check remains at line 125. In the first-global-work branch, line 133 rechecks the actual singleton, common interface, live binder, connection generation and mediaConnected through `liveConnection`; line 136 writes `mBtConnectState=0`; only line 137 queues GlobalPlan. The default write emits no UI event.

The worker cannot reach its first `getMediaSourceState(1,0)` before that synchronous default write. If the query throws, its catch path makes no later field write, so the field retains 0 rather than the constructor's 20 or a preceding connection's 1. This restores the original failure default consumed by `controlMediaPlay` and the holder's empty/player-view branches. Successful results continue through the reviewed connection checks, main field update and attached-lease UI gate. A disconnect/replacement still revokes pending workers and returned deliveries. Already-started Binder work remains the documented cancellation limit.

The independent reconstructed R1-to-R2 diff is exactly `a742593b38425335968dca15a305889abd2238d1affcff8061ea6bf1949d6235`. Only OemConnectionRecovery.java changed, now `324a13ac88b2d5662e0cf7b0f8699ed10536a401e73e5945f06da43709ec7279`; the other 49 candidate Java files and all three hosts are byte-equal to the reviewed initial source. This change clears the initial P2.

## Scope and retained boundaries

Independent hashing and reconstruction again match the exact 49 non-logger production Java inputs, 50 candidate Java sources, three candidate hosts, all declared source changes and the complete candidate diff. The two generator-excluded logger Java sources are pinned separately. Candidate target scope is exactly the declared 53 files. The actual-host reflection receipt `bce0a1e4eced996591f1228aa009b4a7ce8feb6732a0d847eec55e241e7a2c65` independently matches actual declarations, including the private executor, typed workers, connection fields, final callback and direct Integer manager projection.

The initial full review's narrow design remains intact: both restore branches use a joined/available OEM-only direct projection; origin follows key and selection epoch; source and setter authority are captured together; workers consume immutable facts and volatile revocation without reading UI/directory state; actual replacement/disconnect/death/unbind and card teardown revoke before inherited mutation; snapshot delivery repeats exact selection, lease, membership, interface and callback checks on main. Independent global read-only connection synchronization and its current attached-lease UI gate remain separate from OEM recovery eligibility. Original callback, selected-source metadata and holder gates are unchanged.

After only CRLF/LF normalization, the three hosts preserve 83 original method bodies, change six, add five and delete none; fields remain unchanged. Bounded static operand inspection of their 11 changed/added methods covers 297 instructions and 92 invokes without a frame, invocation-slot, boolean-opcode or move-result issue. This inspection does not establish complete dataflow, SDK resolution or ART validity.

Candidate configuration `3d1e5909d71cbdfb51290b0c6344aa26c7bd21f7ccf354b28dd784f489961dc3` is the corrected CRLF-preserving binding, now explicitly attached to this source seal. Independent JSON comparison and raw reconstruction permit only `compileOnlyStubs[6].hostSha256` and `preservedHostClasses[38/39/44].sha256`: 31,143 bytes and 523 CRLFs, with all bytes outside those SHA values retained. Compile-only stub bytes, method/field lists, generator guards and scripts remain unchanged. Root must apply this binding with the corresponding three hosts for formal generation.

## Evidence and limits

- `SOURCE-STRUCTURE.json`: `06f493eff39c297dfa0b1700d59ee095375c84aab1dbf1233b5c3d886b2b6c77`.
- `SOURCE-INPUT-PINS.json`: `bb526235d2e08790fb6f238ffe338c548bb2d21baf56caa9d9463b714e6b7875`, top-level `inputs` array with 295 exact input hashes.
- `audit_source.py`: independent hashes, full diff reconstruction and pure parser extraction only; final execution exited 0. Published revision/preparation/validation-template tools are pinned, without executing them.

This reviewer performed no tests, synthetic events, candidate/upstream execution, generation, build, assembly/readback, device operation or application execution. Actual generated-plus-three-host SDK/ABI resolution, strict API28 locals readback, natural ordering/race behavior and playback acceptance require their separate receipts. Source acceptance authorizes no runtime or playback claim.
