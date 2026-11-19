# C03 candidate B — passive OEM projection and leased connection snapshot

This isolated candidate implements the already approved B boundary in `oem-coldstart-audit-20261119/C03-DESIGN.md`. Production, metadata, Git and devices remain root-owned. Its fixed baseline will be captured after root integrates lyrics r3; prior evidence is never overwritten. This is a static candidate, not a claim of playback restoration or device acceptance.

## Facts and selection origin

`SourceRuntime.restoreSelection` synchronizes only the direct `MediaManager.mCurrentMode` projection for an actual, joined and available OEM catalog entry. The same-ID early return uses the same projection helper. External handles and empty selection never enter that field. Neither branch persists selection, calls onPageSelect/setCurrentMode/updateCurCard, starts an application, nor sends a playback command.

One new Java module, `OemConnectionRecovery`, owns process-only selection origin (EXPLICIT/AUTOMATIC/RESTORED), bound to the selected key and selection epoch. Real beforeSelect and followSelection commits update it. A same-key, same-selection-epoch RESTORED merge retains an existing real origin. Origin is not persisted and is not inferred from the legacy manager mode. A card-lease `selectionRestored` flag is set only at a real restore/selection commit; an early connection cannot use a previous card's origin as evidence that the new helper has restored.

## Connection and immutable plan

The real common-control connection hook passes the actual host singleton and the actual common interface to the module. The module captures the interface's actual IBinder and publishes a unique connection generation; replacement immediately revokes the previous plan. Main-thread plan capture checks the actual singleton/caller, mediaConnected, exact interface/binder, live desktop/card/root/helper, completed helper restoration, attached root, selected stamp and actual joined/available OEM member. Source, allowReselect, stamp, card lease, callback, interface, binder and connection generation are captured together in one immutable Plan. No worker reads the icon list or the directory.

Only the first plan for a real fresh connection may permit the inherited setMediaSource behavior, and only if its current process origin is EXPLICIT. RESTORED and AUTOMATIC plans are always read-only. The fresh-connection opportunity is consumed at plan capture; reattach, passive merge, selection refresh, or the retained no-argument legacy lambda can request only a read-only plan on an already connected binder. A same stamp/lease/binder plan is reused rather than duplicated. An early connection is retained pending the real restore-and-attach seam, without a fallback source or retry loop.

The actual connection immediately queues a separate GlobalPlan through the existing private runOnThread executor. GlobalPlan uses the real singleton, exact interface/binder and connection generation, independently of OEM membership, source permissions, helper restoration, empty selection or an external selected source. It performs the inherited BT/USB state and QQ/NetEase repeat reads (USB repeat when its returned state is 14), without any setter or metadata snapshot. Each Binder request and returned result checks that connection. Global state field updates run on main after another exact connection check. Their original UI runnable runs only for the current valid attached desktop/card/root lease at delivery, with the original MediaManager methods and their selection/holder gates retained. Those runnables capture no old view. A connection received without an attached card still updates global state; UI notification is skipped while no current attached lease exists.

The OEM Plan is queued separately only at the completed restoration/attachment seam. Its worker uses only the captured common interface/source, checks plan freshness before each Binder request and after its result, and revalidates returned snapshot delivery on main. It never reads MediaManager.getCurrentMode or a later mutable current-source field. The host mCurrentPlaySource projection is assigned on main during capture, not by a stale worker. Separating GlobalPlan from OEM Plan preserves the original connection-wide read-only synchronization while retaining all OEM selection and lease restrictions.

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
| MediaStatusManager.smali | new OEM plan worker, global worker and three private GlobalPlan repeat overloads | Preserve unconditional connection query/sync behavior independently of OEM snapshot qualification; use captured interfaces and gated state/UI delivery. |
| MediaStatusManager.smali | private unBindMediaServer()V | Revoke before explicit unbind/replacement. |
| MediaStatusManager$3.smali | onServiceConnected / onServiceDisconnected | Revoke old connection before replacement or disconnect. |
| MediaStatusManager$4.smali | binderDied()V | Immediate thread-safe revoke before the inherited death/rebind behavior. |

Revocation sets volatile plan/connection state; workers check it without accessing UI state. Detach or a new selection invalidates the exact SelectionGuard stamp as before. Already-started Binder transactions cannot be recalled; no claim is made otherwise. Requests not yet started and all returned delivery are revalidated. The inherited common-death audio-unlink quirk is outside this candidate and remains unchanged.

## Timing cases and unchanged gates

Service first: record connection, wait for current helper restore and attachment, capture B with RESTORED and read only B. Helper first: direct projection B is established before connection capture, which reads only B. Automatic B followed by reconnect remains passive. Explicit C during pending/active B invalidates B; C's existing user command path remains authoritative, and a real fresh connection can retain its explicit reselect behavior. Detach/rebuild or desktop destroy invalidates delivery; an attached new lease may read the current selection on the existing binder without a new setter authorization. Repeated passive merges preserve origin and avoid duplicate same-plan work.

Same-ID restore/passive merge that observes revoked membership or unavailable OEM state immediately revokes the old OEM plan before any queued setter/snapshot can start; it does not rely solely on the final snapshot gate. No C01/C02 membership/intent boundary changes. No relaxations to actual source notifications, unique public PLAYING/token evidence, UID/signer/install generation, freshness, explicit epoch/latest/root, metadata-source agreement, command confirmation, source selection or lyrics generation are introduced.

The implementation-in-progress and original design before the global/OEM split are retained under `history/pre-global-split-20261120`, HISTORY-SEAL SHA256 `b068bd0a98e70c84942df28ef882e261c965b699d0c39829912efc59c68f8cd6`. They were never generated or accepted. The split addresses the independent spec review finding that OEM-gating the entire inherited connection worker would suppress global read-only state synchronization for external or empty selections.

## Static verification boundary

Capture all 49 post-r3 production Java source hashes, changed host smali hashes, fixed scripts/tool configuration, and the audit/design inputs. The isolated closure may add one new Java module and its nested implementation classes. Preserve the fixed generator's 31 guards and run function and run it without installation. Actual SDK and all real host definitions resolve the generated closure plus every modified host class, including each new plan-method descriptor and its calls. Verify reflection contracts for the private runOnThread executor and captured fields against the actual host. Assemble the selected generated-plus-host union at API28 and read it back with the original strict canonical comparator, retaining locals/registers and exact method/instruction semantics. Retain all command exits, output, hashes, and failed attempts. No unit tests, simulated events, upstream execution, full APK, device or runtime acceptance is authorized in this candidate.

## r2: retain the original BT query failure default

The real original connection worker sets mBtConnectState to 0 before its first Bluetooth query. This is observable when that query throws: controlMediaPlay(1) stops only when the value is 0, and the holder also uses 0/1 for its disconnected/panel decisions. The first candidate omitted this default and could retain the constructor's 20 or an earlier connection's 1.

In r2, acceptConnection runs on main, validates the exact live generation, singleton, common interface and binder, writes only mBtConnectState=0, and then queues that connection's GlobalPlan. No extra UI event is emitted. The worker therefore starts its first query only after the reset, while its existing generation checks still reject revoked connections and successful results retain the existing state delivery path. All three host files and all other source bytes are identical to r1.

## r3: spell both terminal branch aliases

The actual r2 API28 union assembled successfully and resolved all actual SDK/host members, but strict readback rejected five new MediaStatusManager methods. Each used one terminal return label for both conditional and normal goto branches. Baksmali emits distinct condition/goto aliases at that same instruction address; the unchanged strict comparator retains both aliases.

r3 changes only those five normal goto label references and adds their corresponding aliases immediately beside the existing terminal return labels. Every instruction, register, try boundary, conditional target and actual instruction address stays the same. All 50 Java files and the other two host files are byte-identical to accepted r2. The original strict comparator is unchanged. The new assembled union must additionally be byte-identical to the r2 union DEX, providing actual encoding evidence in addition to the reversible source-label transform.
