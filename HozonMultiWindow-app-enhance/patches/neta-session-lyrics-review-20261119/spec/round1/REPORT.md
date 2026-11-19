# Spec review: frozen candidate round 1

Decision: reject this exact revision for static integration pending the P2 corrections below. This is a source-only Spec review. Compilation and class closure evidence are still being produced by the author; no runtime acceptance is claimed.

Manifest: `d0f01da3c36f9f0f46423da3152a44500e7d69eeb10c46db08fa9ef09d1d87a8` (3720 bytes). All four candidate source hashes match this manifest and the independent snapshot. Original rejection evidence must remain after revision.

## Findings

### P2: restrict artist-only suppression to an actual identity projection

`candidate/target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java:181` sets `projectionOnly = neta && changed && candidate.sameBase(song)`. Lines 185 and 189 then preserve the retry budget and refuse to acknowledge a pending next/previous command for every same-base artist change from this package.

Concrete path: neither previous nor current sample has a qualified V1 identity, no source document has ever been accepted, and no sourceBase marker exists. The raw metadata changes only artist while the original id/title/album/duration stay the same. The baseline treats this as a changed Song; the candidate now categorically treats it as an artist projection roundtrip. A next/previous command whose real change is represented this way can therefore remain waiting, and an ordinary new-song artist correction no longer receives the baseline retry reset. The approved exception is for pure validated projection/raw roundtrips, not all artist changes from this package.

Restrict the exception to current or immediately previous qualified Identity, or a current accepted-source base marker. Preserve baseline `changed` semantics for the ordinary no-Identity case. The author and root have selected this correction for round 2.

### P2: contain projection entry failures and preserve raw publication

`candidate/target/java/com/hozonauto/netahome/dockcard/media/ExternalLyrics.java:57` checks controller token and Binding.valid outside any projection failure boundary. Binding.valid re-enters controller and package-identity APIs. refresh has its own RuntimeException recovery, but BrowserSession.publish immediately invokes this separate metadata entry afterward. A RuntimeException from that additional optional projection check escapes before SourceCapabilities.connected or sink.changed publishes the raw metadata.

The frozen design explicitly requires projection failure to withdraw the source projection/document and continue raw publication. Keep all existing token/identity guards, but contain failure at this optional publication seam, revoke the current projection/request as appropriate, and return raw. Root has already accepted this finding from parallel review and the author is correcting it; this record does not request additional broad catch blocks.

### P3: integration plan still describes three source files

`review-inputs/patches/neta-session-lyrics-mainline-20261119/PLAN.md` step 1 says three candidate sources and step 2 says three unrelated dirty files. The dirty-file count is intentional, but the candidate source scope is now four files because root approved the explicit SourceCapabilities origin seam. Update the step 1 source count to avoid a contradictory integration checklist. This finding belongs to root's integration documentation, not the candidate author source directory.

## Explicit lifecycle judgments

- Identity and document admission are independent. A current identity with exact Long(1), String id/state/artist, accepted state, bounded matching media id, equal double headers and equal artist-restored metadata may restore artist even when LRC is missing, malformed, loading, unavailable, or the playback document gate is closed.
- The latest frozen design explicitly permits that currently validated artist during invalid playback or awaitCommand. Round 1 `cancel()` retires the Request/frame and clears inspected/inspectedSong/inspectedDocument; it intentionally does not clear a fresh eligible Identity. This is consistent with the split admission contract. Putting clearProjection in generic cancel would also perturb stable seek publications.
- A source-null sample clears both projection and inspection immediately, including the case where raw ARTIST happens to equal the former original artist and Song.changed is false. No old parse memo survives that gap.
- Round 1 may reuse the same projected metadata object across same-base replay when raw object and full Input bytes are equal. That does not introduce old field contents: the controller input has just been sampled again. Root and author nevertheless selected an explicit local generation fence for true base/replay in round 2; review will verify that narrow clearMetadataMemo, rather than treating generic cancellation as a reason to rebuild every publication.
- The broad projectionOnly condition above is not needed to preserve source safety for the ordinary case. A valid current/prior Identity or sourceBase gives a concrete projection lineage; absent all three, baseline change handling is the correct boundary.

## Checklist outcome

| Checks | Outcome and evidence |
|---|---|
| S01-S05 | Static pass. Existing BrowserSession route/valid gates retained; helper exact package and Long/String checks; bounded full ID comparison; double extras plus artist-restored metadata fence. |
| S06 | Static pass. ready plus bounded actual String LRC and unchanged LyricDocument parser. Bad LRC does not reject the qualified header. Existing parser may ignore invalid or untimed lines; no stronger whole-document rejection is claimed. |
| S07-S08 | Static pass. onExtrasChanged ignores callback payload, uses publish(false), has no recoverNetaControls/search/retry call. Existing 1000 ms timer remains. |
| S09-S10 | Fail P2 for the optional metadata-entry exception boundary. Otherwise raw BrowserSession metadata and delegate input stay raw; output is a Builder(raw) ARTIST projection guarded by current song/id. One shared current identity and bounded payload comparison govern publication memo. |
| S11-S14 | Static pass. Source supersedes search with Request retirement and existing worker/delivery live fences. Same Input/song reuse avoids reparse. Source disappearance cancels native frame and clears Input memo. Actual playback validation is unchanged; invalid state cancels document and parse memo. |
| S15, S17 | Fail P2. The no-Identity same-base artist exception broadens the approved projection-only behavior. SourceBase fallback itself stores a bounded base with empty artist and blocks polluted ARTIST searches after an accepted source document is withdrawn. |
| S16 | Static pass. Observed changed song/replay cancels Request/parse memo and a source reaccept allocates a new local Track generation. Unobserved ABA remains explicitly unsupported. |
| S18 | Static pass. Explicit sessionLyrics status seam shares facts/generation/refresh; existing lyrics prefix preserved; native document uses diagnostic track rather than network request; displayed status requires actual matching frame draw. |
| S19 | Static pass. Exact four approved sources; strict protocol/parser/Owner/Follower/SourceRuntime/control routing untouched. |
| S20 | Pending author tool evidence and revised frozen source review. No unit tests, synthetic events, full APK, network, device or Git actions were run by this reviewer. |

## Integration preparation read-only review

The captured prepare_integration.py writes evidence under its own directory using exclusive x/xb files; it has no apply/generate/approve/build path. It fences the specified HEAD, empty staged set, exact full 14734 input inventory, preservation of three unrelated files, 250 cumulative changes, 14 historical protected entries, 48 sources and 209 generated classes, and the unreviewed release plan. Capturing a release-plan copy occurs only after these gates. This is an appropriate read-only preparation boundary; no candidate application is inferred from its presence. This reviewer did not execute it. The stale source count in PLAN is the P3 above.

All read inputs and frozen copies are listed in INPUTS.json. The reviewer wrote only this Spec review directory.
