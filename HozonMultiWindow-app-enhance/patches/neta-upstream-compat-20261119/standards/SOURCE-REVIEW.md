# Upstream compatibility candidate: independent standards/source review

2026-11-19. Fixed production HEAD `596b4ec1a9f8df217f050b14a39d6e97d23219b5`; fixed upstream commit `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`.

**Source verdict: ACCEPT; P1=0, P2=0, P3=0.** This applies to the exact candidate source below. It is not generated-bytecode, device-behavior, packaging, installation or integration approval. Generation reception is separate and pending.

## Fixed inputs and scope

Independent read-only review of the actual two Java diffs, `DESIGN.md`, `SOURCE-SEAL.json`, current callers/dependencies and the previously pinned official README/exporter source. All references below are one-based raw file lines. Candidate paths are under `patches/neta-upstream-compat-20261119/author/candidate/`; production caller/dependency paths are under the workspace root.

| Input | SHA-256 |
| --- | --- |
| Candidate `target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java` | `9f0f4a53d0da2a1d300a8419d257fd32dc47d7b2cde4524f323c77b116deb589` |
| Candidate `target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java` | `3e8d818447f2bd4afbc397022d5e32e3c32c5ed4a8f66b93524481b68680028c` |
| `author/SOURCE-SEAL.json` | `c4de9d5dd07b396e5c07387b091ba045d1f3ff55bfc5c3a58b72841e6034440e` |
| `author/DESIGN.md` | `e64292d0797cbd25be72299b5cad91483b52a99396c6077576623db4bf1331a0` |
| `author/INPUTS.json` | `244617d3f62389218c156b19ab5347d56f8e61a051223110f10cf4aafc070b39` |
| `author/CANDIDATE.diff` | `16f9b34b71816a65da3aca09acd64db23e6689f534a0db5465f485a1a4d1cbee` |

`SOURCE-INPUT-PINS.json` independently records 49 production sources, 49 candidate sources, 10 watched production inputs, four author receipts, seven upstream files and the upstream snapshot receipt (120 inputs). Every production/candidate byte length and SHA-256 matches its author seal. All 47 other candidate sources are byte-identical to production. The unified diff was independently reconstructed and matches the sealed diff exactly. The production/watch inputs were still unchanged at review. No production, metadata, Git, shared log or device write was performed; no test, synthesis, upstream/candidate execution or build was performed by this reviewer.

The requested upstream `docs/desktop-lyrics-integration.md` remains absent in the fixed snapshot; it was not invented or replaced with an unofficial contract. The prior audit report separates mandatory envelope rules, optional ARTIST, bounded-loading guidance and optional fallback.

## Reviewed decisions

### Optional artist and double-read qualification

`NetaSessionLyrics.java:39-56` still requires the exact package, Long 1, bounded complete ID, known state and exact same-session metadata ID. ARTIST now becomes unknown for absent/empty/non-string/unbounded input at line 49; it no longer invalidates an otherwise qualified envelope/document. This is a deliberate optional-field qualification boundary, not an identity/version gate relaxation.

The fence checks mandatory ID/state at `60-61`; equal qualified artist and equal body are retained independently at `63-65`. Therefore an artist change cannot retain either observation's artist, and a body change cannot retain an observed body. A stable body can survive an unknown/changed optional artist. Known artist equality includes the original bounds checked at each read. This follows the authorized separation of document consumption from original-artist projection.

`hasArtist()` and `restoreArtist()` (`30,68-72`) leave raw metadata alone when artist is unknown. `ExternalLyrics.java:177-178` uses an empty candidate artist for Neta when no qualified original exists; `225-226` cancels empirical requests in that case. No LRC header or raw notification lyric is used to invent an artist. The original artist remains independently projected even if source LRC is absent/rejected (`183,207-214`; unchanged metadata projection at `141-150`).

### Source-document identity headers

`NetaSessionLyrics.java:76-107` scans at most the already bounded body. It checks every supported explicit line header, ignores missing/empty headers, and rejects only the document for contradictory title/artist/usable length or oversized header value. Existing parse limits are then still applied. Original artist projection survives document rejection.

Title containment is a conservative short-label allowance; recognized explicit recording/version tags are separately compared (`94-95,110-112,131-140`). Artist comparison allows a contained name or a shared separated collaborator (`115-120`). Parseable length is rejected beyond the explicitly documented source-header tolerance (`97-103`); malformed length alone adds no identity evidence. This helper is a new source-document consistency boundary; it does not replace the empirical result matcher or assert unique recording identification from short tags.

The source-specific 15-second/10% length policy differs from the empirical matcher's existing 8-second requirement. That distinction is explicit in DESIGN line 11, and the empirical requirement has not changed. The parent authorized explicit-contradiction rejection without copying upstream fuzzy candidate scores; no scoring algorithm or multi-source acquisition behavior was introduced.

### Loading grace, timer and base/replay boundaries

`ExternalLyrics.java:191-194` creates one fixed `now + 2000` deadline for a qualified loading publication for the current ID/title/album/duration base. Original-artist changes do not reset it. Repeated loading extras, temporary loss of the header and state changes on the same base do not move it. A different observed base or the existing replay detection resets it (`186-194`); close clears it (`272`). The base stores no artist or lyrics.

`224-227` prevents empirical search during loading grace and retires an existing empirical request. The `search` boolean still gates every new/retry empirical start (`228-245`). `refresh(false)` no longer removes the queued timer (`161`), while `257-262` prevents duplicate timer scheduling and resets the scheduling marker on timer dispatch. Thus passive extras cannot indefinitely postpone expiry. `BrowserSession.java:58-59,398-401` still makes extras callbacks passive and ignores their payload.

The deadline is an eligibility boundary, not an exact dispatch guarantee: the next search-enabled observation starts retrieval after expiry. With only the one-second periodic observer, there can be a polling remainder of almost one second, plus normal main-thread dispatch latency. For example, a search-enabled observation just before expiry reschedules the next periodic observation one second later (`161,257-258`). This does not renew `loadingUntil` or produce unbounded starvation. The authorized policy retains this existing timer remainder: fallback begins on the next existing active observation after the two-second grace, with no guarantee of a request within two seconds and no new deadline wakeup.

### Withdrawal, fallback, same-song return and stale delivery

The old permanent `sourceBase` hold is removed. With a current qualified header and original artist, unavailable or ready-with-rejected/missing LRC can reach the existing empirical path (`222-245`) after any applicable loading grace. Without that current qualification, empirical work is retired and media information is held (`225-227`). Unknown/invalid header does not reuse a former original artist.

Ready still wins before every fallback branch (`214-220`). It retires the current request before constructing a new source request/local epoch. Source withdrawal retires the source request (`223`); `Request.close()` still retires its frame, clears document/sessionInput, cancels work and removes queued delivery (unchanged `ExternalLyrics.java:386-390`). A returning ready body creates a new track epoch at `263-267`; no retired frame is revived.

An empirical completion still refreshes selected source/controller state and rechecks liveness before publishing (unchanged `ExternalLyrics.java:339-346`). A newly accepted ready document retires that completion's request. Retry budget survives projection-only changes and still resets on actual base/song change or replay (`185-198`); changes to the actual original artist cancel the old request so a prior retry track cannot silently become the current search identity.

## Preserved gates and remaining limits

No changed byte appears in `BrowserSession`, `SourceCapabilities`, `HistoricalLyricsClient`, `LyricDocument`, `LyricProtocol`, or the other 42 candidate sources. Package/user/UID/signer, token, selected stamp, playback-clock bounds, command confirmation, two-retry budget, frame retirement/lease behavior and strict empirical disambiguation are preserved. The source-helper body cap is still 65536; timed parser count/line bounds remain 1024/1024. The patch creates no new transport, fallback cache or search source.

Real limits remain: upstream supplies no revision/sequence/elapsed clock, so double getters fence observed differences rather than an atomic publication; abbreviated source tags cannot prove unique recording identity; recognized version tokens are finite; unknown original artist deliberately disables empirical fallback; and actual grace expiry is observed by existing callbacks/timer rather than guaranteed exact real-time scheduling. These are stated boundaries, not demonstrated additional defects in the fixed authorized scope.

Source review was completed before receiving actual generated ABI/readback validation. A generation pass message alone must not be treated as final generated reception. Recheck the source seal and actual report/source bindings when those artifacts are complete.
