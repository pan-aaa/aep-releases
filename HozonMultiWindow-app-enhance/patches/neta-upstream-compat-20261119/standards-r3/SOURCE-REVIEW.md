# Independent standards/source review, revision 3

2026-11-19. **Accepted: P1=0, P2=0, P3=0.** This receipt covers the fixed source candidate and static integration driver. Actual generated-artifact reception and formal production reception have separate receipts. It does not certify runtime performance or device behavior.

Production HEAD: `596b4ec1a9f8df217f050b14a39d6e97d23219b5`. Fixed official upstream commit: `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`. SOURCE-SEAL SHA-256: `3f085b21777358d228f23c3a8844a02d4021f47e2716aac5f9f7c60ceadc9026`.

| Candidate source | SHA-256 |
| --- | --- |
| NetaSessionLyrics.java | `ee5d4708cf2060b86b7d61c164a40dfb4dde4efccab60d43b669d19befb7551f` |
| ExternalLyrics.java | `9f0f4a53d0da2a1d300a8419d257fd32dc47d7b2cde4524f323c77b116deb589` |

## Scope and independent evidence

Read the complete production-to-r3 diff, r2-to-r3 diff, full helper, DESIGN, REVISION, REVISION-DELTA and all 305 lines of the root integration driver. All 49 production sources, 10 watched inputs and 49 candidate source bytes/lengths independently match the seals. All 49 r2 candidate sources were independently compared: exactly NetaSessionLyrics changes from r2, while ExternalLyrics and the other 47 remain identical. Exactly two files change from production. Both unified diffs were independently reconstructed and are byte-identical to the supplied diff files. Seven upstream files were checked against both raw SHA-256/length and Git blob SHA-1 in the fixed snapshot receipt.

The full 14,737-file production inventory was independently reconstructed before this review and exactly matched PRODUCTION-BASELINE.json, SHA-256 `167d1c307434b15ffbd3c30c99004b291a6aed60ab056e25ff46c65182f7d9d8`. The requested upstream desktop integration document remains absent. The contract basis remains README and the actual exporter, not invented documentation or upstream fuzzy acquisition behavior. Upstream README advertises 0.0.14; this is not evidence that 0.0.14 is installed on a device.

SOURCE-INPUT-PINS.json fixes the complete source closure, watched inputs, prior revision sources, source receipts, selected upstream files/provenance, baseline and integration driver/templates. The reviewer performed only read-only source/artifact inspection, hashing, parsing and diff reconstruction plus writes in standards-r3. No candidate/upstream script, test, synthetic event, generation, build, device operation or production/metadata/Git/shared-log mutation was performed.

## Resolved main-thread findings and full new-tag cost

R1's source acceptance was withdrawn for repeated version Pattern compilation; r2's acceptance was withdrawn for nested artist split/normalization. Both preserved addenda remain valid evidence about those older revisions. R3 addresses both without changing the acceptance policy.

NetaSessionLyrics.java:14-15 holds both regexes as static Patterns. The artist separator is character-for-character the same expression used by r2 String.split, with the same default zero split limit. Case-insensitive English feat/ft/featuring/with, punctuation separators, leading/empty parts and discarded trailing empty parts retain the former Pattern split semantics.

At lines 79-82, expected whole title and artist normalization occurs once per document, expected artist parts begin unset, and the expected version mask is computed once. Each explicit ti normalizes its bounded actual string once (99) and computes its version mask once (100). versions/versionWord (149-170) retain r2's direct indexOf/ASCII-adjacent-letter predicate, token array, bit assignments, Chinese substring behavior and Locale.ROOT lowercasing; no per-tag Pattern compilation occurs.

Each explicit ar first normalizes its actual whole string once and retains the whole-string empty/containment compatibility short circuit (103). Only an incompatible whole pair enters component matching: expected parts are split and normalized lazily once for the document (104), actual parts once for that tag (105,123-126). Each token is normalized once. The nested loop (130-138) skips empty normalized values and performs only bidirectional contains checks; it does not split, compile regexes, lowercase or allocate normalized token strings. This has the same existential predicate as r2's nonempty shared-singer comparison. Unknown/empty whole artist remains compatible before splitting, so the optimization does not make artist mandatory.

The remainder of agrees was reviewed as well: scanning advances across the existing at-most-65536-character body; substring/key/value work is linear in scanned input with constant traversals; relevant nonempty values pass the unchanged 512-character bound before matching. The fixed small LENGTH expression has only bounded digit quantifiers and is not recompiled. Duplicate tags remain checked, and the first contradiction returns immediately. No per-pair normalization or per-tag regex compilation remains. This is static cost/control-flow analysis, not a benchmark; no claim of a measured frame-time bound is made.

## Contract, lifecycle and gates

Optional original ARTIST remains independently qualified at NetaSessionLyrics.java:40-56. Package, Long VERSION=1, complete bounded exact same-session MEDIA_ID and known state remain mandatory. Missing, empty, malformed or oversized artist becomes unknown without discarding a same-ID ready document. Projection requires known original artist (32,68-72). The double-read fence requires equal mandatory header and independently clears unequal artist/body (60-65); it fences observable differences rather than providing atomic source publication.

agrees (76-116) checks every supported explicit ti/ar/length header before parsing. Missing/empty tags remain accepted. Clear normalized title/artist contradictions, explicitly different recognized version masks or parseable source lengths beyond max(15000ms,10% duration) reject only the document. Known artist projection survives document rejection. Source consistency policy remains separate from the unchanged strict 8000ms empirical gate. Existing body/timed-line limits remain 65536 characters, 1024 rows and 1024 characters per timed line.

ExternalLyrics remains byte-identical to the previously audited r1/r2 caller. Neta search identity uses only the fenced original artist or empty string (177-178). Unknown artist or absent/invalid header retires empirical work (225-227); it cannot inherit a raw notification lyric as singer. A same-ID ready document is consumable with unknown artist (214-220). Original-artist projection is independent of body validity (141-150,207-214); BrowserSession keeps its raw metadata separately and publishes the copied projection only to the sink.

The fixed first-loading grace is created once per ID/title/album/duration base at 191-194, is unaffected by repeated extras/artist changes, and resets for base change or observed replay. Passive extras keep the existing queued timer, do not start search/retry and cannot continually postpone observation (161,257-262). The retained policy is a 2000ms eligibility boundary followed by the next existing active observation, with the existing one-second polling remainder and dispatch latency; it does not guarantee a request within two seconds. Qualified current header/artist may reach existing-budget fallback after source withdrawal/rejected body. Ready return retires the old request and creates a new local epoch (215-220,263-269); close and completion liveness checks retain frame/work retirement (339-346,386-390).

Package/user/UID/signer/token/selection checks, playback/clock bounds, command confirmation, lease/frame lifetime, two-retry budget, original empirical title/artist/album/duration disambiguation and other package behavior remain intact. No upstream fuzzy scorer, provider, transport, cache, new class or expanded parser limit is introduced.

## Root integration driver

integrate.py is statically accepted at the exact hash in SOURCE-INPUT-PINS.json. apply requires the fixed HEAD, complete 14,737-file baseline, no staged files, both axes' accepted SOURCE and GENERATED receipts and fresh input pins before copying exactly the two sealed sources. Candidate generation is bound through the actual VERIFICATION artifact entry for candidate-generation-wyhy_p7b/report.json and the reviewers' generated pins. generate permits one execution of the pinned previous relative-argv adapter after the full expected beforeimage check; --install means writing generated smali to production, not an APK/device operation. inspect requires all 49 source and 211 generated class bytes to equal the isolated candidate, unchanged class owner set and semantic changes confined to the two declared families. It extracts the current strict canonical comparison rather than broadening it. finalize requires actual SDK/host ABI and strict API28 readback evidence, both axes' independently pinned formal production receptions and the preserved production inventory before changing only release-plan allowedChanges/featureGeneration. Versions, reviewed=false, 252 cumulative allowed changes, 14 protected historical hosts and three unrelated preserved files remain asserted.

This source receipt is insufficient by itself to authorize application: root's dual-axis SOURCE plus actual GENERATED reception gates must pass first. Actual formal production outputs will be received separately after root runs the already authorized integration.
