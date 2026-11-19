# R3 source Spec review

Verdict: `ACCEPT_SOURCE_STATIC_R3`, no P1/P2/P3 findings. This acceptance applies only to the pinned r3 Java source closure; generated output and future production reception are separate. Source seal: `3f085b21777358d228f23c3a8844a02d4021f47e2716aac5f9f7c60ceadc9026`.

## Input closure

All 49 source-seal entries were independently hash/byte checked against existing files. Exactly ExternalLyrics.java and NetaSessionLyrics.java differ from the production baseline. Relative to sealed r2, only NetaSessionLyrics.java changed; ExternalLyrics.java and the other 47 sources remain byte-identical. Sealed INPUTS/DESIGN/diff hashes and current production source/watched input hashes were checked. The seven fixed upstream files still match the earlier independently pinned snapshot at commit `4b7c9d7aba59d4d3596b95babd1fc4b08e6f1d2f`.

## R2-to-r3 semantics and resolved costs

NetaSessionLyrics.java:80 normalizes expected title/original artist once per document. Each ti tag normalizes its value once, computes its version mask once, and compares to the existing one-time expected mask. The version list, bit positions, Chinese contains behavior, and r2 ASCII-letter boundary scan are unchanged. This preserves the original explicit-version rejection semantics and resolves S-LYRICS-R1-01.

The exact old artist separator expression is now static ARTIST_SEPARATOR at line 15. Pattern.split uses the same default zero limit as the old String.split(regex), including its handling of trailing empty elements. Whole normalized empty-string/containment checks still occur before separated collaborators. Expected tokens are created lazily once for the document; each ar value is split once only if the whole-string fast path fails. normalizedArtistParts normalizes every token once. The inner cross product at lines 130-137 skips empty normalized tokens and uses the same contains-in-either-direction acceptance. No split, regex compilation, normalization, or other per-pair allocation remains. This resolves S-LYRICS-R2-01 without relaxing identity rules.

Full inspection of the added tag path found no further independent blocking cost: LENGTH is statically compiled; time groups bound parsing; title/artist values remain bounded to 512 characters; the document remains bounded to 65536 characters. Field/key/body slicing and scans are bounded linear operations. All duplicate explicit tags are still checked.

## Contract and lifecycle

The unchanged ExternalLyrics implementation and unchanged header/fence portions of NetaSessionLyrics preserve the previously reviewed fixed upstream contract. Published Long v1, exact complete metadata MEDIA_ID, and known state are mandatory; ARTIST is optional and unknown on missing/malformed/empty/oversized values. A same-ID ready document may be accepted without original artist, while unknown original artist cannot become an empirical search key. Raw metadata artist values are never used as Neta search identity. Original-artist display projection copies metadata only when qualified.

The first loading observation establishes a two-second elapsed-realtime grace per ID/title/album/duration base. Artist changes and repeated extras do not extend it; base change or replay resets it. Passive extras retain the existing timer and cannot initiate search or retry. A ready source document retires its old request before entering a new local epoch. The original package/UID/signer/token/selection/state/command-confirmation/retry/size/timeline gates remain unchanged.

Explicit source ti/ar/length contradictions reject only the document; missing/empty tags remain tolerated. Same-ID header qualification does not infer an unknown original artist from LRC. This is a bounded read fence, not a proof of source atomicity.

## Boundary

Source reading, hash checks, and report writes only. No generation, unit test, synthetic event, benchmark, upstream execution, network, packaging, production/Git mutation, or device operation was performed. Device behavior and incident causation remain unverified.

The final integration driver is also pinned at SHA256 `9b375d15097ffd509598c15da9102f4e3193226807fefb184469addb206b45ca`; its separate static review is recorded in INTEGRATOR-REVIEW.md. Initial SOURCE result/pin bytes are preserved in the INITIAL files.
