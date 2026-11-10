# OEM SurfaceView position callback — checkpoint

Date: 2026-11-10, Asia/Shanghai.

Objective: find an already materialized, actual OEM `android.view.SurfaceView$1.positionChanged(JIIII)V` and `positionLost(J)V` body in existing local framework evidence, authenticate its provenance, and determine what the available evidence can establish about Rect input and cleanup reachability.

Write boundary: this directory only. Original framework files, all prior candidates, production, V217, metadata, and seals are read-only. No devices, network, Git, unit tests, full packaging, new chats, or agents. Python is exclusively `E:/WorkBuddy/resources/vendor/python/python.exe -X utf8 -B`.

Initial findings:

- Existing `StaticDexSeams` commands requested exactly `^Landroid/view/SurfaceView;$`; they did not request the inner listener.
- `methods.tsv` records both target methods and `hasCode=true`. This is an old reader observation, not a saved body or a dataflow proof.
- The strict reader rejects all four collected framework DEX members on embedded SHA1. No reader will be modified and no permissive extraction will be run to bypass that result.
- Source archive SHA256 is `30a861610bd63e3a38335a5be7e04d0ae12e0169059b31af68a19a7c5078516b` (30,458,335 bytes).

Remaining work: finish explicitly scoped filename searches, bind ZIP members to existing extracted DEX files and receipts, inspect existing reader code/bytecode without parsing target methods, record the strict integrity blocker, and seal a bounded report with source verification. The absence conclusion must be limited to the searched local material.

An urgent observer-review finding takes priority after preserving this checkpoint. The previously sealed observer candidate and B r2 remain untouched.

## Interrupted for urgent SRPOS-SPEC-001 repair

Mainline delegated the accepted observer P2 on 2026-11-10. This task is checkpointed, incomplete, and must resume after the independent r2 handoff.

- `collect_evidence.py` actually completed exit 0: 53 source-pin rows, 18 filename hits, 4 DEX members, 4 strict SHA1 failures, zero target methods parsed.
- Fresh archive/DEX binding, original-reader rejection tracebacks and host reader javap output are saved under `evidence/`; original sources were not changed.
- The initial incomplete `framework.jar` is 17,823,616 bytes and is not a readable ZIP. The complete retry and frozen copy match the original recorded vehicle SHA256.
- Both old drivers use the same dexlib three-argument constructor. Its bytecode passes `false` into the five-argument constructor's header-verification flag. The inspected path contains no SHA1/Adler32 recalculation. Existing independent readback therefore does not constitute an independent strict-integrity algorithm.
- The preliminary mainline message said 15 outer copies; the machine inventory must be used to settle the exact count before final delivery (18 total includes JAR entries).
- `search_exports.py` was started as exec session 78486. Its result must be collected if still pending. It performs a text identity search only, with this output directory excluded; no target parser is run.
- Urgent-repair switch: the broad supplemental text search was cancelled by stopping only its own `rg.exe` child (PID 34424). Session 78486 then exited 1 at its return-code assertion. There is no completed supplemental text-search result; do not claim that search passed or infer body absence from it. Narrow filename inventory and integrity/binding evidence remain valid. Resume with a narrower scoped export search if needed.
- No final callback report, final source audit, or seal has been produced. Source pins may contain duplicate rows by intentional source-role reuse. Do not describe this task as completed or SR as recovered.

Next active write directory: `patches/sr-position-observer-candidate-20261110-r2/` only for the observer repair. Original observer seal `34161ba0a45cb61d910d9f30739fdfd2257531bf6f20d4443d9b634ada47c922` and failed review remain read-only.

## Resumed outcome and correction

The urgent observer r2 was sealed separately as `89874752c40ea956f61d54ca9a0261220d6fbe37b777d382efcf7b9655dece42` and handed to mainline; its directory is no longer edited.

The smaller scoped text search actually completed exit0 (14 files/92 hits) and found the existing `analysis/encodedviews-r2/framework-format-byte-refs.json/.txt`, which already contains the target callback instructions and code_item offsets. The initial no-body conclusion was incomplete and is superseded. This does not alter any prior sealed report.

`bind_existing_callbacks.py` completed exit0 and bound the existing constructor/callback code_item headers and every recorded raw instruction word/hash/range to the unchanged original JAR member. It never ran StructuralDex, discovered new definitions, decoded encoded Views, rewrote signatures or bypassed the strict reader. The legacy structural export remains explicitly outside strict SHA1 acceptance. Exact conclusions and the unverified exception-handler boundary are in REPORT.md.

Actual filename inventory is 14 identical outer smali files and 4 archives (18 files total); the earlier mainline message's provisional 15 outer-copy count is corrected. Broad cancelled search is still a recorded failure, not a completed search.
