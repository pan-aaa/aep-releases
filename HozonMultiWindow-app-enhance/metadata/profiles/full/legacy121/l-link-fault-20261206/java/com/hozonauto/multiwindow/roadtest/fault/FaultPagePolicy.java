package com.hozonauto.multiwindow.roadtest.fault;
import java.util.Set;
import java.util.HashSet;
/** New pure presentation policy. Caller retains every original admission/timer/content rule. */
public final class FaultPagePolicy {
  public enum Action { OEM, KEEP, FORCE_FAULT, RESTORE_FAULT }
  private final Set<String> presented = new HashSet<String>();
  private boolean faultChosen;
  private boolean eligibleNow;
  private boolean identityKnown;
  private Set<String> pending;
  /** active is physical warning identity, NOT the timer-controlled show boolean. */
  public Action observe(boolean known, Set<String> active, boolean eligible) {
    return observe(known,active,active,eligible);
  }
  /** admitted must be the concrete subset admitted by this original callback,
   * not every raw identity merely because another warning makes show true. */
  public Action observe(boolean known, Set<String> active, Set<String> admitted, boolean show) {
    pending=null; // A new observation invalidates an unconfirmed presentation.
    if (!known || active == null || active.contains(null) || admitted == null
        || admitted.contains(null) || !active.containsAll(admitted)
        || (show && admitted.isEmpty())) {
      identityKnown=false;
      return Action.OEM;
    }
    Set<String> now=new HashSet<String>(active);
    identityKnown=true;
    presented.retainAll(now); // Only a proven raw clear permits reappearance.
    eligibleNow=show && !admitted.isEmpty();
    if (!eligibleNow) return Action.OEM; // Original hide/15s/60s/ignore executes.
    if (!presented.containsAll(admitted)) {
      pending=new HashSet<String>(admitted);
      return Action.FORCE_FAULT;
    }
    return Action.KEEP;
  }
  /** Only after the Android adapter verifies the actual semantic fault page. */
  public boolean commitPresentation() {
    if (!identityKnown || !eligibleNow || pending==null || pending.isEmpty()) return false;
    presented.addAll(pending);pending=null;faultChosen=true;return true;
  }
  /** Invoke only for a completed genuine user gesture, never generic pageChanged. */
  public void manualSettled(boolean faultPage) { faultChosen=faultPage; }
  public Action layoutRebuilt() {
    if (!identityKnown) return Action.OEM;
    return faultChosen && eligibleNow ? Action.RESTORE_FAULT : Action.KEEP;
  }
}
