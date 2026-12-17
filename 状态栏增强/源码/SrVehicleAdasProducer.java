package com.hozonauto.systemui.sr;

import android.database.ContentObserver;
import android.car.hardware.CarPropertyConfig;
import android.car.hardware.CarPropertyValue;
import android.car.hardware.property.CarPropertyManager;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import com.hozonauto.systemui.statusbar.policy.SystemUILibControllerImpl;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.WeakHashMap;

/** Review candidate: reuses the OEM Car connection and UI renderer, never a vehicle setter. */
public final class SrVehicleAdasProducer {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Object ROOT_LOCK = new Object();
    private static final WeakHashMap<ViewGroup, Binding> ROOTS = new WeakHashMap<>();
    private static final ThreadLocal<Delivery> ORIGIN = new ThreadLocal<>();
    private static final ThreadLocal<Delivery> EXECUTING = new ThreadLocal<>();
    private static final Runnable DROP = () -> {};
    // All lifecycle fields below are confined to MAIN. Session.alive is also read by its worker.
    private static Object carOwner;
    private static CarPropertyManager connectedManager;
    private static SystemUILibControllerImpl controller;
    private static Session running;
    private static long generation, version;
    private static Delivery latest;
    private static SrVehicleAdasMapping.Frame sourceFrame;
    private static int primaryCommand = -1;
    private static volatile int userDisplayPermission = -1;
    private static volatile int legacyDisplayRequested = -1;

    /** Known typed permission wins; otherwise old code6 lifecycle request, then the raw command. */
    public static boolean effectiveAdasVisible(int rawCommand) {
        int permission = userDisplayPermission;
        int legacy = legacyDisplayRequested;
        return permission != -1 ? permission == 1 : legacy != -1 ? legacy == 1 : rawCommand == 0;
    }

    private static void replayDisplayPermission() {
        // Called on MAIN after the locked primitive permission commit. Never changes primaryShowing.
        List<ViewGroup> roots = new ArrayList<>();
        synchronized (ROOT_LOCK) {
            for (Binding binding : ROOTS.values()) {
                ViewGroup root = binding.root.get();
                if (binding.attached && root != null) roots.add(root);
            }
        }
        for (ViewGroup root : roots) {
            try { SrStatusBarViews.onDisplayPermissionChanged(root); }
            catch (Throwable error) { legacyFailure("DISPLAY_PERMISSION_ROOT", error); }
        }
        // A failed root callback must not skip send: it advances latest/version to invalidate old frames.
        SrVehicleAdasMapping.Frame real = sourceFrame;
        if (real != null) send(real);
        else if (!roots.isEmpty()) send(SrVehicleAdasMapping.empty());
    }
    // Typed receiver core; only the dedicated UID-group/session-checked Binder bridge supplies it.
    // UNKNOWN deliberately leaves the original OEM music predicate in charge.
    private static volatile int bottomMediaPresence = -1;
    private static volatile WeakReference<ContentObserver> musicObserver = new WeakReference<>(null);

    /** Called by the original music predicate; keeps its existing callback/priority machinery. */
    public static void rememberMusicObserver(ContentObserver observer) {
        if (observer != null && musicObserver.get() != observer)
            musicObserver = new WeakReference<>(observer);
    }

    /** Returns UNKNOWN(-1), not visible(0), or actually visible(1); never an SR page index. */
    public static int getBottomMediaPresence() {
        int state = bottomMediaPresence;
        if (state == -1) note("desktop.media-fallback", "state=UNKNOWN reason=no-valid-desktop-presence action=OEM");
        return state;
    }

    /**
     * Trusted in-process sink: the dedicated bridge validates caller/session/seq first.
     * Not reachable from old code6/container or arbitrary external icon frames.
     */
    public static void onBottomMediaPresence(int state) {
        if (state < -1 || state > 1) {
            note("desktop.media-reject", "reason=invalid-state");
            return;
        }
        main(() -> {
            int before = bottomMediaPresence;
            ContentObserver observer = commitBottomMediaPresence(state);
            if (before != state) dispatchMusicPresenceChange(observer, before, state);
        });
    }

    /** Primitive state commit only: callers may hold the control lock; no logging/platform callback. */
    private static ContentObserver commitBottomMediaPresence(int state) {
        if (bottomMediaPresence == state) return null;
        bottomMediaPresence = state;
        return musicObserver.get();
    }

    /** Outside the lease lock. The original observer re-evaluates the current state when delivered. */
    private static void dispatchMusicPresenceChange(ContentObserver observer, int before, int state) {
        note("desktop.media-presence", "before=" + before + " after=" + state
                + " reason=" + (state == -1 ? "invalidated-OEM-fallback" : "actual-bottom-media"));
        if (observer == null) {
            note("desktop.media-refresh", "reason=observer-not-seen initial-native-query-will-read-current-state");
            return;
        }
        try {
            observer.dispatchChange(false);
            note("desktop.media-refresh", "reason=presence-changed path=original-observer action=dispatchChange");
        } catch (Throwable error) {
            SrStatusBarLog.failure("DESKTOP_MEDIA_REFRESH", error);
        }
    }


    /** Service lifecycle hook, not an external request. Does not change primaryShowing or vehicle truth. */
    public static void onLegacyDisplayServiceCreated(Object service) {
        try { LegacyDisplay.create(service); }
        catch (Throwable error) { legacyFailure("LEGACY_DISPLAY_CREATE", error); }
    }

    /** Original code6 calls this immediately after decoding bool, still on its Binder transaction thread. */
    public static void onLegacyDisplayRequest(Object service, boolean visible) {
        try {
            int uid = android.os.Binder.getCallingUid();
            if (uid != 1000) {
                note("legacy-display.reject", "uid=" + uid + " reason=not-system-shared-uid-group");
                return;
            }
            LegacyDisplay.request(service, visible ? 1 : 0, android.os.Binder.getCallingPid());
        } catch (Throwable error) { legacyFailure("LEGACY_DISPLAY_REQUEST", error); }
    }

    private static void legacyFailure(String stage, Throwable error) {
        // The additive bridge must not change the original AIDL transaction's result, even if logging fails.
        try { SrStatusBarLog.failure(stage, error); } catch (Throwable ignored) { }
    }

    private static final class LegacyDisplay {
        static final Object LOCK = new Object();
        static Object owner;
        static long revision;
        static int desired = -1;
        static final long ROAD_MAX_AGE_MS = 15000L;
        static int senderPid, roadSpeed;
        static long roadRevision, roadDeadline, selectedRevision;
        static final Runnable EXPIRE_ROAD = LegacyDisplay::expireRoad;

        static void resetRoadLocked(String reason) {
            if (roadSpeed > 0) note("road-limit.clear", "revision=" + roadRevision + " reason=" + reason);
            roadSpeed = 0;
            roadDeadline = 0;
            ++roadRevision;
            MAIN.removeCallbacks(EXPIRE_ROAD);
        }

        static void expireRoad() {
            synchronized (LOCK) {
                if (roadSpeed == 0 || SystemClock.elapsedRealtime() < roadDeadline) return;
                resetRoadLocked("snapshot-expired");
            }
            replayRoad();
        }

        static void replayRoad() {
            try {
                if (sourceFrame != null) send(sourceFrame);
            } catch (Throwable error) { legacyFailure("ROAD_LIMIT_REPLAY", error); }
        }

        static void receiveRoad(int pid, String status, int speed, Boolean visible) {
            synchronized (LOCK) {
                if (owner == null || pid <= 0 || pid != senderPid || desired < 0) {
                    note("road-limit.reject", "reason=no-current-display-sender");
                    return;
                }
                if (status == null || status.length() != 11 || !status.matches("sl1;c=[01u];e=[01u]")
                        || visible == null || speed < -1 || visible.booleanValue() != (speed > 0)) {
                    note("road-limit.reject", "reason=invalid-snapshot");
                    return;
                }
                int next = speed > 0 && speed <= 120 && status.charAt(6) != 'u' ? speed : 0;
                if (roadSpeed == next) {
                    note("road-limit.unchanged", "revision=" + roadRevision + " speed=" + next
                            + " reason=" + (next > 0 ? "same-no-extension" : speed <= 0 ? "clear" : "unsupported"));
                    return;
                }
                resetRoadLocked("superseded");
                if (next > 0) {
                    roadDeadline = SystemClock.elapsedRealtime() + ROAD_MAX_AGE_MS;
                    if (MAIN.postDelayed(EXPIRE_ROAD, ROAD_MAX_AGE_MS)) roadSpeed = next;
                    else note("road-limit.reject", "reason=expiry-queue-failed revision=" + roadRevision);
                }
                long expected = roadRevision;
                note("road-limit.input", "revision=" + expected + " speed=" + roadSpeed + " requested=" + desired
                        + " reason=" + (next > 0 ? "road-snapshot" : speed <= 0 ? "clear" : "unsupported"));
                if (desired == 1 && !MAIN.post(() -> {
                    synchronized (LOCK) {
                        if (roadRevision != expected || desired != 1 || legacyDisplayRequested != 1) {
                            note("road-limit.cancel", "revision=" + expected + " reason=stale-or-withdrawn");
                            return;
                        }
                    }
                    replayRoad();
                })) {
                    resetRoadLocked("queue-failed");
                    note("road-limit.reject", "reason=queue-failed revision=" + expected);
                }
            }
        }

        static int roadForFrame(boolean noSpeedSign, boolean show) {
            synchronized (LOCK) {
                selectedRevision = roadRevision;
                if (roadSpeed == 0) return 0;
                if (!noSpeedSign || userDisplayPermission == 0 || SystemClock.elapsedRealtime() >= roadDeadline) {
                    resetRoadLocked(!noSpeedSign ? "vehicle-positive-or-unknown" : userDisplayPermission == 0
                            ? "permission-denied" : "snapshot-expired");
                    return 0;
                }
                return show && desired == 1 && legacyDisplayRequested == 1 ? roadSpeed : 0;
            }
        }

        static void create(Object service) {
            if (service == null) return;
            synchronized (LOCK) {
                if (owner == service) return;
                owner = service;
                senderPid = 0;
                resetRoadLocked("service-create");
                desired = -1;
                // New generation invalidates every old service/request runnable, including on post failure.
                ++revision;
                if (!postLocked(service, -1, "service-create"))
                    note("legacy-display.queue-failed", "reason=service-create state=UNKNOWN-pending");
            }
        }

        static void request(Object service, int value, int pid) {
            synchronized (LOCK) {
                if (service == null || owner != service) {
                    note("legacy-display.reject", "reason=stale-or-unregistered-service");
                    return;
                }
                int before = desired;
                desired = value;
                if (!postLocked(service, value, "code6")) {
                    desired = before;
                    note("legacy-display.queue-failed", "reason=code6 request-not-applied");
                    return;
                }
                if (pid != senderPid || value == 0) resetRoadLocked(pid != senderPid ? "sender-changed" : "display-off");
                senderPid = pid;
            }
        }

        static boolean postLocked(Object service, int value, String reason) {
            long before = revision;
            long expected = ++revision;
            boolean queued = MAIN.post(() -> {
                final int old;
                synchronized (LOCK) {
                    if (revision != expected || owner != service) return;
                    old = legacyDisplayRequested;
                    legacyDisplayRequested = value;
                }
                // MAIN is the state/render linearization point. Replay reads CURRENT effective state,
                // not the captured request; no platform callback runs while holding the bridge lock.
                try {
                    note("legacy-display.applied", "before=" + old + " requested=" + value
                            + " reason=" + reason + " revision=" + expected + " raw=" + primaryCommand
                            + " userPermission=" + userDisplayPermission
                            + " effectiveShow=" + effectiveAdasVisible(primaryCommand)
                            + " trust=system-shared-uid-group");
                } catch (Throwable error) { legacyFailure("LEGACY_DISPLAY_DIAGNOSTIC", error); }
                if (old != value) {
                    try { replayDisplayPermission(); }
                    catch (Throwable error) { legacyFailure("LEGACY_DISPLAY_REPLAY", error); }
                } else replayRoad();
            });
            if (!queued) revision = before;
            return queued;
        }

        static void destroy(Object service) {
            synchronized (LOCK) {
                if (service == null || owner != service) return;
                owner = null;
                senderPid = 0;
                resetRoadLocked("service-destroy");
                desired = -1;
                ++revision; // Old pending requests stay invalid even if the MAIN handler rejects clear.
                if (!postLocked(null, -1, "service-destroy"))
                    note("legacy-display.queue-failed", "reason=service-destroy state=UNKNOWN-pending");
            }
        }
    }

    /** Dedicated display-control Binder extension; the original AIDL transactions remain separate. */
    public static void onDisplayControlTransact(Object service, android.os.Parcel data,
            android.os.Parcel reply, int flags) {
        DisplayControl.transact(service, data, reply, flags);
    }

    public static void onDisplayControlServiceDestroyed(Object service) {
        try { LegacyDisplay.destroy(service); }
        catch (Throwable error) { legacyFailure("LEGACY_DISPLAY_DESTROY", error); }
        DisplayControl.destroy(service);
    }

    private static final class DisplayControl {
        static final String DESCRIPTOR = "com.hozonauto.systemui.sr.DisplayControl.v1";
        static final int VERSION = 1, CAPABILITIES = 3;
        static final int OPEN = 1, UPDATE = 2, CLOSE = 3;
        static final int OPEN_OK = 0, QUEUED = 1, VERSION_ERROR = -1, MALFORMED = -2,
                UNAUTHORIZED = -3, BUSY = -4, STALE = -5, NO_SESSION = -6;
        static final Object LOCK = new Object();
        static Lease lease;
        static long epochCounter, revision;
        static int desiredPermission = -1, desiredMedia = -1;
        // MAIN-applied explicit user permission. UNKNOWN preserves the existing raw command decision.
        static int appliedPermission = -1;

        static final class Lease implements android.os.IBinder.DeathRecipient {
            final Object owner;
            final android.os.IBinder token;
            final long session, epoch;
            long sequence;
            int permission = -1, media = -1;
            volatile boolean dead;
            Lease(Object owner, android.os.IBinder token, long session, long epoch) {
                this.owner = owner; this.token = token; this.session = session; this.epoch = epoch;
            }
            @Override public void binderDied() {
                dead = true;
                synchronized (LOCK) {
                    if (lease != this) return;
                    invalidateLocked(this, "token-death");
                }
            }
        }

        static final class Ack {
            final int status, mask;
            final long session, epoch, sequence;
            Ack(int status, Lease current, int mask) {
                this.status = status; this.mask = mask;
                session = current == null ? 0 : current.session;
                epoch = current == null ? 0 : current.epoch;
                sequence = current == null ? 0 : current.sequence;
            }
        }

        static void noteControl(String stage, String detail) {
            note("desktop.control." + stage, detail);
        }

        static boolean state(int value) { return value >= -1 && value <= 1; }

        static void transact(Object service, android.os.Parcel data, android.os.Parcel reply, int flags) {
            // Authentication is on this Binder thread, before any identity-clearing/posting operation.
            int uid = android.os.Binder.getCallingUid();
            if (reply == null) {
                noteControl("reject", "reason=no-sync-reply uid=" + uid);
                return;
            }
            Ack result;
            if (uid != 1000) result = new Ack(UNAUTHORIZED, null, 0);
            else if (flags != 0 || service == null || data == null) result = new Ack(MALFORMED, null, 0);
            else {
                try {
                    if (data.dataSize() > 512) throw new IllegalArgumentException("size");
                    data.enforceInterface(DESCRIPTOR);
                    int protocol = data.readInt();
                    int operation = data.readInt();
                    android.os.IBinder token = data.readStrongBinder();
                    // Exactly three longs and three ints follow the platform Binder object.
                    // Do not accept a truncated primitive tail as zero-filled Parcel reads.
                    if (data.dataAvail() != 36) throw new IllegalArgumentException("fixed-tail-length");
                    long session = data.readLong();
                    long epoch = data.readLong();
                    long sequence = data.readLong();
                    int mask = data.readInt();
                    int permission = data.readInt();
                    int media = data.readInt();
                    if (data.dataAvail() != 0) throw new IllegalArgumentException("trailing");
                    if (protocol != VERSION) result = new Ack(VERSION_ERROR, null, 0);
                    else if (token == null || session <= 0 || mask < 0 || mask > 3
                            || !state(permission) || !state(media)
                            || ((mask & 1) == 0 && permission != -1)
                            || ((mask & 2) == 0 && media != -1)
                            || operation < OPEN || operation > CLOSE
                            || (operation == OPEN && (epoch != 0 || sequence != 0 || mask != 0))
                            || (operation == UPDATE && (epoch <= 0 || sequence <= 0 || mask == 0))
                            || (operation == CLOSE && (epoch <= 0 || sequence <= 0 || mask != 0))) {
                        result = new Ack(MALFORMED, null, 0);
                    } else {
                        result = accept(service, operation, token, session, epoch, sequence,
                                mask, permission, media);
                    }
                } catch (RuntimeException malformed) {
                    noteControl("reject", "reason=malformed-parcel exception=" + malformed.getClass().getSimpleName());
                    result = new Ack(MALFORMED, null, 0);
                }
            }
            // A queued ACK is admission only: not rendering, installation, or vehicle verification.
            reply.writeNoException();
            reply.writeInt(VERSION);
            reply.writeInt(result.status);
            reply.writeLong(result.session);
            reply.writeLong(result.epoch);
            reply.writeLong(result.sequence);
            reply.writeInt(result.mask);
            reply.writeInt(CAPABILITIES);
            noteControl("ack", "uid=" + uid + " trust=system-shared-uid-group status=" + result.status
                    + " session=" + result.session + " epoch=" + result.epoch + " seq=" + result.sequence
                    + " mask=" + result.mask + " permissionPrecedence=explicit-user-then-legacy-then-raw");
        }

        static Ack accept(Object owner, int operation, android.os.IBinder token, long session,
                long epoch, long sequence, int mask, int permission, int media) {
            synchronized (LOCK) {
                Lease current = lease;
                if (current != null && (current.dead || !current.token.isBinderAlive())) {
                    invalidateLocked(current, "known-dead-lease");
                    return new Ack(NO_SESSION, null, 0);
                }
                if (operation == OPEN) {
                    if (current != null) {
                        if (current.owner == owner && current.token.equals(token) && current.session == session)
                            return new Ack(OPEN_OK, current, 0);
                        return new Ack(BUSY, null, 0);
                    }
                    if (epochCounter == Long.MAX_VALUE) return new Ack(BUSY, null, 0);
                    Lease created = new Lease(owner, token, session, ++epochCounter);
                    // Provisional installation precedes registration: even synchronous death can match it.
                    lease = created;
                    desiredPermission = -1; desiredMedia = -1;
                    try { token.linkToDeath(created, 0); }
                    catch (android.os.RemoteException dead) {
                        if (lease == created) invalidateLocked(created, "link-failed");
                        return new Ack(NO_SESSION, null, 0);
                    }
                    if (created.dead || lease != created || !token.isBinderAlive()) {
                        if (lease == created) invalidateLocked(created, "already-dead");
                        else unlink(created);
                        return new Ack(NO_SESSION, null, 0);
                    }
                    if (!postLocked(-1, -1, "open")) {
                        lease = null;
                        desiredPermission = -1; desiredMedia = -1;
                        unlink(created);
                        return new Ack(MALFORMED, null, 0);
                    }
                    return new Ack(OPEN_OK, created, 0);
                }
                if (current == null || current.owner != owner || !current.token.equals(token)
                        || current.session != session || current.epoch != epoch)
                    return new Ack(NO_SESSION, null, 0);
                if (sequence <= current.sequence) return new Ack(STALE, current, 0);
                if (operation == CLOSE) {
                    current.sequence = sequence;
                    if (!invalidateLocked(current, "close")) {
                        noteControl("clear-failed", "reason=main-handler-unavailable lease=invalidated");
                        return new Ack(MALFORMED, current, 0);
                    }
                    return new Ack(QUEUED, current, 0);
                }
                long oldSequence = current.sequence;
                int oldPermission = current.permission, oldMedia = current.media;
                if ((mask & 1) != 0) current.permission = permission;
                if ((mask & 2) != 0) current.media = media;
                current.sequence = sequence;
                desiredPermission = current.permission; desiredMedia = current.media;
                // Full aggregate is posted, so a superseded partial update cannot drop the other domain.
                if (!postLocked(current.permission, current.media, "update")) {
                    current.sequence = oldSequence;
                    current.permission = oldPermission; current.media = oldMedia;
                    desiredPermission = oldPermission; desiredMedia = oldMedia;
                    return new Ack(MALFORMED, current, 0);
                }
                return new Ack(QUEUED, current, mask);
            }
        }

        static boolean postLocked(int permission, int media, String reason) {
            long before = revision;
            if (before == Long.MAX_VALUE) return false;
            long expected = ++revision;
            boolean accepted = MAIN.post(() -> {
                final int oldPermission, oldMedia;
                final ContentObserver observer;
                synchronized (LOCK) {
                    if (revision != expected) return;
                    oldPermission = appliedPermission;
                    oldMedia = bottomMediaPresence;
                    appliedPermission = permission;
                    userDisplayPermission = permission;
                    // Revision check and both primitive writes are atomic against death/new OPEN.
                    observer = commitBottomMediaPresence(media);
                }
                // No OEM observer/platform callback is invoked while holding the lease lock.
                if (oldPermission != permission)
                    noteControl("permission-stored", "before=" + oldPermission + " after=" + permission
                            + " reason=" + reason + " apply=explicit-user-then-legacy-then-raw raw=" + primaryCommand
                            + " effective=" + effectiveAdasVisible(primaryCommand));
                if (oldPermission != permission) {
                    try { replayDisplayPermission(); }
                    catch (Throwable error) { SrStatusBarLog.failure("DISPLAY_PERMISSION_REPLAY", error); }
                }
                if (oldMedia != media) dispatchMusicPresenceChange(observer, oldMedia, media);
            });
            if (!accepted) revision = before;
            return accepted;
        }

        static void unlink(Lease current) {
            try { current.token.unlinkToDeath(current, 0); }
            catch (RuntimeException alreadyGone) {
                noteControl("unlink", "reason=already-gone");
            }
        }

        static boolean invalidateLocked(Lease current, String reason) {
            if (lease != current) return false;
            lease = null;
            desiredPermission = -1; desiredMedia = -1;
            // Invalidate queued old snapshots before submitting the clear; failed posting cannot revive them.
            if (revision < Long.MAX_VALUE) ++revision;
            unlink(current);
            return postLocked(-1, -1, reason);
        }

        static void destroy(Object owner) {
            synchronized (LOCK) {
                Lease current = lease;
                if (current != null && current.owner == owner) invalidateLocked(current, "service-destroy");
            }
        }
    }


    private SrVehicleAdasProducer() {}

    private static void main(Runnable task) {
        Runnable safe = () -> {
            try { task.run(); }
            catch (Throwable error) { SrStatusBarLog.failure("VEHICLE_LIFECYCLE", error); }
        };
        if (Looper.myLooper() == Looper.getMainLooper()) safe.run(); else MAIN.post(safe);
    }

    private static void note(String stage, String detail) {
        SrStatusBarLog.event("vehicle." + stage, detail);
    }

    public static void onControllerReady(SystemUILibControllerImpl value) {
        main(() -> {
            if (controller == value) return;
            stop(); controller = value; refreshSession();
        });
    }

    public static void onCarConnected(Object owner, CarPropertyManager manager) {
        if (owner == null || manager == null) return;
        main(() -> {
            if (carOwner == owner && connectedManager == manager) return;
            stop(); carOwner = owner; connectedManager = manager; refreshSession();
        });
    }

    public static void onCarDisconnected(Object owner) {
        main(() -> {
            if (carOwner != owner) return;
            stop(); connectedManager = null; carOwner = null; send(SrVehicleAdasMapping.empty());
        });
    }

    /** Existing onFinishInflate-exit hook; the required renderer includes the accepted TSR candidate. */
    public static void onUiReady(ViewGroup root) {
        if (root == null) return;
        main(() -> {
            if (!SrStatusBarViews.isIndependentUiReady(root)) return;
            synchronized (ROOT_LOCK) {
                if (ROOTS.containsKey(root)) return;
                Binding binding = new Binding(root);
                ROOTS.put(root, binding); root.addOnAttachStateChangeListener(binding);
                binding.attached = root.isAttachedToWindow();
            }
            refreshSession();
            if (sourceFrame != null) send(sourceFrame); // Replay truth through current command.
        });
    }

    /** Rollback/disable only removes this producer's binding, not OEM callbacks or the Car connection. */
    public static void onUiUnavailable(View owned) {
        main(() -> {
            List<ViewGroup> remove = new ArrayList<>();
            synchronized (ROOT_LOCK) {
                for (ViewGroup root : ROOTS.keySet())
                    if (root != null && root.findViewById(0x7f0a0045) == owned) remove.add(root);
                for (ViewGroup root : remove) {
                    Binding binding = ROOTS.remove(root);
                    binding.attached = false; binding.epoch++; root.removeOnAttachStateChangeListener(binding);
                }
            }
            refreshSession();
        });
    }

    private static boolean hasAttachedRoot() {
        synchronized (ROOT_LOCK) {
            for (Binding binding : ROOTS.values()) if (binding.attached && binding.root.get() != null) return true;
        }
        return false;
    }

    private static void refreshSession() {
        if (hasAttachedRoot() && connectedManager != null && controller != null) {
            if (running == null) {
                running = new Session(++generation, connectedManager);
                note("session", "start generation=" + generation);
                send(SrVehicleAdasMapping.empty());
                running.start();
            }
        } else {
            stop();
            if (hasAttachedRoot()) send(SrVehicleAdasMapping.empty());
        }
    }

    private static void stop() {
        ++generation; latest = null; sourceFrame = null;
        synchronized (LegacyDisplay.LOCK) { LegacyDisplay.resetRoadLocked("session-stop"); }
        Session old = running; running = null;
        if (old != null) { note("session", "stop generation=" + old.token); old.close(); }
    }

    /** User contract: 0 shows current real state; 1/unknown withdraws all owned slots. */
    public static void onPrimaryChanged(int raw) {
        main(() -> {
            if (primaryCommand == raw) return;
            int before = primaryCommand; primaryCommand = raw;
            note("command", "source=Settings.Global property=primaryShowing before=" + before
                    + " after=" + raw + " userPermission=" + userDisplayPermission
                    + " legacyDisplayRequested=" + legacyDisplayRequested
                    + " effectiveShow=" + effectiveAdasVisible(raw) + " musicCommandUnchanged=true");
            if (sourceFrame != null) send(sourceFrame);
        });
    }

    static void observeRoadLimit(ViewGroup root, String type, String status, int speed, Boolean visible) {
        if (!"type_speedlimit".equals(type) || ORIGIN.get() != null) return;
        try {
            int pid = android.os.Binder.getCallingPid();
            if (android.os.Binder.getCallingUid() != 1000 || pid == android.os.Process.myPid()) {
                note("road-limit.reject", "reason=not-system-peer");
                return;
            }
            synchronized (ROOT_LOCK) {
                Binding binding = ROOTS.get(root);
                if (binding == null || !binding.attached) {
                    note("road-limit.reject", "reason=no-attached-root");
                    return;
                }
            }
            LegacyDisplay.receiveRoad(pid, status, speed, visible);
        } catch (Throwable error) { legacyFailure("ROAD_LIMIT_RECEIVE", error); }
    }

    static long currentVersion() {
        Delivery current = EXECUTING.get();
        return current == null ? -1 : current.version;
    }

    private static void send(SrVehicleAdasMapping.Frame frame) {
        sourceFrame = frame;
        boolean show = effectiveAdasVisible(primaryCommand);
        int road = LegacyDisplay.roadForFrame(frame.noSpeedSign && running != null, show);
        long roadRevision = LegacyDisplay.selectedRevision;
        if (!show) frame = SrVehicleAdasMapping.empty();
        else if (road > 0) frame = frame.withRoadLimit(road);
        if (controller == null || !hasAttachedRoot()) return;
        Delivery delivery = new Delivery(generation, ++version, frame); latest = delivery;
        ORIGIN.set(delivery);
        try {
            if (frame.accCcConflict) note("conflict", "acc-cc both requested; withdraw both until priority is proven");
            for (SrVehicleAdasMapping.Icon icon : frame.icons) {
                String source = road > 0 && "type_speedlimit".equals(icon.type) ? "SR-road" : "CarProperty";
                note("mapped:" + icon.type, "source=" + source + " mappedType=" + icon.type + " status=" + icon.status
                        + ("type_speedlimit".equals(icon.type) ? " roadRevision=" + roadRevision : "")
                        + " number=" + icon.number + " command=" + primaryCommand + " userPermission=" + userDisplayPermission
                        + " legacyDisplayRequested=" + legacyDisplayRequested
                        + " effectiveShow=" + show + " visible=" + icon.visible
                        + " reason=" + (!show ? (userDisplayPermission == 0 ? "user-deny-clear"
                                : userDisplayPermission == -1 && legacyDisplayRequested == 0 ? "legacy-display-clear" : "command-clear")
                                : icon.visible ? "known-state-show" : "state-clear")
                        + " generation=" + generation + " version=" + version);
                controller.notifyAdasIconStatusChange(icon.type, icon.status, icon.number, Boolean.valueOf(icon.visible));
            }
        } finally { ORIGIN.remove(); }
    }

    /** Wrap the existing OEM Runnable before Handler.post; do not replace its icon mapping. */
    public static Runnable guard(ViewGroup root, String type, Runnable original) {
        if (!SrVehicleAdasMapping.owns(type)) return original;
        final Binding binding;
        synchronized (ROOT_LOCK) { binding = ROOTS.get(root); }
        if (binding == null) return original;
        Delivery delivery = ORIGIN.get();
        if (delivery == null) {
            note("external-drop:" + type, "source=external mappedType=" + type + " reason=independent-owner");
            return DROP;
        }
        long uiEpoch = binding.epoch;
        return () -> {
            if (!binding.attached || binding.epoch != uiEpoch || latest != delivery
                    || delivery.generation != generation || !root.isAttachedToWindow()
                    || !SrStatusBarViews.isIndependentUiReady(root)) {
                if ("type_tsrprohibit".equals(type) || "type_speedlimit".equals(type)) {
                    note("sign.cancel:" + type, "version=" + delivery.version + " generation=" + delivery.generation
                            + " reason=" + (latest != delivery ? "superseded" : "inactive-ui-or-generation"));
                }
                return;
            }
            if ("type_accarrow".equals(type) && delivery.frame.arrowUntil != 0
                    && SystemClock.elapsedRealtime() >= delivery.frame.arrowUntil) return;
            Delivery previous = EXECUTING.get(); EXECUTING.set(delivery);
            try { original.run(); }
            finally { if (previous == null) EXECUTING.remove(); else EXECUTING.set(previous); }
        };
    }

    /** Also reject legacy tasks that were queued before onUiReady installed ownership. */
    public static boolean allowRender(ViewGroup root, String type) {
        if (!SrVehicleAdasMapping.owns(type)) return true;
        final Binding binding;
        synchronized (ROOT_LOCK) { binding = ROOTS.get(root); }
        if (binding == null) return true;
        Delivery delivery = EXECUTING.get();
        return binding.attached && delivery != null && delivery == latest
                && delivery.generation == generation;
    }

    private static final class Delivery {
        final long generation, version;
        final SrVehicleAdasMapping.Frame frame;
        Delivery(long generation, long version, SrVehicleAdasMapping.Frame frame) {
            this.generation = generation; this.version = version; this.frame = frame;
        }
    }

    private static final class Binding implements View.OnAttachStateChangeListener {
        final WeakReference<ViewGroup> root;
        volatile boolean attached;
        volatile long epoch;
        Binding(ViewGroup root) { this.root = new WeakReference<>(root); }
        @Override public void onViewAttachedToWindow(View view) {
            attached = true; ++epoch; refreshSession();
            if (sourceFrame != null) send(sourceFrame);
        }
        @Override public void onViewDetachedFromWindow(View view) {
            attached = false; ++epoch; refreshSession();
        }
    }

    private static final class Cell {
        int value = SrVehicleAdasMapping.UNKNOWN;
        long timestamp = -1;
        boolean subscribed;
    }

    private static final class Session implements CarPropertyManager.CarPropertyEventCallback {
        final long token;
        final CarPropertyManager manager;
        final HandlerThread thread = new HandlerThread("SrVehicleAdasRead");
        final Cell[] cells = new Cell[SrVehicleAdasMapping.PROPERTIES.length];
        volatile boolean alive = true;
        Handler worker;
        boolean speedBaseline;
        String arrow;
        long arrowUntil;
        final Runnable expireArrow = () -> safely(() -> { arrow = null; arrowUntil = 0; emit(); });
        Session(long token, CarPropertyManager manager) {
            this.token = token; this.manager = manager;
            for (int i = 0; i < cells.length; i++) cells[i] = new Cell();
        }
        void start() { thread.start(); worker = new Handler(thread.getLooper()); worker.post(this::initialise); }
        void initialise() {
            try {
                List<?> configs = manager.getPropertyList();
                if (configs == null) { note("config", "null-list"); return; }
                for (int i = 0; i < cells.length && alive; i++) {
                    int property = SrVehicleAdasMapping.PROPERTIES[i];
                    CarPropertyConfig config = null;
                    for (Object item : configs) {
                        if (item instanceof CarPropertyConfig && ((CarPropertyConfig) item).getPropertyId() == property) {
                            config = (CarPropertyConfig) item; break;
                        }
                    }
                    if (config == null) { note("unsupported", Integer.toHexString(property)); continue; }
                    if (config.getPropertyType() != Integer.class || !config.isGlobalProperty()
                            || (config.getAccess() & 1) == 0) {
                        note("config-reject", Integer.toHexString(property) + " requires readable global Integer"); continue;
                    }
                    note("config:" + Integer.toHexString(property), "source=CarProperty property=0x"
                            + Integer.toHexString(property) + " access=" + config.getAccess()
                            + " global=" + config.isGlobalProperty() + " type=" + config.getPropertyType().getName());
                    try {
                        // Rate 0 is the existing OEM on-change request. No fake callback or polling loop.
                        cells[i].subscribed = manager.registerCallback(this, property, 0f);
                        if (!cells[i].subscribed) { note("register-reject", Integer.toHexString(property)); continue; }
                        note("registered:" + Integer.toHexString(property), "generation=" + token);
                        accept(manager.getProperty(Integer.class, property, 0), true);
                    } catch (SecurityException denied) {
                        note("permission-denied", Integer.toHexString(property));
                    } catch (RuntimeException unavailable) {
                        note("initial-read-unavailable", Integer.toHexString(property));
                    }
                }
                emit();
            } catch (Throwable error) { SrStatusBarLog.failure("VEHICLE_CONFIG_READ", error); emit(); }
        }
        private int index(int property) {
            for (int i = 0; i < cells.length; i++) if (SrVehicleAdasMapping.PROPERTIES[i] == property) return i;
            return -1;
        }
        @Override public void onChangeEvent(CarPropertyValue value) {
            if (alive && value != null) worker.post(() -> safely(() -> accept(value, false)));
        }
        @Override public void onErrorEvent(int property, int area) {
            if (alive) worker.post(() -> safely(() -> {
                int i = index(property);
                if (!alive || i < 0 || area != 0) return;
                note("property-error:" + Integer.toHexString(property), "generation=" + token);
                invalidate(i); emit();
            }));
        }
        private void safely(Runnable task) {
            if (!alive) return;
            try { task.run(); }
            catch (RuntimeException malformed) {
                for (Cell cell : cells) cell.value = SrVehicleAdasMapping.UNKNOWN;
                clearArrow(); emit();
                SrStatusBarLog.failure("VEHICLE_EVENT", malformed);
            }
        }
        private void invalidate(int i) {
            cells[i].value = SrVehicleAdasMapping.UNKNOWN;
            if (i == SrVehicleAdasMapping.ACC || i == SrVehicleAdasMapping.ACC_SPEED
                    || i == SrVehicleAdasMapping.PILOT || i == SrVehicleAdasMapping.NNP) clearArrow();
        }
        private void clearArrow() {
            speedBaseline = false; arrow = null; arrowUntil = 0; worker.removeCallbacks(expireArrow);
        }
        private void accept(CarPropertyValue sample, boolean initial) {
            if (!alive || sample == null) return;
            int i = index(sample.getPropertyId());
            if (i < 0 || sample.getAreaId() != 0 || !cells[i].subscribed) return;
            Cell cell = cells[i]; long stamp = sample.getTimestamp();
            if (stamp < cell.timestamp) return;
            cell.timestamp = stamp;
            if (sample.getStatus() != CarPropertyValue.STATUS_AVAILABLE || !(sample.getValue() instanceof Integer)) {
                note("sample:" + Integer.toHexString(sample.getPropertyId()),
                        "generation=" + token + " unavailable-or-noninteger");
                invalidate(i); emit(); return;
            }
            int next = (Integer) sample.getValue(), previous = cell.value;
            boolean invalid = (i == SrVehicleAdasMapping.ACC_SPEED || i == SrVehicleAdasMapping.CC_SPEED) && next < 0;
            invalid |= i == SrVehicleAdasMapping.ACC && SrVehicleAdasMapping.accState(next) == SrVehicleAdasMapping.UNKNOWN;
            invalid |= i == SrVehicleAdasMapping.PILOT && SrVehicleAdasMapping.pilotState(next) == SrVehicleAdasMapping.UNKNOWN;
            invalid |= i == SrVehicleAdasMapping.NNP && SrVehicleAdasMapping.nnpState(next) == SrVehicleAdasMapping.UNKNOWN;
            invalid |= i == SrVehicleAdasMapping.CC && (next < 0 || next > 3);
            invalid |= i == SrVehicleAdasMapping.TSR && (next < 0 || next > 8);
            invalid |= i == SrVehicleAdasMapping.LIMIT && (next < 0 || next > 15);
            if (invalid) {
                note("sample:" + Integer.toHexString(sample.getPropertyId()),
                        "generation=" + token + " rejected raw=" + next);
                invalidate(i); emit(); return;
            }
            note("sample:" + Integer.toHexString(sample.getPropertyId()),
                    "source=CarProperty property=0x" + Integer.toHexString(sample.getPropertyId())
                    + " id=" + i + " generation=" + token + " available raw=" + next + " initial=" + initial
                    + " mappedSpeed=" + (i == SrVehicleAdasMapping.LIMIT ? SrVehicleAdasMapping.limitSpeed(next) : -1));
            cell.value = next;
            if (i == SrVehicleAdasMapping.ACC && SrVehicleAdasMapping.accState(next) != 2) clearArrow();
            if (i == SrVehicleAdasMapping.ACC && SrVehicleAdasMapping.accState(previous) != 2) clearArrow();
            if (i == SrVehicleAdasMapping.ACC_SPEED
                    && SrVehicleAdasMapping.accState(cells[SrVehicleAdasMapping.ACC].value) == 2) {
                if (!initial && speedBaseline && previous >= 0 && next != previous) {
                    arrow = next > previous ? "accarrow_up" : "accarrow_down";
                    arrowUntil = SystemClock.elapsedRealtime() + 3000;
                    worker.removeCallbacks(expireArrow); worker.postDelayed(expireArrow, 3000);
                }
                speedBaseline = true;
            }
            // AVAILABLE after an invalid value must be replayed even if its raw integer is unchanged.
            if (next != previous) emit();
        }
        private void emit() {
            if (!alive) return;
            int[] raw = new int[cells.length];
            for (int i = 0; i < cells.length; i++) raw[i] = cells[i].value;
            SrVehicleAdasMapping.Frame frame = SrVehicleAdasMapping.project(raw, arrow, arrowUntil,
                    SystemClock.elapsedRealtime());
            MAIN.post(() -> { if (alive && running == this && generation == token) send(frame); });
        }
        void close() {
            alive = false;
            worker.post(() -> {
                worker.removeCallbacks(expireArrow);
                try { manager.unregisterCallback(this); }
                catch (Throwable gone) { note("unregister-unavailable", "connection already gone"); }
                finally { Arrays.fill(cells, null); thread.quitSafely(); }
            });
        }
    }
}
