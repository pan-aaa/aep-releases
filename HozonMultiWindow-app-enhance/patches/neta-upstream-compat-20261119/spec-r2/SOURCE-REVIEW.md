# R2 source Spec review

Verdict: `REJECT_SOURCE_R2_SUPERSEDED`, one P2. R2 source seal: `8abbb5b80c7f5a732a3da1a00e8737a0e0df5605ea050c4a99494a8df9151afb`. The parent accepted the remaining artist-label hotspot as requiring author-r3. No r2 generation or integration acceptance is issued.

## Fixed inputs and scope

All 49 sealed candidate sources were byte/hash checked. Exactly ExternalLyrics.java and NetaSessionLyrics.java differ from the production baseline. Only NetaSessionLyrics.java differs from sealed r1; ExternalLyrics is identical. The seven fixed upstream contract files still match the earlier independently pinned snapshot at commit `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`. The input/watched production files remain at author INPUTS hashes. Input pins bind all relied-on candidate, upstream, production, and revision evidence.

## Resolved r1 finding

The fixed version list and bit positions are unchanged. Chinese words still use contains. For ASCII version words, the new versionWord checks exactly whether the immediately preceding/following UTF-16 character is an ASCII a-z letter, matching the previous negative lookbehind/lookahead after Locale.ROOT lowercasing. Its indexOf loop considers later occurrences after a disqualified occurrence. Expected title mask is computed once per document; actual title-tag mask once per tag. No dynamic version Pattern.compile remains. R1 S-LYRICS-R1-01 is resolved.

## P2 S-LYRICS-R2-01

NetaSessionLyrics.java:121-123 retains a complex String.split inside the right-hand enhanced-for expression of the outer loop. The right expression runs again for each left token. Each pair also normalizes each token for emptiness and again through compatible. The accepted 512-character original artist and ar value permit long separated collaboration lists. If the shared token appears only at the end, these lists traverse approximately 255 by 255 pairs and still accept; duplicated valid ar tags repeat that cost within the 65536-character document. Source document inspection happens synchronously at ExternalLyrics.java:208-209. Its memo prevents reinspection of an unchanged document; it does not reduce the first inspection cost.

The required correction is a fixed precompiled separator, one split per side, and one normalization per token before the cross product. The inner loop should use pre-normalized nonempty strings and equivalent contains tests. Existing exact separators, Locale.ROOT case handling, normalized containment, and shared-collaborator acceptance must remain intact. This reasoning was obtained solely from source control flow; no synthetic input, application event, benchmark, unit test, or runtime execution was performed, and no observed ANR is claimed.

## Whole added path review

The remaining added qualification path was inspected for the same class of hotspot. LENGTH is statically compiled; bounded numeric groups prevent unbounded numeric parsing. Version scanning is allocation-light and has no dynamic pattern compilation. Tag body length is at most 512 characters and total document length at most 65536. Per-line slicing and normalization are linear bounded work. Caching normalized expected title/original artist and expected artist tokens once per document would also avoid repeat work over duplicate tags; that is not a separate P2. No further independent blocking issue was identified in the added path.

The mandatory published Long-v1/full-ID/state gates, optional original artist, same-ID ready acceptance without artist, raw-artist search exclusion, fixed two-second grace, passive extras behavior, retirement of the old request, and existing identity/state/command/retry/size boundaries remain byte-identical to r1 outside the narrowly reviewed version scanner delta. The initial r1 report records those detailed checks; its acceptance was withdrawn in its addendum.

## Boundary

Read-only static source review with writes only to spec-r2. No production write, generation, testing, synthetic events, benchmark, upstream execution, network access, APK packaging, or device action. Acceptance of a future author-r3 source or its generated output requires a separately pinned review.
