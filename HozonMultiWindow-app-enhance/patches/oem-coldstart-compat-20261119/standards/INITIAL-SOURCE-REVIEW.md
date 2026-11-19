# C03 source standards review — initial sealed source

Source acceptance: **withheld**. Outstanding findings: **P1 0 / P2 1 / P3 0**. This review fixes SOURCE-SEAL `67e4aedc51982ad4936c1a7a254f1d3ec5f0039e07178d9ee9d8cfbb0c68f4f0` and INPUTS `6a1c3568f053afeacedda0dd0f060adf618dfa987fc0c15bc45a72f0186557ac`. A successful mechanical source audit does not accept the behavioral issue below.

## P2 — retain the inherited BT default before the first connection query

Location: `author/candidate/target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali:2356`, `syncConnectedState(GlobalPlan)`.

On a real reconnect after `mBtConnectState` was 1, if the first `getMediaSourceState(1,0)` throws, this worker exits without writing the field. The original connection lambda reset the field to 0 before that query (production lines 2173–2189). The candidate consequently retains the preceding connection's 1. This changes real consumers: `controlMediaPlay` reads the field and returns for BT state 0, while state 1 can continue into its control worker (production lines 1651–1704); `DockCardMediaHolder` also chooses empty/player views using `getBtConnectState` (1434 and 2946). This is a concrete inherited failure-path regression, beyond the approved passive projection/snapshot change.

Restore the connection's default BT 0 through the exact current-connection main-thread boundary before queuing the first read. It need not emit a UI event. Keep successful-result normalization and all later connection gates. Re-review the separately sealed revision; this initial source has no acceptance.

## Configuration binding correction

The initial candidate configuration `ce99ea139b5bfd3e5d1e1a580d2c2752d2a134c463d00ee507c936049b96de14` and binding `c96482b587b8ed8836fd2144e1a65c653a173dee00cbeb1f19d470f4f99c1400` were not accepted as an exact-byte binding: four JSON values changed, but the writer also converted production CRLF to LF. Its `allOtherBytesRetained=true` statement was false. Those files remain unchanged as superseded evidence.

The separate `author/configuration-r2` binding `a348c45f231431fde7c083d9029d11e6deaf9c5f9ff9cd9dd77845dc83da5252` passes independent raw reconstruction for this source seal. Its candidate configuration `3d1e5909d71cbdfb51290b0c6344aa26c7bd21f7ccf354b28dd784f489961dc3` differs only at `compileOnlyStubs[6].hostSha256` and `preservedHostClasses[38/39/44].sha256`. All 31,143 bytes outside those four SHA replacements, including 523 CRLFs, are retained. No stub bytes, method/field lists or generation guard changes are accepted. This configuration acceptance is tied to the initial host hashes and must be rebound if a later source changes a host.

## Source and host inspection

The reviewer independently hashed all declared inputs, matched the exact 49 non-logger production Java source closure, 50 candidate Java sources and 3 candidate hosts, and reconstructed the complete declared five-file diff byte for byte. The two separately generated logger Java files are excluded by the unchanged generator's explicit source exclusion and were pinned separately. The candidate target contains exactly the declared 53 source/host files.

The complete new module, every SourceRuntime hunk and every host hunk were reviewed with their lifecycle, directory, selection, callback and UI consumers. After only CRLF/LF normalization, the hosts preserve 83 original method bodies, change six, add five and delete none. Their field declarations remain unchanged. Static operand inspection of the 11 changed/added host methods covered 297 instructions and 92 invokes; no frame, invoke-slot, boolean-opcode or move-result issue was found. This is bounded syntax inspection, not complete dataflow or ART verification.

The fixed actual-host reflection receipt was independently matched to parsed declarations: singleton, private executor, new typed workers, live connection fields, current-source field, final callback, MediaManager's volatile Integer projection and the original callback descriptor. Actual AIDL, callback, manager, helper, holder and all five UI wrapper definitions are pinned. The previous unaccepted global/OEM draft remains fixed by its history seal and all 59 listed files.

Outside the finding, the source has a coherent narrow boundary: direct joined/available OEM projection in both restore branches; origin attached to key and selection epoch; immutable source/setter authorization; main-only directory/lease evaluation; volatile revocation before actual replacement/disconnect/death/unbind and card teardown; pre-call/post-result worker checks; exact main delivery gates; and independent global reads with current attached-lease UI delivery. The unchanged callback dispatch, selected-source metadata and holder gates remain in place. Already-started Binder calls remain the documented cancellation boundary.

## Evidence and limits

- `INITIAL-SOURCE-STRUCTURE.json`: `3286d1272f95a679b45ef3cda9e307f4b4f078e314735211b8ee141d230b6afb`.
- `INITIAL-SOURCE-INPUT-PINS.json`: `ee4f4be60fe89fa1c56ca1d5525ab37b6bae830b04a4c54b6a0685363eba7101`, 216 unique input pins.
- `audit_source.py` executed only independent hashing, diff reconstruction and pure parser definitions extracted by AST. No candidate/upstream script was executed.

The review script's earlier attempts corrected two reviewer assumptions (logger sources outside the feature closure; host line-ending normalization) and then detected the configuration raw-byte defect. The final mechanical pass used the separately preserved configuration-r2 and exited 0. Those mechanical passes do not clear P2.

No tests, synthetic events, generation, build, assembly/readback, device operations or application execution were performed by this reviewer. Actual generated-plus-three-host SDK/ABI resolution, strict API28 locals readback, natural startup ordering and playback acceptance remain outside this source receipt.
