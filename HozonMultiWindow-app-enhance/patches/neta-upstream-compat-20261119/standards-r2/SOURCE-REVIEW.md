# Independent standards/source review, revision 2

2026-11-19. **Accepted: P1=0, P2=0, P3=0.** Scope is the fixed source candidate; generated reception and formal production reception are separate. No runtime behavior is certified.

Production HEAD: `596b4ec1a9f8df217f050b14a39d6e97d23219b5`. Official upstream commit: `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`.

Fixed candidate root: `patches/neta-upstream-compat-20261119/author-r2/candidate/`. Fixed SOURCE-SEAL SHA-256: `8abbb5b80c7f5a732a3da1a00e8737a0e0df5605ea050c4a99494a8df9151afb`.

| Candidate | SHA-256 |
| --- | --- |
| `target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java` | `b1989ad2014531c349f3a4cdd71e7161d6e09963fb1bc835c8ae687b08642630` |
| `target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java` | `9f0f4a53d0da2a1d300a8419d257fd32dc47d7b2cde4524f323c77b116deb589` |

## Independent scope and pins

Independently read the complete production-to-candidate diff, the r1-to-r2 diff, DESIGN, REVISION, REVISION-DELTA and helper source, then rechecked the unchanged caller/dependency closure against production. All references below use raw one-based file lines. `SOURCE-INPUT-PINS.json` fixes every source, watched input, review basis and selected upstream file used here.

All 49 production source inputs, 10 watched production files and 49 candidate source bytes/lengths match the seals. Exactly two files differ from production. Exactly one file differs from r1: NetaSessionLyrics. Both unified diffs were independently reconstructed, byte-for-byte text equal to the receipts. ExternalLyrics and all other 48 r2 sources are byte-identical to r1. Seven upstream source/doc files retain the previously verified snapshot hashes. The missing upstream desktop integration document has not become evidence; README and the actual exporter remain the contract basis.

No candidate/upstream code, synthesis, tests, build, generation, device operation, production/metadata/Git/shared-log write was performed by this reviewer. Python was used only for read-only hashing, parsing and diff reconstruction, plus this exclusive report directory.

## Resolved performance finding S3

R1 acceptance was withdrawn by the performance addendum for repeated main-thread Pattern compilation. R2 closes that specific P2 without changing acceptance semantics.

- `NetaSessionLyrics.java:79` calculates expected title versions once for the entire document. `95-98` calculates each accepted explicit ti value's mask once.
- `versions():135-144` retains the same token array, bit assignments, Locale.ROOT lowercase and Chinese substring behavior. It calls a direct ASCII-letter boundary search for English tokens, without Pattern compilation.
- `versionWord():147-154` considers every occurrence using indexOf and requires no adjacent ASCII a-z character. This is the same predicate as the former `(?<![a-z])token(?![a-z])` on the same lowercase string. Fixed nonempty tokens guarantee advancing search and termination; all work is bounded by the existing title/header character limits.
- The remaining LENGTH regex is static at line 14. It is not recompiled per header. No source-body or empirical parser limit was expanded.

This conclusion is static control-flow and predicate analysis, not a synthetic equivalence test or performance benchmark.

## Contract and lifecycle recheck

Optional ARTIST: `NetaSessionLyrics.java:39-56` still requires package, Long version 1, complete bounded exact MEDIA_ID and a known state. ARTIST is qualified independently at line 49. Missing/empty/malformed original artist does not discard a same-ID ready document. It supplies no original-artist projection (`30,68-72`). The double-read fence checks mandatory header agreement at `60-61`, retains only equal qualified artist at `63` and equal body at `64`; independently unstable optional fields are cleared.

Explicit body identity: `NetaSessionLyrics.java:76-111` checks all supported explicit ti/ar/length line headers before the timed parser. Missing/empty headers remain acceptable. Clear title/artist/recognized-version contradictions or parseable incompatible length reject only the document; known original artist can still be projected. Source title containment/collaboration short forms and the documented 15-second/10% source-length policy remain exactly as in r1. Existing strict empirical matching is byte-unchanged.

Neta raw-search pollution is prevented: `ExternalLyrics.java:177-178` uses the currently fenced original artist or the empty string, never raw notification-lyric ARTIST. `225-226` retires empirical work for absent/invalid mandatory header or unknown original artist. A same-ID ready source document can still be accepted with unknown artist at `214-220`.

Loading grace: `ExternalLyrics.java:191-194` sets a first-observation fixed two-second eligibility boundary per ID/title/album/duration base. Repeated extras or artist changes do not renew it. Base changes and observed replay reset it (`186-194`); close clears it (`272`). `224-227` prevents/cancels empirical work during the grace. `161,257-262` preserve the existing queued observer during passive extras and prevent duplicate scheduling. Search and retry starts still require search=true (`228-245`); BrowserSession extras remain passive (`target/java/com/hozonauto/netahome/dockcard/media/sources/BrowserSession.java:58-59,398-401`).

The authorized timing policy is precise: after the two-second grace, fallback starts only on the next existing active observation. The existing one-second timer can leave almost one second of polling remainder, plus main-thread dispatch latency; the patch does not guarantee a request within two seconds or add a new deadline wakeup.

Withdrawal/return: the permanent r1-production sourceBase fallback hold is removed. A current qualified header and known original artist can reach existing-budget fallback for unavailable or ready with absent/rejected LRC (`ExternalLyrics.java:222-245`). A returned ready source always retires the old request before constructing a new local track epoch (`215-220,263-269`). Source withdrawal retires its request (`223`). Request close still retires its frame, clears document/input, cancels work and removes pending delivery (`386-390`). Empirical completion refreshes actual source state and rechecks liveness before publishing (`339-346`), so an accepted ready source retires that stale completion.

Original-artist-only projection remains independent of document validity at `ExternalLyrics.java:183,207-214` and unchanged `141-150`. The current BrowserSession retains its raw metadata for reconciliation and publishes only the copied projection to its sink. SourceCapabilities remains diagnostic/status only.

## Preserved gates and practical limits

All other sources are byte-unchanged from the prior candidate and production except the two declared files. Package/user/UID/signer, actual token/selection, playback clock/state bounds, command confirmation, local epochs, lease/frame retirement, two-retry budget and strict title/artist/duration/album empirical disambiguation remain intact. Resource limits remain 65536 body characters, 1024 timed/document rows and 1024 characters per timed row. No upstream fuzzy scoring, new transport, cache or search provider was imported.

Upstream has no publication revision/sequence/elapsed clock; double reads fence observable differences rather than an atomic publication. Finite version tags and short source headers provide consistency evidence rather than unique recording authentication. Unknown original artist deliberately prevents empirical retrieval. These remain stated boundaries, not additional demonstrated P1/P2/P3 defects. Final generated/production acceptance still requires the separately pinned r2 generator, actual SDK/host ABI and strict API28 readback results.
