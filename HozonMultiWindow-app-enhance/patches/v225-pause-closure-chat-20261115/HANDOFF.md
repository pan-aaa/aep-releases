# Pause diagnostic candidate for independent review

2026-11-15. Status: bounded diagnostic candidate, not accepted or production-applied. Baseline assignment HEAD `bd8b81a8cb022682099614eaf35b9a4fbb418585`. No new business root cause confirmed; V225 and real-car pause behavior remain unverified/open.

Six production-path deltas are under `candidate/project/`, with exact before/after SHA256 in `CHANGES.json`, four original images under `before/`, and six `DIFF-*.txt` files:

| Production path suffix | Change |
| --- | --- |
| media/HistoricalLyricProvider.java | Original observe rejection leaves in identical order; stale-sample retirement prerequisites get fixed phase/cause. |
| media/McLyricEngine.java | Original 31 retirement leaves in identical order, 17 first-failure groups; old 39 filtering and mutation tail remain exact. |
| media/OfflineMusicDiagnostics.java | New stage58/v10, bounded original writer and only phase/cause on a copied Trace. Trace capture catches its own diagnostic errors. |
| media/PauseBoundaryDiagnostics.java | New fixed numeric validation/serialization; no source reads. |
| scripts/offline_music_export.py | Route identifiable v10 to dedicated exporter and append its output. |
| scripts/pause_boundary_export.py | New strict envelope/domain parser, existing bounded input/expansion rules, pause_boundary.json. |

Java prefix is `target/java/com/hozonauto/netahome/dockcard/`. Full semantics and enum table are in `SCHEMA.md`. `flow` and `request` permit legal zero values; cached Runs need not create a request. `count` remains the original cumulative source/stage/reason slot and includes all phase/cause combinations and suppressed events. It never means the number of occurrences of the current cause. Internal phase/cause fingerprint is confined to stage58's copied Trace; old sameTrace, failure/retention methods and legacy writer body when pause=null are exact. Shared queue/I/O/event budgets mean additional diagnostic load can affect runtime loss counters/admission; old-output compatibility is not a zero-overhead runtime claim.

New validation receipts:

| Check | Actual result |
| --- | --- |
| Isolated original feature generator | 48 sources → 209 classes; nine commands exit0; inputs unchanged, stubInDex=false, candidate-only install. |
| Actual SDK/host ABI + API28 strict readback | 11,312 host + 6,270 SDK definitions, zero ABI/unresolved errors, 209 selected classes, five commands exit0, strict equality; actual target unchanged. |
| Real old-log export compatibility | Two retained windows, four runs exit0, 38 old files byte equal; v10 rows0/rejections0, no synthetic rows. |
| Lexical source contract | 31 retirement and 13 observe leaves equal/in-order; old39 tail and writer methods bound; all178 production inputs unchanged. |
| Static audit | 35 inputs, 24 unique anchors, 45 mutation sites, 24 host calls; investigator18-input receipt (418572 bytes) unchanged. |

The first generator attempt failed only at Windows command length after successful javac. `generate.py` preserves the generator and predicates and substitutes equivalent relative arguments for paths below its command cwd. `GENERATION-ARGUMENTS.json` records both argv forms; `ATTEMPTS.md` and the failed report preserve this limitation. `VALIDATION-DRIVER.json` records the five path-only adaptations of the existing strict validator and unchanged assertion count.

`GENERATED-DELTAS.json` maps all 19 raw smali differences against actual production paths: 13 differ only under permitted strict canonical normalization; six have canonical changes (`HistoricalLyricProvider$Run`, `McLyricEngine`, `OfflineMusicDiagnostics$2`, `OfflineMusicDiagnostics`, and new `OfflineMusicDiagnostics$PauseState`/`PauseBoundaryDiagnostics`). Original/new images and diffs are frozen under `generated-before/`, `generated-after/`, `generated-diffs/`. These are review artifacts, not production installation instructions. The selected union dex SHA256 is `f19808b63f10b1df95fe2b799a2766fb2058099534aeb9976c63e51cda35a42f`.

No device access/retries, install/restart/playback controls, synthetic media/vehicle events, unit tests, full APK/AEP build, private cache, network endpoint, commit or production write occurred. Raw real-log export outputs stay only in ignored `.work/v225-pause-closure-chat-20261115/export-validation/`. Mainline owns independent review/integration; the designated full builder remains unchanged. A passing static candidate cannot close the pause incident or prove a v10 runtime row. The next real recurrence should follow `NEXT-EVIDENCE.md`.
