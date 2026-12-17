package com.hozonauto.multiwindow.fresh;

import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.SystemClock;
import java.lang.reflect.InvocationTargetException;

final class DriveGear implements ServiceConnection, Runnable {
    static final int PROPERTY = 0x11400400;
    private static volatile DriveGear owner;
    private static long sequence;
    private static volatile Reading last = new Reading("disabled", -1, 0, 0);
    private final Context context;
    private final Handler handler;
    private final int retry;
    private Object client, manager;
    private volatile IBinder service;
    private volatile String connection = "connecting";

    static final class Reading {
        final String state;
        final int raw;
        final long time, window;
        final int observedStatus, observedArea;
        final String observedType, connection;
        Reading(String state, int raw, long time, long window) {
            this(state, raw, time, window, -1, -1, "unknown", state);
        }
        Reading(String state, int raw, long time, long window, int status, int area, String type, String connection) {
            this.state = state;
            this.raw = raw;
            this.time = time;
            this.window = window;
            this.observedStatus = status;
            this.observedArea = area;
            this.observedType = type;
            this.connection = connection;
        }
        boolean current(long now) {
            return window > 0 && raw == 8 && now >= time && now - time < 2200 && this == last;
        }
        org.json.JSONObject observation(long now) throws Exception {
            return new org.json.JSONObject().put("property_id", PROPERTY).put("expected_area", 0)
                    .put("area", observedArea).put("property_status", observedStatus).put("type", observedType)
                    .put("raw", raw).put("state", state).put("read_ms", time)
                    .put("age_ms", time == 0 || now < time ? org.json.JSONObject.NULL : now - time)
                    .put("mapping", "0x11400400:raw8=D").put("connection", connection).put("fresh_drive", current(now));
        }
    }

    static Reading read() { return last; }
    static long window() {
        Reading value = last;
        return RibbonDisplay.enabled(RibbonDisplay.SAMPLE) && value.current(SystemClock.elapsedRealtime()) ? value.window : 0;
    }
    static String status() {
        if (window() > 0) return "已开启，D 挡";
        switch (last.state) {
            case "denied": return "无读挡权限";
            case "connecting": case "not_drive": return "已开启，等待 D 挡";
            default: return "已开启，挡位不可用";
        }
    }

    static synchronized void configure(Context context, boolean enabled) {
        DriveStore.initialize(context);
        DriveGear previous = owner;
        owner = null;
        last = new Reading(enabled ? "connecting" : "disabled", -1, 0, 0);
        if (previous != null) previous.stop(true);
        DriveObservation.health();
        if (!enabled) return;
        HandlerThread worker = new HandlerThread("FreshDriveSignal");
        try {
            worker.start();
            owner = new DriveGear(context.getApplicationContext(), new Handler(worker.getLooper()), 0);
            owner.handler.post(owner);
        } catch (Throwable error) {
            owner = null;
            last = new Reading("start_failed", -1, 0, 0);
            worker.quit();
        }
    }

    private DriveGear(Context context, Handler handler, int retry) {
        this.context = context;
        this.handler = handler;
        this.retry = retry;
    }

    public void onServiceConnected(ComponentName name, IBinder binder) {
        if (owner != this) return;
        if (binder == null || service != null && service != binder) { fail("invalid_service"); return; }
        service = binder;
        connection = "connected";
        handler.removeCallbacks(this);
        handler.post(this);
    }
    public void onServiceDisconnected(ComponentName name) { fail("disconnected"); }

    private void stop(final boolean quit) {
        handler.removeCallbacks(this);
        handler.post(new Runnable() {
            public void run() {
                try { if (client != null) client.getClass().getMethod("disconnect").invoke(client); }
                catch (Throwable ignored) { }
                if (quit) handler.getLooper().quit();
            }
        });
    }

    private void fail(String state) {
        synchronized (DriveGear.class) {
            if (owner != this) return;
            last = new Reading(state, -1, 0, 0);
            boolean again = retry < 3 && !state.equals("denied");
            owner = again ? new DriveGear(context, handler, retry + 1) : null;
            stop(!again);
            if (again) handler.postDelayed(owner, 1000L << retry);
        }
        Diagnostic.gear(state, -1);
    }

    public void run() {
        if (owner != this) return;
        try {
            if (client == null) {
                Class<?> car = Class.forName("android.car.Car");
                client = car.getMethod("createCar", Context.class, ServiceConnection.class, Handler.class)
                        .invoke(null, context, this, handler);
                if (owner != this) return;
                handler.postDelayed(this, 5000);
                car.getMethod("connect").invoke(client);
                return;
            }
            if (service == null || !service.isBinderAlive()) { fail("no_binder"); return; }
            if (manager == null) manager = client.getClass().getMethod("getCarManager", String.class)
                    .invoke(client, "property");
            long started = SystemClock.elapsedRealtime();
            Object result = manager.getClass().getMethod("getProperty", int.class, int.class).invoke(manager, PROPERTY, 0);
            String state = "unavailable";
            int raw = -1;
            int observedStatus = -1, observedArea = -1;
            String observedType = "unknown";
            if (result != null) {
                Class<?> type = result.getClass();
                Object status = type.getMethod("getStatus").invoke(result);
                Object area = type.getMethod("getAreaId").invoke(result);
                observedStatus = status instanceof Integer ? (Integer) status : -1;
                observedArea = area instanceof Integer ? (Integer) area : -1;
                if (Integer.valueOf(0).equals(type.getMethod("getStatus").invoke(result))
                        && Integer.valueOf(PROPERTY).equals(type.getMethod("getPropertyId").invoke(result))
                        && Integer.valueOf(0).equals(type.getMethod("getAreaId").invoke(result))) {
                    Object value = type.getMethod("getValue").invoke(result);
                    observedType = value == null ? "null" : value.getClass().getName();
                    if (value instanceof Integer) {
                        raw = (Integer) value;
                        state = raw == 8 ? "drive" : "not_drive";
                    }
                }
            }
            boolean changed;
            synchronized (DriveGear.class) {
                if (owner != this) return;
                long now = SystemClock.elapsedRealtime();
                if (now - started >= 2200) state = "stale";
                long window = "drive".equals(state) ? (last.current(now) ? last.window : ++sequence) : 0;
                changed = !state.equals(last.state) || window != last.window;
                last = new Reading(state, raw, started, window, observedStatus, observedArea, observedType, connection);
                handler.postDelayed(this, 1000);
            }
            if (changed) Diagnostic.gear(state, raw);
            DriveObservation.health();
        } catch (Throwable error) {
            Throwable cause = error instanceof InvocationTargetException ? error.getCause() : error;
            fail(cause instanceof SecurityException ? "denied" : "read_failed");
        }
    }
}
