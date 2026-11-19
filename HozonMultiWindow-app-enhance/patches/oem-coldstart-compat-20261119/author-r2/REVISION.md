# r2 source revision

The first candidate omitted the original Bluetooth failure default: original MediaStatusManager.smali:2173 sets mBtConnectState to 0 before getMediaSourceState(1,0). The constructor sets it to 20 at line 109. controlMediaPlay(1), lines 1651–1698, returns only for 0; nonzero reaches the control worker at 1702. DockCardMediaHolder.smali:1434 and :2946 also distinguish 0/1. An exception before the first success can therefore preserve stale control eligibility.

The only r1→r2 implementation change resets that real field on main after the exact liveConnection gate and before queueing GlobalPlan. It emits no UI event and does not change any host worker or OEM plan. Source recovery, setter authorization, revocation, global queries and successful result delivery keep the reviewed r1 behavior.

No r1 generation was started. All r1 source, source seal and both configuration versions remain at their original paths. The fixed CRLF-preserving configuration will be rebound separately to the r2 source seal; it retains exactly the same candidate host hashes. Verification uses actual fixed-tool generation and SDK/host/API28 static evidence; no unit, synthetic-event, full-APK, device or runtime claim is introduced.
