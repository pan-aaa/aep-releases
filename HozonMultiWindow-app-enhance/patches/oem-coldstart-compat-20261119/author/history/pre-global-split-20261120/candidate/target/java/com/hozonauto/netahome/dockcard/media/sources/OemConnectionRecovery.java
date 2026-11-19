package com.hozonauto.netahome.dockcard.media.sources;

import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;

/** A real connection may read the restored OEM source without reselecting it. */
public final class OemConnectionRecovery {
    private static final String HOST = "com.hozonauto.netahome.dockcard.media.MediaStatusManager";
    private static final String COMMON = "mIMediaSourceCommonCMDAidlInterface";
    private static final Object LOCK = new Object();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Runnable REFRESH = new Refresh();
    private static long nextGeneration;
    private static volatile Connection connection;
    private static volatile Plan active;
    private static Origin origin;

    private OemConnectionRecovery() { }

    private static final class Origin {
        final String key;
        final long selectionEpoch;
        final int kind;
        Origin(SelectionGuard.Stamp stamp, int value) {
            key = stamp.key; selectionEpoch = stamp.selectionEpoch; kind = value;
        }
        boolean matches(SelectionGuard.Stamp stamp) {
            return selectionEpoch == stamp.selectionEpoch && key.equals(stamp.key);
        }
    }

    private static final class Connection {
        final WeakReference<Object> manager;
        final Object common;
        final IBinder binder;
        final long generation;
        volatile boolean revoked;
        boolean fresh = true; // Read and consumed only on main or under LOCK during card release.
        Connection(Object owner, Object control, IBinder actualBinder, long value) {
            manager = new WeakReference<Object>(owner); common = control;
            binder = actualBinder; generation = value;
        }
    }

    /** Source and setter authorization belong to this exact connection/selection/card capture. */
    public static final class Plan implements Runnable {
        public final int source;
        public final boolean allowReselect;
        public final Object commonControl;
        private final Connection connected;
        private final SelectionGuard.Stamp stamp;
        private final SourceRuntime.CardLease lease;
        private final Object callback;
        private volatile boolean revoked;
        private Plan(Connection value, SelectionGuard.Stamp selected, SourceRuntime.CardLease card,
                     Object sink, boolean reselect) {
            connected = value; stamp = selected; lease = card; callback = sink;
            source = selected.uiId; commonControl = value.common; allowReselect = reselect;
        }
        @Override public void run() {
            Object owner = connected.manager.get();
            if (!current(this, owner)) return;
            try {
                Method worker = owner.getClass().getMethod("recoverConnectedSource", Plan.class);
                worker.invoke(owner, this);
            } catch (ReflectiveOperationException | RuntimeException unavailable) { }
        }
    }

    private static Object singleton() throws ReflectiveOperationException {
        return Class.forName(HOST).getMethod("getInstance").invoke(null);
    }

    /** Only the actual common-control ServiceConnection seam calls this entry. */
    public static void connected(Object owner, Object common) {
        try {
            if (owner == null || owner != singleton() || !(common instanceof IInterface)
                    || SourceDirectory.field(owner, COMMON) != common) return;
            IBinder binder = ((IInterface) common).asBinder();
            if (binder == null || !binder.isBinderAlive()) return;
            final Connection captured;
            synchronized (LOCK) {
                revokePlanLocked();
                if (connection != null) connection.revoked = true;
                captured = new Connection(owner, common, binder, ++nextGeneration);
                connection = captured;
            }
            if (Looper.myLooper() == Looper.getMainLooper()) acceptConnection(captured);
            else MAIN.post(new Connected(captured));
        } catch (ReflectiveOperationException | RuntimeException unavailable) { }
    }

    private static final class Connected implements Runnable {
        final Connection captured;
        Connected(Connection value) { captured = value; }
        @Override public void run() { acceptConnection(captured); }
    }

    private static void acceptConnection(Connection captured) {
        SelectionGuard.main();
        if (connection != captured || !liveConnection(captured)) return;
        SourceRuntime.CardLease lease = SourceRuntime.currentCardLease();
        // A real connection while an existing card is detached grants no later reattach setter.
        if (lease != null && !lease.constructing && !SourceRuntime.cardLeaseCurrent(lease, true))
            captured.fresh = false;
        capture();
    }

    /** Disconnect, explicit unbind, death and replacement revoke immediately, including off main. */
    public static void disconnected(Object owner) {
        try {
            if (owner == null || owner != singleton()) return;
            synchronized (LOCK) {
                Connection old = connection;
                if (old != null && old.manager.get() != owner) return;
                if (old != null) old.revoked = true;
                connection = null; ++nextGeneration; revokePlanLocked();
            }
        } catch (ReflectiveOperationException | RuntimeException unavailable) { }
    }

    static void cardReleased() {
        SelectionGuard.main();
        synchronized (LOCK) {
            revokePlanLocked();
            if (connection != null) connection.fresh = false;
        }
        MAIN.removeCallbacks(REFRESH);
    }

    /** The existing real commit decides origin; a passive same-selection merge preserves it. */
    static void selected(int kind) {
        SelectionGuard.main();
        SelectionGuard.Stamp stamp = SelectionGuard.current();
        if (kind != SelectedObservationOwner.EXPLICIT && kind != SelectedObservationOwner.AUTOMATIC
                && kind != SelectedObservationOwner.RESTORED) return;
        if (kind != SelectedObservationOwner.RESTORED || origin == null || !origin.matches(stamp))
            origin = new Origin(stamp, kind);
        synchronized (LOCK) {
            if (active != null && active.stamp != stamp) revokePlanLocked();
        }
        ready();
    }

    static void ready() {
        SelectionGuard.main();
        MAIN.removeCallbacks(REFRESH); MAIN.post(REFRESH);
    }

    /** Retained legacy lambda descriptor has no authority to create a fresh connection event. */
    public static void readOnlyRefresh(Object owner) {
        try {
            if (owner == null || owner != singleton()) return;
            Connection captured = connection;
            if (captured == null || captured.manager.get() != owner) return;
            synchronized (LOCK) { if (connection == captured) captured.fresh = false; }
            if (Looper.myLooper() == Looper.getMainLooper()) ready();
            else MAIN.post(REFRESH);
        } catch (ReflectiveOperationException | RuntimeException unavailable) { }
    }

    private static final class Refresh implements Runnable {
        @Override public void run() { capture(); }
    }

    private static void capture() {
        SelectionGuard.main();
        Connection captured = connection;
        if (!liveConnection(captured)) return;
        SelectionGuard.Stamp stamp = SelectionGuard.current();
        SourceRuntime.CardLease lease = SourceRuntime.recoveryCardLease(stamp);
        if (lease == null) return; // No fallback source before this card's real restore seam.
        final boolean fresh;
        synchronized (LOCK) {
            if (connection != captured || captured.revoked) return;
            fresh = captured.fresh; captured.fresh = false;
        }
        if (!SourceRuntime.recoveryOemMember(stamp, lease) || origin == null || !origin.matches(stamp)) return;
        Plan previous = active;
        if (previous != null && !previous.revoked && previous.connected == captured
                && previous.stamp == stamp && previous.lease == lease) return;
        Object owner = captured.manager.get();
        try {
            Object callback = SourceDirectory.field(owner, "mIAudioSourceCallback");
            if (callback == null || !liveConnection(captured)) return;
            Plan plan = new Plan(captured, stamp, lease, callback,
                    fresh && origin.kind == SelectedObservationOwner.EXPLICIT);
            SourceDirectory.set(owner, "mCurrentPlaySource", Integer.valueOf(plan.source));
            synchronized (LOCK) {
                if (connection != captured || captured.revoked || !SelectionGuard.accepts(stamp)) return;
                revokePlanLocked(); active = plan;
            }
            Method queue = owner.getClass().getDeclaredMethod("runOnThread", Runnable.class);
            queue.setAccessible(true); queue.invoke(owner, plan);
        } catch (ReflectiveOperationException | RuntimeException unavailable) {
            synchronized (LOCK) { if (active != null && active.connected == captured) revokePlanLocked(); }
        }
    }

    private static void revokePlanLocked() {
        if (active != null) active.revoked = true;
        active = null;
    }

    private static boolean liveConnection(Connection captured) {
        if (captured == null || captured.revoked || captured != connection || !captured.binder.isBinderAlive()) return false;
        Object owner = captured.manager.get();
        try {
            return owner != null && owner == singleton()
                    && Boolean.TRUE.equals(SourceDirectory.field(owner, "mediaConnected"))
                    && SourceDirectory.field(owner, COMMON) == captured.common
                    && ((IInterface) captured.common).asBinder() == captured.binder;
        } catch (ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }

    /** Worker-safe: no mutable directory, helper, View, or membership reads. */
    public static boolean current(Plan plan, Object owner) {
        if (plan == null || owner == null || plan.revoked || active != plan) return false;
        Connection captured = plan.connected, live = connection;
        return captured == live && !captured.revoked && captured.generation == live.generation
                && captured.manager.get() == owner && captured.binder.isBinderAlive()
                && SelectionGuard.accepts(plan.stamp);
    }

    private static boolean mainCurrent(Plan plan) {
        SelectionGuard.main();
        Object owner = plan.connected.manager.get();
        if (!current(plan, owner) || !liveConnection(plan.connected)
                || SourceRuntime.recoveryCardLease(plan.stamp) != plan.lease
                || !SourceRuntime.recoveryOemMember(plan.stamp, plan.lease)) return false;
        try { return SourceDirectory.field(owner, "mIAudioSourceCallback") == plan.callback; }
        catch (ReflectiveOperationException | RuntimeException unavailable) { return false; }
    }

    public static void post(Plan plan, Runnable event) {
        if (plan != null && event != null && current(plan, plan.connected.manager.get()))
            MAIN.post(new UiEvent(plan, event));
    }

    private static final class UiEvent implements Runnable {
        final Plan plan; final Runnable event;
        UiEvent(Plan value, Runnable work) { plan = value; event = work; }
        @Override public void run() { if (mainCurrent(plan)) event.run(); }
    }

    public static void deliver(Plan plan, Object info) {
        if (plan != null && info != null && current(plan, plan.connected.manager.get()))
            MAIN.post(new Delivery(plan, info));
    }

    private static final class Delivery implements Runnable {
        final Plan plan; final Object info;
        Delivery(Plan value, Object snapshot) { plan = value; info = snapshot; }
        @Override public void run() {
            if (!mainCurrent(plan)) return;
            try {
                SourceDirectory.invoke(plan.callback, "onMediaInfoChanged",
                        new Class<?>[]{Class.forName("of.mediaserver.hz.HzMediaInfo")}, info);
            } catch (ReflectiveOperationException | RuntimeException unavailable) { }
        }
    }
}
