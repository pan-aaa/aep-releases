# Neta upstream contract audit: standards axis

Date: 2026-11-19. Local application HEAD: `596b4ec1a9f8df217f050b14a39d6e97d23219b5`.

Upstream repository: `https://github.com/neta-is-ok/neta-car-music`; pinned commit `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`, commit date `2026-11-19T14:23:31Z`. Archive SHA-256: `a6ecad12e2bec9a72bcb5243830ece0f115100f622c5f2cc6f00740e4962738f` (5,143,843 bytes). The snapshot identifies README version 0.0.14; this does not assert that the device has this version.

Verdict: **two P2 compatibility defects** in the fixed production inputs. The two lifecycle policy differences below are separately identified; an exact two-second wait and enabling empirical fallback are not mandatory wire-format requirements. No candidate patch has been reviewed by this report.

## Scope and evidence limits

Read-only comparison of `NetaSessionLyrics`, `ExternalLyrics`, `BrowserSession`, and `SourceCapabilities`, with their parser/search/identity dependencies. `INPUT-PINS.json` independently hashes all 16 inputs and verifies the seven selected upstream raw SHA-256, byte lengths, and Git blob SHA-1 values against the root snapshot receipt. All references below use one-based **raw local file** line numbers, not the web renderer's reformatted line numbers.

The requested upstream `docs/desktop-lyrics-integration.md` is absent from the exact snapshot and its manifest; the earlier official raw-path request returned 404. It cannot be treated as available evidence. The pinned README external-integration section and actual exporter are the available official contract. No upstream/candidate code, tests, compilation, generation, device commands, or network shell commands were executed. Only this exclusive standards directory was written. Static traces below are reasoning examples, not runtime test results.

## Contract classification

- Required envelope/document behavior: session extras carry version as Long 1, current media ID, and one of the three states; lyrics are ready-only. The same-session metadata ID must be checked before consumption; extras-only notifications must be observed. Original ARTIST is supplied when known, independently of lyrics (`README.md:52-65`; `SessionLyrics.kt:15-27,74-87`).
- Optional/policy language: the receiver may use its cache or online retrieval when unavailable. Loading should receive a bounded wait; two seconds is the suggested maximum, not a required exact value (`README.md:66`).
- Producer behavior: an unknown artist can be empty, and transitional publications can omit it (`Models.kt:43-46`; `MusicViewModel.kt:356-366`; `SessionLyrics.kt:39-42,67,78,86-87`). Existing identity headers are deliberately preserved for the consumer to reject on conflict (`SessionLyrics.kt:48-64`).
- Upstream's internal multi-source ordering, fuzzy scores, and 24-second acquisition budget are implementation choices rather than an external receiver algorithm (`LyricsFallback.kt:25-64`; `OnlineLyricsSources.kt:330-375`). They do not authorize weakening this application's matching gates.

## Findings

### [P2] S1: Optional or blank original ARTIST rejects an otherwise valid publication

Location: `target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java:39-43`.

`read()` requires ARTIST to be a String and also a nonempty bounded value before returning any Input. A legitimate current-ID ready LRC with missing/empty artist therefore disappears as a whole; a legitimate loading header can also disappear. The actual producer permits both shapes. This is a compatibility defect independent of whether the consumer chooses to restore an artist or perform its own retrieval.

Static trigger: Long version 1, matching `netease:123` IDs, `ready`, a normal `[00:01.00]line` LRC, and absent or empty ARTIST. The local helper returns null at line 40 or 43 although the current document is otherwise usable. `ExternalLyrics.java:176-178,233-242` can consequently treat raw notification-lyric ARTIST as search identity.

Minimal direction: qualify the envelope/current-ID document independently of an optional original artist. Missing/blank ARTIST must not reject a same-ID ready document. Unknown artist provides neither an artist projection nor empirical fallback eligibility; preserve current raw display metadata without inventing an artist. Keep wrong types, bounds, package/token/signer and existing identity gates conservative. Recheck the independent restoration path for loading, unavailable and invalid/missing LRC with a known artist.

### [P2] S2: Explicitly conflicting LRC identity headers are consumed as the current song

Location: `target/java/com/hozonauto/netahome/dockcard/media/NetaSessionLyrics.java:24-27`; dependency `LyricDocument.java:56-81`.

`document()` only invokes the time-line parser. That parser ignores all non-timestamp header rows. A stable current-ID envelope can thus contain a body explicitly naming another title, artist or recording length and still become the preferred source document (`ExternalLyrics.java:211-220`). The producer intentionally retains pre-existing conflicting identity headers; its current MEDIA_ID does not certify that the LRC body belongs to that recording.

Static trigger: current metadata title `Current`, qualified original artist `Singer`, duration 180000 ms; a same-ID ready publication containing `[ti:Other]`, `[ar:Other Singer]`, `[length:05:00]` followed by valid timestamp rows. The local parser accepts the rows without examining these contradictions. Wrong lyrics replace the empirical path even though the upstream exporter left sufficient evidence for rejection.

Minimal direction: before parsing, perform a bounded identity-header check against currently known metadata and qualified original artist. Reject the **document only** for an explicit contradiction; retain independent qualified artist projection. Missing/blank headers must remain acceptable. Preserve meaningful version/recording words, allow conservative genuine short forms, and apply duration comparison only to a usable explicit length. A supplied version conflicting with the current recording is an identity contradiction. The precise canonicalization/tolerance implementation is a local design choice; do not copy fuzzy acquisition scores into empirical candidate selection.

## Policy differences and accepted next-patch criteria

### R1: Loading currently receives no initial wait

`ExternalLyrics.java:204-211` yields no document for loading, and `233-242` immediately starts eligible empirical retrieval on a search-enabled observation. The state string is not used for waiting. An extras callback itself is passive (`ExternalLyrics.java:41-43`; `BrowserSession.java:58-59,398-401`), but the one-second existing timer is search-enabled (`ExternalLyrics.java:254`).

This differs from the documented bounded-wait guidance and can perform redundant retrieval or briefly show empirical lyrics while source lyrics are being acquired. The exact two-second value is a suggestion. Parent's authorized candidate policy is a fixed two-second window from first qualified loading observation for the same base; repeated extras must not extend it, and extras callbacks must remain passive. This is a newly adopted local policy, not an existing exact-duration wire obligation.

### R2: Once accepted, same-base source withdrawal permanently disables fallback

After a source document is accepted, `sourceBase` is set at `ExternalLyrics.java:219-220`. When the source document is withdrawn, the session request is correctly retired at `222`; however, `223-224` holds media-only display indefinitely for that base. The marker is cleared only by a different base or replay (`191`). A fresh unavailable header or ready header with missing/rejected LRC and a qualified original artist cannot reach the existing empirical branch.

Official unavailable fallback is optional, so this is not independently a mandatory contract violation. The authorized next-patch policy permits existing-budget fallback when a current qualified header and original artist exist, while rejecting raw notification-lyric artist as search identity when the header is invalid or original artist unknown. No old frame may be revived.

## Preserved behavior / no additional defect found

- Ready source priority is effective: acceptance retires an old request first (`ExternalLyrics.java:212-218`). Empirical delivery refreshes actual source state and rechecks request liveness before publishing (`334-341`). A late empirical result cannot replace a newly observed ready source by this path.
- Source withdrawal retires the frame and clears retained document/input (`222,381-385`). Returning ready constructs a new request and local track epoch (`212-217,258-262`); it does not restore a retired frame. The indefinite fallback hold is R2, not an old-frame revival.
- With a currently qualified known artist, restoration already does not depend on ready LRC: projection is set at `183` and document parsing is separate at `204-211`; `NetaSessionLyrics.java:57-60` copies only ARTIST. Therefore missing/rejected LRC alone is not an additional restoration defect. S1 is the optional-artist qualification defect.
- `BrowserSession` observes extras independently, ignores callback payloads and uses actual controller getters; projection is passed to the sink without replacing raw metadata stored for delegate reconciliation (`52-59,237-244,398-404`). `SourceCapabilities.java:46-48,61-73` labels origin/status and does not admit raw metadata lyric fields as a document.
- Existing empirical disambiguation remains stricter than upstream internal fuzzy retrieval: bounded title/artist/duration eligibility; top-three candidates; normalized title equality; individual or joined artist equality; duration within 8000 ms; nearest-duration selection; album tie-break or ambiguous rejection (`HistoricalLyricsClient.java:96-101,123-172,220-224`). Normalization retains version words rather than deleting them. No reason was established to weaken these gates.
- The local 65536-character, 1024-line, and 1024-character-per-line limits are explicit receiver resource policies (`LyricDocument.java:12-16,47-55,70-78,121-123`). Upstream's 131072-character send bound is not a requirement that every receiver accept that maximum. No expansion is recommended. Accepted timestamp syntax also remains a local bounded-parser capability, not automatically another P2.
- The producer has no event revision/sequence/elapsed clock in this publication. Local double reads fence observed changes, not an atomic upstream event. No stronger freshness guarantee is claimed.

## Candidate review gate

Review actual candidate bytes after they land; this report does not approve a proposed implementation. The accepted scope is two Java files, with the four directions above, unchanged existing resource/identity/version/matching gates, and no upstream fuzzy-score adoption. Candidate review must examine first loading deadline reset boundaries, unknown-artist document acceptance versus projection/search rejection, unavailable/ready-invalid fallback after earlier source acceptance, independent known-artist restoration, same-song withdrawal/return epochs, and explicit header-conflict handling without rejecting normal missing/short headers.
