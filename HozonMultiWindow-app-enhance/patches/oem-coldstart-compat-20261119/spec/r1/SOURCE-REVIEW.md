# C03 first source Spec review

Verdict: REJECT_SOURCE_STATIC. One P2 finding remains in source seal `67e4aedc51982ad4936c1a7a254f1d3ec5f0039e07178d9ee9d8cfbb0c68f4f0`. No generator, validator, application, synthetic event, test, package or device operation was executed by this reviewer. Any root-authorized isolated generation of this candidate is retained evidence and does not constitute source acceptance.

## S-C03-R1-01 — preserve the BT query's failure default (P2)

The original MediaStatusManager connection lambda writes mBtConnectState=0 before getMediaSourceState(1,0), at production smali line 2173. The candidate GlobalPlan worker only posts a state write after that query returns. If the first query throws, the candidate retains a prior value of 1, or the constructor's initial value 20, while the original path leaves 0.

This changes a functional gate. controlMediaPlay reads this field at line 1651 and returns for BT only when the field is 0; a retained nonzero value proceeds to queue the inherited playback control. DockCardMediaHolder.updateEmptyView reads the same getter at line 1434 and uses 0 for the text_bt_disconnected view, while updateMediaView reads it at line 2946 and treats 1 as connected. The difference can therefore survive the failed initial query and affect later real control/rendering without any source-selection change.

Preserve the initial zero under the exact current connection generation on main, with the GlobalPlan's first query starting only after that reset. No additional UI event is required for the reset. Keep the existing successful result mapping, independent global query eligibility, and connection revocation/delivery gates. Already-started Binder calls remain outside cancellation guarantees. This finding was prompted by root's targeted review question and independently confirmed from the original worker, candidate worker and actual consumers.

The global/OEM split resolves the earlier design issue: BT/USB/repeat reads no longer depend on OEM membership, restore readiness, external/empty selection or source permissions. Their parameters, normalization, USB-repeat condition, repeat-change UI rules and the main delivery lease gate otherwise match the inherited path. The immutable OEM plan, key/epoch origin, real-connection EXPLICIT setter boundary, restore/attach readiness, same-ID member revocation and early revoke seams have no additional material Spec findings at this source revision. Host descriptors/register additions were read statically; generated actual ABI and API28 locals readback remain future gates.

## S-C03-CONFIG-01 — extra newline bytes in initial configuration evidence (P3)

The initial configuration binding `c96482b587b8ed8836fd2144e1a65c653a173dee00cbeb1f19d470f4f99c1400` says all other bytes were retained. Independent comparison found the production configuration has 31143 bytes/523 CRLF and its candidate `ce99ea139b5bfd3e5d1e1a580d2c2752d2a134c463d00ee507c936049b96de14` has 30620 bytes/no CRLF. The JSON structure differs in exactly four intended hashes, but the original receipt's byte-preservation assertion is false. The author retained this version and supplied a separate configuration-r2 revision; its reception belongs with the next source revision and is not silently substituted into this record.
