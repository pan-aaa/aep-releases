# C03 candidate B — passive OEM projection and leased connection snapshot

This isolated candidate implements the already approved B boundary in `oem-coldstart-audit-20261119/C03-DESIGN.md`. Production, metadata, Git and devices remain root-owned. Its fixed baseline will be captured after root integrates lyrics r3; prior evidence is never overwritten. This is a static candidate, not a claim of playback restoration or device acceptance.

## Facts and selection origin

`SourceRuntime.restoreSelection` synchronizes only the direct `MediaManager.mCurrentMode` projection for an actual, joined and available OEM catalog entry. The same-ID early return uses the same projection helper. External handles and empty selection never enter that field. Neither branch persists selection, calls onPageSelect/setCurrentMode/updateCurCard, starts an application, nor sends a playback command.

One new Java module, `OemConnectionRecovery`, owns process-only selection origin (EXPLICIT/AUTOMATIC/RESTORED), bound to the selected key and selection epoch. Real beforeSelect and followSelection commits update it. A same-key, same-selection-epoch RESTORED merge retains an existing real origin. Origin is not persisted and is not inferred from the legacy manager mode. A card-lease `selectionRestored` flag is set only at a real restore/selection commit; an early connection cannot use a previous card's origin as evidence that the new helper has restored.

## Connection and immutable plan

The real common-control connection hook passes the actual host singleton and the actual common interface to the module. The module captures the interface's actual IBinder and publishes a unique connection generation; replacement immediately revokes the previous plan. Main-thread plan capture checks the actual singleton/caller, mediaConnected, exact interface/binder, live desktop/card/root/helper, completed helper restoration, attached root, selected stamp and actual joined/available OEM member. Source, allowReselect, stamp, card lease, callback, interface, binder and connection generation are captured together in one immutable Plan. No worker reads the icon list or the directory.

Only the first plan for a real fresh connection may permit the inherited setMediaSource behavior, and only if its current process origin is EXPLICIT. RESTORED and AUTOMATIC plans are always read-only. The fresh-connection opportunity is consumed at plan capture; reattach, passive merge, selection refresh, or the retained no-argument legacy lambda can request only a read-only plan on an already connected binder. A same stamp/lease/binder plan is reused rather than duplicated. An early connection is retained pending the real restore-and-attach seam, without a fallback source or retry loop.

The module queues an immutable Plan worker through the host's existing private runOnThread executor. The host gains a typed plan-parameter worker and private plan-parameter repeat-sync overloads. These preserve BT/USB state and repeat synchronization, use only the captured common interface, check plan freshness before every Binder request and after every result, and gate all queued UI callbacks through the module's main-thread delivery check. The worker reads the source only from its Plan; it never reads MediaManager.getCurrentMode or a later mutable current-source field. The host mCurrentPlaySource projection is assigned on main during capture, not by a stale worker.

Snapshot delivery uses the captured callback only after main-thread revalidation of the exact current plan, selection stamp, lease, membership, singleton and current interface/binder. It then enters the original callback, which retains existing dispatch/allow/holder gates. A returned metadata snapshot is not evidence of successful selection, start or resumed playback.

## Revocation and method seams

| File | Exact seam | Change |
| --- | --- | --- |
| SourceRuntime.java | releaseCard and real onViewDetachedFromWindow | Revoke queued/in-flight plan before reconnect/teardown. |
| SourceRuntime.java | attachCard and restoreCardSelection | Flush an already connected pending snapshot only after restoration and attachment gates. |
| SourceRuntime.java | beforeSelect / followSelection | Record the real committed origin, invalidate old plans, and request a later read-only refresh if already connected. |
| SourceRuntime.java | restoreSelection, both same/change branches | OEM-only direct projection, passive origin record, restore-ready seam. |
| SourceRuntime.java | package-private recovery lease accessor | One main-thread capture/final-delivery check, including actual joined/available membership. |
| MediaStatusManager.smali | private onMediaServiceConnected()V | Pass actual singleton/common interface to the real connection hook. |
| MediaStatusManager.smali | public synthetic lambda$onMediaServiceConnected$2$MediaStatusManager()V | Retain descriptor, delegate only to read-only refresh; remove old unsafe source/setter/snapshot path. |
| MediaStatusManager.smali | new plan worker and three private plan repeat overloads | Preserve original query/sync behavior with captured interface/source and gated results. |
| MediaStatusManager.smali | private unBindMediaServer()V | Revoke before explicit unbind/replacement. |
| MediaStatusManager$3.smali | onServiceConnected / onServiceDisconnected | Revoke old connection before replacement or disconnect. |
| MediaStatusManager$4.smali | binderDied()V | Immediate thread-safe revoke before the inherited death/rebind behavior. |

Revocation sets volatile plan/connection state; workers check it without accessing UI state. Detach or a new selection invalidates the exact SelectionGuard stamp as before. Already-started Binder transactions cannot be recalled; no claim is made otherwise. Requests not yet started and all returned delivery are revalidated. The inherited common-death audio-unlink quirk is outside this candidate and remains unchanged.

## Timing cases and unchanged gates

Service first: record connection, wait for current helper restore and attachment, capture B with RESTORED and read only B. Helper first: direct projection B is established before connection capture, which reads only B. Automatic B followed by reconnect remains passive. Explicit C during pending/active B invalidates B; C's existing user command path remains authoritative, and a real fresh connection can retain its explicit reselect behavior. Detach/rebuild or desktop destroy invalidates delivery; an attached new lease may read the current selection on the existing binder without a new setter authorization. Repeated passive merges preserve origin and avoid duplicate same-plan work.

No C01/C02 membership/intent boundary changes. No relaxations to actual source notifications, unique public PLAYING/token evidence, UID/signer/install generation, freshness, explicit epoch/latest/root, metadata-source agreement, command confirmation, source selection or lyrics generation are introduced.

## Static verification boundary

Capture all 49 post-r3 production Java source hashes, changed host smali hashes, fixed scripts/tool configuration, and the audit/design inputs. The isolated closure may add one new Java module and its nested implementation classes. Preserve the fixed generator's 31 guards and run function and run it without installation. Actual SDK and all real host definitions resolve the generated closure plus every modified host class, including each new plan-method descriptor and its calls. Verify reflection contracts for the private runOnThread executor and captured fields against the actual host. Assemble the selected generated-plus-host union at API28 and read it back with the original strict canonical comparator, retaining locals/registers and exact method/instruction semantics. Retain all command exits, output, hashes, and failed attempts. No unit tests, simulated events, upstream execution, full APK, device or runtime acceptance is authorized in this candidate.
