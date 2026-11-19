# Spec review: frozen candidate round 2

Decision: accept the exact r2 sources and reviewed pre-generation integration tools for static integration. P1=0, P2=0, P3=0. Source acceptance is separate from the later production-generated reception, full APK/AEP packaging, and runtime acceptance.

Candidate manifest: 3741 bytes, SHA-256 `0ce48b58cc4e9c99f016cea5583b87b78382f1974240fb004b24e324b7213558`.

| Candidate source | SHA-256 |
|---|---|
| ExternalLyrics.java | cfd450e1801450dbf0ab281f3b8c4fe66839a87ccc42b60e1fdf1539267d4e85 |
| NetaSessionLyrics.java | 5ca67979596dea58aa5b15714a743c60e06a862ee7cb7ec7aaec5fcbd2fff737 |
| sources/BrowserSession.java | 275d1523c36cc13c9a3baeafb3b56d5b7930289ea8abb3cc409e982a28bafa84 |
| sources/SourceCapabilities.java | 228f38a7154b2834f39c4c91afd6884a587a74d98a7a2260256c1e5635b7eb9e |

## First-round findings closed

The r1 rejection and all exact inputs remain in ../round1. The r2 diff changes only ExternalLyrics among the four candidate Java files.

- SPEC-R1-01, P2: projectionOnly now requires current Identity, immediately previous Identity, or a matching sourceBase marker as well as changed+sameBase. A package with no such projection lineage retains the baseline artist-change acknowledgement and retry reset. Losing a valid Identity still counts as a projection/raw roundtrip, preserving the intended command/budget behavior.
- SPEC-R1-02, P2: the public metadata projection entry now contains the additional token/Binding validity read, clears projection on failure, and returns raw. The existing BrowserSession valid gate is unchanged. This is the optional projection seam correction accepted by root; no broad publication catch or authority relaxation was added.
- SPEC-R1-03, P3: current root PLAN explicitly lists all four approved sources and documents the artist/document lifetime split. The old contradictory plan remains captured with r1.

The selected additional memo fence is present: true base change or replay clears projectedRaw/projectedMetadata. Generic cancel remains limited to Request/frame retirement plus inspection cleanup so a seek wait with otherwise equal raw+identity does not manufacture a metadata object change.

## Spec checks

All S01-S19 checks in ../CHECKLIST.md pass for these fixed sources. The strict package/Long/String/state/full-ID/bounded-artist checks and observed double extras/artist-restored metadata fence admit Identity independently. Document additionally requires ready, actual bounded String LRC, equal observations and acceptance by the existing parser. Bad LRC affects document admission only; the parser itself is unchanged and may ignore invalid or untimed lines.

Identity grants no playback authority. Invalid playback and awaitCommand clear native Request/frame and parse memo; a fresh strictly validated identity may still restore artist. Header failure clears projection. Source disappearance also immediately clears inspection even when raw ARTIST equals the prior original artist and Song.changed is false. A new acceptance gets a new local Track epoch; observed A-to-B-to-A retires A, while unobserved ABA remains explicitly unproven.

BrowserSession keeps its raw metadata and delegate input. Only current output receives a Builder(raw) ARTIST copy matching the current base and identity. Repeated equal publication uses the same object. Extras payload is ignored; its entry passes search=false, never recovers controls, and never performs search/retry. Existing metadata/state/timer entries retain their original search budget. Native-document withdrawal after acceptance uses only a bounded sourceBase with empty artist, avoiding a later search from lyric-polluted raw artist. No old artist or LRC is stored in that marker.

Native documents use the existing Request/Track/frame/present route, retire superseded network work, and retain the old asynchronous live gates. One Binding-local payload/song memo covers accepted and rejected parser results. SourceCapabilities has an explicit sessionLyrics seam sharing facts, lyricGeneration and refresh with the unchanged empirical lyrics method. Direct source acceptance records a track rather than a network fetch; displayed status requires the matching frame to have been drawn. No strict protocol, playback clock, permission, control route, Owner/Follower, parser, or production SourceRuntime behavior changed.

## Real isolated generation evidence

Independent verification ran successfully using verify_round2.py, without invoking javac, D8, a unit test, a synthetic event, a full build, Git, network, or a device. It checked 31 frozen/current input pairs, all four manifest sources, all 49 actual generation sources and compiled source copies, all 211 class files, all 211 generated raw-smali files, the DEX hash, nine real-tool hashes, five original generator-script hashes, individual owner/member inventories, and all 18 real command logs.

The author generation report is `.work/neta-source-static-20261119/candidate-generation-r2-2e3yexgs/report.json`, SHA `d429cf896137ab711a8be88350a274bd44b84a3f27652e7cac5da89d8d71b839`. Its nine actual commands all exited zero: Java/javac/D8 version checks, compile-stubs, compile-features, javap-features, D8, compile-driver, and disassemble-classes. There are 211 output classes, 14 changed including two new classes, 12 changed existing classes, and 197 byte-identical classes. Unresolved classes and static errors are empty; inputsUnchanged=true, stubInDex=false and installed=false.

The candidate generation adapter is reproduced exactly from the pinned production template using its declared bindings. Only import/source/work locations and equivalent relative class argv paths change. No assertions change and no install argument is used. The previous Windows long-argv failure is retained separately; the successful r2 command includes the full class closure. The candidate-only validation adapter explicitly requires installed=false while the original production validation template keeps installed=true. Actual host/SDK/API28 production-generated acceptance is a later, separately pinned reception; this source result does not claim it has completed.

The independent generated delta is retained as GENERATED-DELTA.diff. Each of the 14 changed owners is recorded, including the two new helper classes. Existing worker anonymous classes have debug-line changes; BrowserSession anonymous classes include the callback addition or corresponding synthetic-accessor rebinding. The four approved source bodies and full compilation closure establish the behavior mapping; no whole package or class family is accepted merely by name.

## Root integration tool review

The captured prepare_integration.py is evidence-only and fences the exact HEAD, empty staged set, full 14734 baseline inputs, three unrelated preserved files, 250 cumulative changes, 14 historical protected entries, 48 sources and 209 generated classes.

apply_candidate.py verifies the exact four-file candidate manifest, both accepted review result files, empty findings and zero priorities, manifest/source/self input pins, the exact full 14734 production input map and preservation bytes before mutation. Existing production files must equal the fixed baseline bytes; the script rebuilds the reviewed delta over that exact original and requires equality to the candidate. It stages all pending source results only after validation, preserves existing originals, requires the helper absent, and installs those four exact files. It cannot silently overwrite an unreviewed edit.

The latest generate.py additionally checks the full expected 14735 inventory after overlaying the four sources, all three preservation files, source/review/manifest/release-plan/generator pins, and retained one-shot execution/log evidence. It invokes the original generator with --install and requires its report to pass with installed=true. It neither approves the release nor edits release-plan.

validate_production.py pins the actual production generation execution and the original validation template, substitutes exactly the generation report path/hash pair, and preserves every other assertion, including installed=true, actual-host/SDK checks and strict API28 readback. These scripts were reviewed, not executed by this reviewer. Post-generation inspection/finalization tools and actual production output require their separate GENERATED-RECEPTION and are outside this source decision.

All exact reviewed tool and source inputs are pinned in RESULT.json. Runtime, full APK/AEP, installation and release approval remain unverified. The reviewer wrote only the Spec review directory.
