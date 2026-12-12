package com.hozonauto.multiwindow.roadtest;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import com.hozonauto.commonbase.utils.CarConfig;
import java.util.ArrayList;
import java.util.LinkedHashMap;

/** EP32 legacy display transport only. No vehicle property writes or ADAS value mapping. */
public final class LegacySrUiConnection {
    private static final String DESCRIPTOR = "com.hozonauto.systemuilib.ISystemUIAidlInterface";
    private static final String PACKAGE = "com.hozonauto.systemui";
    private static final String SERVICE = "com.hozonauto.systemui.service.SystemUILibService";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final boolean[] KNOWN = new boolean[5];
    private static final boolean[] AVAILABLE = new boolean[5];
    private static final int[] OBSERVED_RAW = new int[5];
    private static final boolean[] VALIDATED = new boolean[5];
    private static final int[] VALIDATED_RAW = new int[5];
    private static final boolean[] SPEED_KNOWN = new boolean[2];
    private static final int DESKTOP_ROAD_SPEED = 101;
    private static final int DESKTOP_CAMERA_LIMIT = 102;
    private static final int DESKTOP_OVER_LIMIT = 103;
    private static final int DESKTOP_ARROW = 104;
    private static final int DESKTOP_ACC_SPEED = 105;
    private static boolean limitSnapshotKnown;
    private static boolean limitKnown;
    private static int limitSpeed = -1;
    private static boolean limitVisible;
    private static boolean cameraKnown;
    private static boolean cameraLimit;
    private static boolean exceedKnown;
    private static boolean overLimit;
    private static boolean arrowSnapshotKnown;
    private static boolean arrowSpeedKnown;
    private static int arrowSpeed = -1;
    private static boolean arrowVisible;
    private static String arrowStatus;
    // Original display requests, in their last-occurrence order; not an ADAS state machine.
    private static final LinkedHashMap<String, Request> CACHE = new LinkedHashMap<String, Request>();
    private static Context app;
    private static Context owner;
    private static volatile boolean managerActive;
    private static volatile int generation;
    private static Link link;
    private static Runnable retry;
    private static int retryDelay = 3000;

    private LegacySrUiConnection() {}

    private static void diagnosticEvent(String tag, String event, int generation) {
        try {
            RoadTestLog.ssLog(tag, "event=" + event + " generation=" + generation);
        } catch (Throwable ignored) {}
    }

    private static void diagnosticBool(String tag, String event, int generation, String key, boolean value) {
        try {
            RoadTestLog.ssLog(tag, "event=" + event + " generation=" + generation + " " + key + "=" + value);
        } catch (Throwable ignored) {}
    }

    private static void diagnosticInt(String tag, String event, int generation, String key, int value) {
        try {
            RoadTestLog.ssLog(tag, "event=" + event + " generation=" + generation + " " + key + "=" + value);
        } catch (Throwable ignored) {}
    }

    private static void diagnosticReason(String tag, String event, int generation, String reason) {
        try {
            RoadTestLog.ssLog(tag, "event=" + event + " generation=" + generation + " reason=" + reason);
        } catch (Throwable ignored) {}
    }

    private static void diagnosticRetry(int generation, int delayMs, boolean accepted) {
        try {
            RoadTestLog.ssLog("sr_conn", "event=retry_post_return generation=" + generation + " delay_ms=" + delayMs + " accepted=" + accepted);
        } catch (Throwable ignored) {}
    }

    private static void diagnosticStepOp(String tag, String event, int generation, String step, int op) {
        try {
            RoadTestLog.ssLog(tag, "event=" + event + " generation=" + generation + " step=" + step + " op=" + op);
        } catch (Throwable ignored) {}
    }



    // Diagnostic state never participates in transport decisions. Races can duplicate a log only.
    private static volatile String diagnosticGateLast;
    private static volatile int diagnosticHandlesLast = -1;

    private static void diagnosticGate(boolean wanted, String reason, int preference) {
        try {
            String detail = "wanted=" + wanted + " reason=" + reason + " managerActive=" + managerActive
                    + " ownerPresent=" + (owner != null) + " appPresent=" + (app != null)
                    + " ownerId=" + System.identityHashCode(owner) + " generation=" + generation
                    + " adas_always_on=" + (preference < 0 ? "not_read_short_circuit" : Integer.toString(preference));
            if (!detail.equals(diagnosticGateLast)) {
                RoadTestLog.ssLog("sr_gate", detail);
                diagnosticGateLast = detail;
            }
        } catch (Throwable ignored) {}
    }

    private static void diagnosticLink(String event, Link eventLink) {
        try {
            RoadTestLog.ssLog("sr_conn", "event=" + event + " generation=" + generation
                    + " eventLink=" + System.identityHashCode(eventLink)
                    + " currentLink=" + System.identityHashCode(link) + " isCurrent=" + (eventLink == link));
        } catch (Throwable ignored) {}
    }

    public static boolean handlesLegacy() {
        boolean ep32 = CarConfig.isEp32();
        boolean mapFullScreen = ep32 && CarConfig.isMapFullScreenEnable();
        try {
            int state = ep32 ? (mapFullScreen ? 2 : 1) : 0;
            if (state != diagnosticHandlesLast) {
                RoadTestLog.ssLog("sr_conn", "event=handles_legacy ep32=" + ep32
                        + " mapFullScreen=" + (ep32 ? Boolean.toString(mapFullScreen) : "not_read_short_circuit")
                        + " returned=" + (ep32 && !mapFullScreen));
                diagnosticHandlesLast = state;
            }
        } catch (Throwable ignored) {}
        return ep32 && !mapFullScreen;
    }

    private static void main(Runnable task) {
        if (Looper.myLooper() == Looper.getMainLooper()) task.run();
        else MAIN.post(task);
    }

    public static void managerStarted() {
        if (handlesLegacy()) main(new Runnable() { public void run() {
            managerActive = true;
            try { diagnosticEvent("sr_conn", "manager_started", generation); } catch (Throwable ignored) {}
            sync();
        } });
    }

    public static void managerStopped() {
        if (handlesLegacy()) main(new Runnable() { public void run() {
            generation++;
            managerActive = false;
            try { diagnosticEvent("sr_conn", "manager_stopped", generation); } catch (Throwable ignored) {}
            if (link != null && link.remote != null) {
                wire(link.remote, 6, null, null, 0);
                wireAll(link.remote, "type_speedlimit", "sl1;c=u;e=u", 0, false);
                wireAll(link.remote, "type_accarrow", null, -1, false);
            }
            disconnect(true);
            CACHE.clear();
            for (int i = 0; i < KNOWN.length; i++) { KNOWN[i] = false; AVAILABLE[i] = false; VALIDATED[i] = false; }
            for (int i = 0; i < SPEED_KNOWN.length; i++) SPEED_KNOWN[i] = false;
            clearDesktopSnapshots();
        } });
    }

    public static void start(final Context activity) {
        if (handlesLegacy() && activity != null) main(new Runnable() { public void run() {
            owner = activity;
            app = activity.getApplicationContext();
            try { diagnosticEvent("sr_conn", "activity_start", generation); } catch (Throwable ignored) {}
            sync();
        } });
    }

    public static void stop(final Context activity) {
        if (handlesLegacy()) main(new Runnable() { public void run() {
            try { diagnosticEvent("sr_conn", "activity_stop", generation); } catch (Throwable ignored) {}
            if (owner != activity) return;
            disconnect(true);
            owner = null;
            app = null;
        } });
    }

    public static void refresh(final Context activity) {
        if (handlesLegacy()) main(new Runnable() { public void run() {
            if (activity != null && owner == null) {
                owner = activity;
                app = activity.getApplicationContext();
            }
            try { diagnosticEvent("sr_conn", "refresh", generation); } catch (Throwable ignored) {}
            sync();
            if (link != null && link.remote != null && wanted()) replay(link);
        } });
    }

    private static boolean wanted() {
        // Preserve the original short-circuit order and the single preference read.
        if (!managerActive) { diagnosticGate(false, "manager_inactive", -1); return false; }
        if (owner == null) { diagnosticGate(false, "owner_missing", -1); return false; }
        if (app == null) { diagnosticGate(false, "app_missing", -1); return false; }
        boolean enabled = app.getSharedPreferences("roadtest_sp", 0).getBoolean("adas_always_on", true);
        diagnosticGate(enabled, enabled ? "all_passed" : "preference_disabled", enabled ? 1 : 0);
        return enabled;
    }

    private static void sync() {
        if (!wanted()) {
            try { diagnosticEvent("sr_conn", "sync_gate_blocked", generation); } catch (Throwable ignored) {}
            disconnect(true);
            return;
        }
        try { diagnosticEvent("sr_conn", "sync_gate_passed", generation); } catch (Throwable ignored) {}
        if (link != null) {
            try { diagnosticEvent("sr_conn", "sync_existing_link", generation); } catch (Throwable ignored) {}
            return;
        }
        cancelRetry();
        final Link next = new Link(app);
        link = next;
        diagnosticLink("bind_attempt", next);
        try {
            Intent intent = new Intent("hozon.intent.bind.SYSTEMUILIBSERVICE");
            intent.setPackage(PACKAGE);
            intent.setComponent(new ComponentName(PACKAGE, SERVICE));
            next.bound = next.context.bindService(intent, next, Context.BIND_AUTO_CREATE);
            try { diagnosticBool("sr_conn", "bind_return", generation, "bound", next.bound); } catch (Throwable ignored) {}
            if (!next.bound) { fail(next); return; }
            next.timeout = new Runnable() { public void run() {
                if (link == next && next.remote == null) {
                    try { diagnosticEvent("sr_conn", "bind_timeout", generation); } catch (Throwable ignored) {}
                    fail(next);
                }
            } };
            MAIN.postDelayed(next.timeout, 10000);
        } catch (RuntimeException deniedOrMissing) {
            try { diagnosticReason("sr_conn", "bind_exception", generation, "runtime_exception"); } catch (Throwable ignored) {}
            fail(next);
        }
    }

    private static void cancelRetry() {
        if (retry != null) MAIN.removeCallbacks(retry);
        retry = null;
    }

    private static void disconnect(boolean hide) {
        cancelRetry();
        Link old = link;
        if (old == null) return;
        link = null; // Reject late callbacks before calling framework code.
        diagnosticLink("disconnect_old", old);
        if (old.timeout != null) MAIN.removeCallbacks(old.timeout);
        if (old.readyReplay != null) MAIN.removeCallbacks(old.readyReplay);
        if (hide && old.remote != null) wire(old.remote, 6, null, null, 0);
        if (old.remote != null) old.remote.unlinkToDeath(old, 0);
        old.remote = null;
        if (old.bound) {
            old.bound = false;
            try { old.context.unbindService(old); } catch (RuntimeException alreadyGone) { /* registration is cleared */ }
        }
    }

    private static void fail(Link failed) {
        if (link != failed) {
            return;
        }
        disconnect(false);
        if (!wanted()) {
            try { diagnosticEvent("sr_conn", "retry_suppressed", generation); } catch (Throwable ignored) {}
            return;
        }
        retry = new Runnable() { public void run() {
            retry = null;
            sync();
        } };
        int retryDelayMs = retryDelay;
        boolean retryPosted = MAIN.postDelayed(retry, retryDelayMs);
        try { diagnosticRetry(generation, retryDelayMs, retryPosted); } catch (Throwable ignored) {}
        retryDelay = Math.min(30000, retryDelay * 2);
    }

    private static final class Link implements ServiceConnection, IBinder.DeathRecipient {
        final Context context;
        boolean bound;
        IBinder remote;
        Runnable timeout;
        Runnable readyReplay;
        Link(Context context) { this.context = context; }
        public void onServiceConnected(final ComponentName name, final IBinder binder) {
            main(new Runnable() { public void run() {
                if (link != Link.this) {
                    return;
                }
                if (!wanted()) {
                    try { diagnosticEvent("sr_conn", "callback_rejected_gate", generation); } catch (Throwable ignored) {}
                    disconnect(true);
                    return;
                }
                if (binder == null || name == null || !PACKAGE.equals(name.getPackageName())
                    || !SERVICE.equals(name.getClassName())) {
                    try { diagnosticReason("sr_conn", "callback_rejected", generation, "component_or_binder"); } catch (Throwable ignored) {}
                    fail(Link.this);
                    return;
                }
                try {
                    if (!DESCRIPTOR.equals(binder.getInterfaceDescriptor())) {
                        try { diagnosticReason("sr_conn", "callback_rejected", generation, "descriptor"); } catch (Throwable ignored) {}
                        fail(Link.this);
                        return;
                    }
                    if (remote == binder) return;
                    if (remote != null) remote.unlinkToDeath(Link.this, 0);
                    binder.linkToDeath(Link.this, 0);
                    remote = binder;
                    if (timeout != null) MAIN.removeCallbacks(timeout);
                    retryDelay = 3000;
                    try { diagnosticEvent("sr_conn", "callback_connected_validated", generation); } catch (Throwable ignored) {}
                    replay(Link.this);
                    // The legacy service has no callback-ready acknowledgement. Two bounded
                    // replays cover view creation; there is no polling or permanent logger.
                    readyReplay = new Runnable() {
                        int remaining = 2;
                        public void run() {
                            if (link != Link.this || !wanted() || remote == null) return;
                            replay(Link.this);
                            if (--remaining > 0 && link == Link.this) MAIN.postDelayed(this, 750);
                        }
                    };
                    if (link == Link.this) MAIN.postDelayed(readyReplay, 250);
                } catch (RemoteException dead) {
                    try { diagnosticReason("sr_conn", "callback_remote_exception", generation, "remote_exception"); } catch (Throwable ignored) {}
                    fail(Link.this);
                }
            } });
        }
        public void onServiceDisconnected(ComponentName name) {
            try { diagnosticLink("service_disconnected", Link.this); } catch (Throwable ignored) {}
            lost();
        }
        public void onBindingDied(ComponentName name) {
            try { diagnosticLink("binding_died", Link.this); } catch (Throwable ignored) {}
            lost();
        }
        public void onNullBinding(ComponentName name) {
            try { diagnosticLink("null_binding", Link.this); } catch (Throwable ignored) {}
            lost();
        }
        public void binderDied() {
            try { diagnosticLink("binder_died", Link.this); } catch (Throwable ignored) {}
            lost();
        }
        private void lost() { main(new Runnable() { public void run() { fail(Link.this); } }); }
    }

    private static int index(String type) {
        if ("type_acc".equals(type)) return 0;
        if ("type_pilot".equals(type)) return 1;
        if ("type_nnp".equals(type)) return 2;
        if ("type_cc".equals(type)) return 3;
        if ("type_adas".equals(type)) return 4;
        return -1;
    }

    /** Called only by the original live DrivingStatusHelper update methods, never its ctor/replay. */
    public static void realState(final int event, final int raw) {
        if (!handlesLegacy() || !managerActive) return;
        final int observedGeneration = generation;
        main(new Runnable() { public void run() {
            if (!managerActive || observedGeneration != generation) return;
            int i = event == 1000 ? 0 : event == 2000 ? 1 : event == 3000 ? 2 : event == 4000 ? 3 : event == 4002 ? 4 : -1;
            if (i < 0) return;
            int max = i == 0 ? 7 : i == 1 ? 5 : i == 2 ? 6 : i == 3 ? 3 : 1;
            KNOWN[i] = AVAILABLE[i] && OBSERVED_RAW[i] == raw && raw >= 0 && raw <= max;
            if (KNOWN[i]) { VALIDATED[i] = true; VALIDATED_RAW[i] = raw; }
            if (raw < 0 || raw > max) {
                VALIDATED[i] = false;
                for (String key : new ArrayList<String>(CACHE.keySet())) {
                    Request value = CACHE.get(key);
                    if (index(value.type) == i) CACHE.remove(key);
                }
            }
        } });
    }

    /** Availability is observed before OEM value de-duplication; OEM processing is unchanged. */
    public static void observedProperty(Object property) {
        if (!handlesLegacy() || property == null) return;
        try {
            Class<?> cls = property.getClass();
            final int id = ((Integer) cls.getMethod("getPropertyId").invoke(property)).intValue();
            final int state = id == 0x21400830 ? 0 : id == 0x214008f4 ? 1
                : id == 0x21400844 ? 2 : id == 0x21400695 ? 3 : id == 0x214009c9 ? 4 : -1;
            if (state < 0 && id != 0x21400836 && id != 0x21400696) return;
            boolean valid = false; int raw = 0;
            try {
                Object value = cls.getMethod("getValue").invoke(property);
                valid = ((Integer) cls.getMethod("getStatus").invoke(property)).intValue() == 0 && value instanceof Integer;
                if (valid) raw = ((Integer) value).intValue();
            } catch (Exception unavailable) { /* Known property with unreadable status is unavailable. */ }
            final boolean available = valid;
            final int sample = raw;
            final int observedGeneration = generation;
            main(new Runnable() { public void run() {
                if (!managerActive || observedGeneration != generation) return;
                if (state >= 0) {
                    boolean wasKnown = KNOWN[state];
                    // A different raw sample cannot authorize requests from the previous raw.
                    // Keep same-raw requests across availability loss for exact recovery only.
                    if (available && VALIDATED[state] && VALIDATED_RAW[state] != sample) {
                        for (String key : new ArrayList<String>(CACHE.keySet())) {
                            if (index(CACHE.get(key).type) == state) CACHE.remove(key);
                        }
                    }
                    AVAILABLE[state] = available;
                    OBSERVED_RAW[state] = sample;
                    KNOWN[state] = available && VALIDATED[state] && VALIDATED_RAW[state] == sample;
                    if (wasKnown && !KNOWN[state] && wanted() && link != null && link.remote != null) {
                        String[] types = {"type_acc", "type_pilot", "type_nnp", "type_cc", "type_adas"};
                        if (!wire(link.remote, 5, types[state], null, 0)) fail(link);
                    }
                    // Same raw value after availability recovery may be swallowed by the OEM
                    // de-duplicator. Replay only previously validated original display requests.
                    if (!wasKnown && KNOWN[state] && wanted() && link != null && link.remote != null) replay(link);
                } else {
                    int i = id == 0x21400836 ? 0 : 1;
                    SPEED_KNOWN[i] = available;
                    if (!available) CACHE.remove((i == 0 ? "type_acc" : "type_cc") + ":4");
                }
            } });
        } catch (Exception unknownSample) { /* unknown remains unsent */ }
    }

    private static final class Request implements Runnable {
        final int op, number;
        final String type, status;
        final boolean value;
        final int desktopGeneration;
        Request(int op, String type, String status, int number) {
            this(op, type, status, number, false, -1);
        }
        Request(int op, String type, String status, int number, boolean value, int desktopGeneration) {
            this.op = op; this.type = type; this.status = status; this.number = number;
            this.value = value; this.desktopGeneration = desktopGeneration;
        }
        public void run() {
            if (op >= DESKTOP_ROAD_SPEED && op <= DESKTOP_ACC_SPEED)
                applyDesktopRequest(this);
        }
    }

    private static boolean capture(final Request request) {
        if (!handlesLegacy()) return false;
        main(new Runnable() { public void run() {
            int i = index(request.type);
            if (i < 0 || !KNOWN[i]) return;
            if (request.op == 4 && !(i == 0 && SPEED_KNOWN[0] || i == 3 && SPEED_KNOWN[1])) return;
            String key = request.type + ":" + request.op;
            CACHE.remove(key);
            CACHE.put(key, request);
            if (wanted() && link != null && link.remote != null) send(link, request);
        } });
        return true;
    }

    public static boolean status(String type, String status, boolean visible) {
        return capture(new Request(3, type, status, visible ? 1 : 0));
    }
    public static boolean visible(String type, boolean visible) {
        return capture(new Request(5, type, null, visible ? 1 : 0));
    }
    public static boolean speed(String type, int speed) {
        return capture(new Request(4, type, null, speed));
    }
    public static boolean container(boolean requested) {
        // The old map callback must not override the current saved SR preference.
        if (!handlesLegacy()) return false;
        main(new Runnable() { public void run() { sync(); } });
        return true;
    }

    private static String triState(boolean known, boolean value) {
        return !known ? "u" : value ? "1" : "0";
    }

    private static String speedLimitStatus() {
        return "sl1;c=" + triState(cameraKnown, cameraLimit) + ";e=" + triState(exceedKnown, overLimit);
    }

    private static void clearDesktopSnapshots() {
        limitSnapshotKnown = false;
        limitKnown = false;
        limitSpeed = -1;
        limitVisible = false;
        cameraKnown = false;
        cameraLimit = false;
        exceedKnown = false;
        overLimit = false;
        arrowSnapshotKnown = false;
        arrowSpeedKnown = false;
        arrowSpeed = -1;
        arrowVisible = false;
        arrowStatus = null;
    }

    private static boolean sendSpeedLimitSnapshot(Link target) {
        if (link != target || !wanted() || target.remote == null) return false;
        boolean ok = wireAll(target.remote, "type_speedlimit", speedLimitStatus(),
            limitKnown ? limitSpeed : -1, limitVisible && limitKnown && limitSpeed > 0);
        if (!ok) fail(target);
        return ok;
    }

    private static boolean sendArrowSnapshot(Link target) {
        if (link != target || !wanted() || target.remote == null) return false;
        boolean ok = wireAll(target.remote, "type_accarrow", arrowStatus, -1,
            arrowVisible && arrowSpeedKnown);
        if (!ok) fail(target);
        return ok;
    }

    public static void roadSpeedLimit(int speed) {
        if (handlesLegacy()) main(new Request(DESKTOP_ROAD_SPEED, null, null, speed, false, generation));
    }

    public static void cameraLimit(boolean value) {
        if (handlesLegacy()) main(new Request(DESKTOP_CAMERA_LIMIT, null, null, 0, value, generation));
    }

    public static void overLimit(int instructValue) {
        if (handlesLegacy()) main(new Request(DESKTOP_OVER_LIMIT, null, null, instructValue, false, generation));
    }

    private static boolean validArrow(String status) {
        return "accarrow_up".equals(status) || "accarrow_down".equals(status);
    }

    public static void accArrow(String status, boolean visible) {
        if (!handlesLegacy() || (visible ? !validArrow(status) : status != null && !validArrow(status))) return;
        main(new Request(DESKTOP_ARROW, null, status, 0, visible, generation));
    }

    public static void accSpeed(String value) {
        if (handlesLegacy() && value != null && value.length() != 0)
            main(new Request(DESKTOP_ACC_SPEED, null, value, 0, false, generation));
    }

    private static void applyDesktopRequest(Request request) {
        if (!managerActive || request.desktopGeneration != generation) return;
        boolean arrow = request.op == DESKTOP_ARROW || request.op == DESKTOP_ACC_SPEED;
        if (request.op == DESKTOP_ROAD_SPEED) {
            if (request.number >= 0) {
                limitKnown = true;
                limitSpeed = request.number;
                limitVisible = request.number > 0;
            }
            limitSnapshotKnown = true;
        } else if (request.op == DESKTOP_CAMERA_LIMIT) {
            cameraKnown = true;
            cameraLimit = request.value;
            limitSnapshotKnown = true;
        } else if (request.op == DESKTOP_OVER_LIMIT) {
            exceedKnown = true;
            overLimit = request.number > 0;
            limitSnapshotKnown = true;
        } else if (request.op == DESKTOP_ARROW) {
            arrowStatus = request.status;
            arrowVisible = request.value;
            arrowSnapshotKnown = true;
        } else if (request.op == DESKTOP_ACC_SPEED) {
            final int speed;
            try { speed = Integer.parseInt(request.status); }
            catch (NumberFormatException invalid) { return; }
            if (speed < 0) return;
            boolean changed = false;
            if (!arrowSpeedKnown) {
                arrowSpeedKnown = true;
                arrowVisible = false;
                arrowStatus = null;
                changed = true;
            } else if (speed != arrowSpeed) {
                arrowVisible = true;
                arrowStatus = speed > arrowSpeed ? "accarrow_up" : "accarrow_down";
                changed = true;
            }
            arrowSpeed = speed;
            if (changed) arrowSnapshotKnown = true;
            else return;
        }
        if (!wanted() || link == null || link.remote == null) return;
        if (arrow) { if (arrowSnapshotKnown) sendArrowSnapshot(link); }
        else if (limitSnapshotKnown) sendSpeedLimitSnapshot(link);
    }

    private static boolean send(Link target, Request request) {
        if (link != target || !wanted() || target.remote == null) return false;
        boolean ok = wire(target.remote, request.op, request.type, request.status, request.number);
        if (ok && request.op == 3) ok = wire(target.remote, 5, request.type, null, request.number);
        if (!ok) fail(target);
        return ok;
    }

    private static void replay(Link target) {
        if (link != target || !wanted() || target.remote == null) {
            try { diagnosticReason("sr_replay", "skip", generation, "link_gate_or_remote_missing"); } catch (Throwable ignored) {}
            return;
        }
        try { diagnosticEvent("sr_replay", "begin", generation); } catch (Throwable ignored) {}
        if (!wire(target.remote, 6, null, null, 0)) {
            try { diagnosticReason("sr_replay", "failure", generation, "initial_hide"); } catch (Throwable ignored) {}
            fail(target);
            return;
        }
        if (!wireAll(target.remote, "type_speedlimit", "sl1;c=u;e=u", 0, false)) {
            try { diagnosticReason("sr_replay", "failure", generation, "clear_speedlimit"); } catch (Throwable ignored) {}
            fail(target);
            return;
        }
        if (!wireAll(target.remote, "type_accarrow", null, -1, false)) {
            try { diagnosticReason("sr_replay", "failure", generation, "clear_accarrow"); } catch (Throwable ignored) {}
            fail(target);
            return;
        }
        for (Request request : new ArrayList<Request>(CACHE.values())) {
            int i = index(request.type);
            if (i < 0 || !KNOWN[i]) {
                if (!wire(target.remote, 5, request.type, null, 0)) {
                    try { diagnosticStepOp("sr_replay", "failure", generation, "unknown_request", request.op); } catch (Throwable ignored) {}
                    fail(target);
                    return;
                }
                continue;
            }
            if (request.op == 4 && !(i == 0 && SPEED_KNOWN[0] || i == 3 && SPEED_KNOWN[1])) continue;
            if (!send(target, request)) {
                try { diagnosticStepOp("sr_replay", "failure", generation, "request", request.op); } catch (Throwable ignored) {}
                return;
            }
        }
        if (limitSnapshotKnown && !sendSpeedLimitSnapshot(target)) {
            try { diagnosticReason("sr_replay", "failure", generation, "speedlimit_snapshot"); } catch (Throwable ignored) {}
            return;
        }
        if (arrowSnapshotKnown && !sendArrowSnapshot(target)) {
            try { diagnosticReason("sr_replay", "failure", generation, "accarrow_snapshot"); } catch (Throwable ignored) {}
            return;
        }
        if (link == target && wanted()) {
            if (!wire(target.remote, 6, null, null, 1)) {
                try { diagnosticBool("sr_replay", "final_show", generation, "returned", false); } catch (Throwable ignored) {}
                fail(target);
            } else {
                try { diagnosticBool("sr_replay", "final_show", generation, "returned", true); } catch (Throwable ignored) {}
            }
        } else {
            try { diagnosticReason("sr_replay", "final_show_skipped", generation, "link_or_gate"); } catch (Throwable ignored) {}
        }
    }

    private static boolean wireAll(IBinder binder, String type, String status, int speed, boolean visible) {
        Parcel input = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            input.writeInterfaceToken(DESCRIPTOR);
            input.writeString(type);
            input.writeString(status);
            input.writeInt(speed);
            input.writeInt(visible ? 1 : 0);
            if (!binder.transact(1, input, reply, 0)) {
                try { diagnosticInt("sr_tx", "transact_false", generation, "wireAll_code", 1); } catch (Throwable ignored) {}
                return false;
            }
            reply.readException();
            return true;
        } catch (RemoteException failed) {
            try { diagnosticReason("sr_tx", "remote_exception", generation, "wireAll"); } catch (Throwable ignored) {}
            return false;
        }
        catch (RuntimeException rejected) {
            try { diagnosticReason("sr_tx", "runtime_exception", generation, "wireAll"); } catch (Throwable ignored) {}
            return false;
        }
        finally { reply.recycle(); input.recycle(); }
    }

    private static boolean wire(IBinder binder, int code, String type, String status, int number) {
        Parcel input = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            input.writeInterfaceToken(DESCRIPTOR);
            if (code != 6) input.writeString(type);
            if (code == 3) input.writeString(status);
            else input.writeInt(number);
            if (!binder.transact(code, input, reply, 0)) {
                try { diagnosticInt("sr_tx", "transact_false", generation, "wire_code", code); } catch (Throwable ignored) {}
                return false;
            }
            reply.readException();
            return true;
        } catch (RemoteException failed) {
            try { diagnosticReason("sr_tx", "remote_exception", generation, "wire"); } catch (Throwable ignored) {}
            return false;
        }
        catch (RuntimeException rejected) {
            try { diagnosticReason("sr_tx", "runtime_exception", generation, "wire"); } catch (Throwable ignored) {}
            return false;
        }
        finally { reply.recycle(); input.recycle(); }
    }
}
