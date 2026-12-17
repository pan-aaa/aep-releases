package com.hozonauto.multiwindow.collection;

import android.car.Car;
import android.car.hardware.CarPropertyValue;
import android.car.hardware.property.CarPropertyManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.SystemClock;

final class DriveGearProbe implements ServiceConnection, Runnable {
    private static final int PROPERTY_ID = 0x11400400, DRIVE = 8, MAX_RETRIES = 3;
    private static final long POLL_MS = 1000, EXPIRE_MS = 2200, CONNECT_MS = 5000;
    private static final Reading WRONG_GENERATION = new Reading("wrong_generation");
    private static volatile Reading reading = new Reading("disabled");
    private static long generation = Long.MIN_VALUE;
    private static boolean collecting;
    private static long driveWindow;
    private static DriveGearProbe active;
    private static String reported, permission = "unknown";
    private static String reportedPermission;
    private static long reportedAt;
    private static long permissionAt;

    static final class Reading {
        private final int raw;
        private final long readMs;
        private final long windowId;
        private final String state;
        private final int area, propertyStatus, observedProperty;
        private final String type, permissionSnapshot;
        private final long attemptMs, observedMs;

        private Reading(String reason) { this(-1, -1, reason, 0); }
        private Reading(int value, long elapsed, String reason, long window) {
            this(value, elapsed, reason, window, -1, -1, -1, "unknown", permission, -1, -1);
        }
        private Reading(int value, long elapsed, String reason, long window, int area, int propertyStatus,
                int observedProperty, String type, String permissionSnapshot, long attemptMs, long observedMs) {
            raw = value;
            readMs = elapsed;
            state = reason;
            windowId = window;
            this.area = area;
            this.propertyStatus = propertyStatus;
            this.observedProperty = observedProperty;
            this.type = type;
            this.permissionSnapshot = permissionSnapshot == null ? "unknown" : permissionSnapshot;
            this.attemptMs = attemptMs;
            this.observedMs = observedMs;
        }

        Reading observed(CarPropertyValue value, long started) {
            int actualArea = -1, status = -1, property = -1;
            String valueType = value == null ? "null" : "unknown";
            if (value != null) {
                try { actualArea = value.getAreaId(); } catch (Throwable ignored) { }
                try { status = value.getStatus(); } catch (Throwable ignored) { }
                try { property = value.getPropertyId(); } catch (Throwable ignored) { }
                try {
                    Object rawValue = value.getValue();
                    valueType = rawValue == null ? "null" : rawValue.getClass().getName();
                } catch (Throwable ignored) { }
            }
            return new Reading(raw, readMs, state, windowId, actualArea, status, property, valueType,
                    permission, started, SystemClock.elapsedRealtime());
        }

        boolean inDrive(long now) { return "drive".equals(status(now)); }

        long window(long now) { return inDrive(now) ? windowId : 0; }

        String status(long now) {
            if (readMs >= 0 && (this != reading || now < readMs || now - readMs >= EXPIRE_MS)) return "stale";
            return state;
        }

        String json(long now) {
            String result = status(now);
            return "{\"property_id\":" + PROPERTY_ID + ",\"raw\":" + raw + ",\"state\":\"" + result
                    + "\",\"read_ms\":" + readMs + ",\"drive_eligible\":" + ("drive".equals(result) ? 1 : 0)
                    + ",\"expected_area\":0,\"area\":" + area + ",\"property_status\":" + propertyStatus
                    + ",\"observed_property_id\":" + observedProperty + ",\"type\":\"" + type
                    + "\",\"permission\":\"" + permissionSnapshot + "\",\"attempt_ms\":" + attemptMs
                    + ",\"observed_ms\":" + observedMs + ",\"age_ms\":"
                    + (readMs < 0 || now < readMs ? "null" : Long.toString(now - readMs))
                    + ",\"mapping\":\"0x11400400:raw8=D\",\"metadata_atomic\":false}";
        }
    }

    static synchronized Reading latest(long gen) {
        return gen == generation ? reading : WRONG_GENERATION;
    }

    static synchronized void diagnostic(String phase, long request) {
        try {
            long now = SystemClock.elapsedRealtime();
            String state = reading.status(now);
            String key = generation + ":" + phase + ":" + state + ":" + reading.raw + ":" + reading.permissionSnapshot + ":" + reading.propertyStatus;
            long interval = com.hozonauto.multiwindow.roadtest.RoadTestLog.Archive.remaining() > 0 ? 2000 : 30000;
            if (phase.equals("gear_read") && key.equals(reported) && now >= reportedAt && now - reportedAt < interval) return;
            reported = key; reportedAt = now;
            com.hozonauto.multiwindow.roadtest.RoadTestLog.ssLog("nav_collection", "request=" + request + " generation=" + generation
                    + " phase=" + phase + " state=" + state + " raw=" + reading.raw + " property_id=" + PROPERTY_ID
                    + " property_status=" + reading.propertyStatus + " area=" + reading.area + " type=" + reading.type + " read_ms=" + reading.readMs
                    + " age_ms=" + (reading.readMs < 0 || now < reading.readMs ? -1 : now - reading.readMs)
                    + " permission=" + reading.permissionSnapshot + " drive_window=" + reading.window(now)
                    + " drive_eligible=" + reading.inDrive(now) + " enabled=" + collecting);
        } catch (Throwable ignored) { }
    }

    static synchronized void collection(Context context, boolean enabled, long gen) {
        if (gen < generation || (gen == generation && collecting == enabled)) return;
        generation = gen;
        collecting = enabled;
        permission = "unknown";
        reading = new Reading(enabled ? "connecting" : "disabled");
        diagnostic("gear_control", gen);
        if (active != null) active.close(true);
        active = null;
        if (!enabled) return;
        HandlerThread owner = null;
        try {
            Context app = context == null ? null : context.getApplicationContext();
            if (app == null) {
                reading = new Reading("context_missing");
                diagnostic("gear_failure", gen);
                return;
            }
            owner = new HandlerThread("DriveGearProbe");
            owner.start();
            active = new DriveGearProbe(app, new Handler(owner.getLooper()), 0);
            active.handler.post(active);
        } catch (Throwable failure) {
            active = null;
            reading = new Reading("start_failed");
            diagnostic("gear_failure", gen);
            if (owner != null) owner.quit();
        }
    }

    private final Context app;
    private final Handler handler;
    private final int retries;
    private Car car;
    private CarPropertyManager manager;
    private IBinder binder;

    private DriveGearProbe(Context application, Handler worker, int retryCount) {
        app = application;
        handler = worker;
        retries = retryCount;
    }

    public void onServiceConnected(ComponentName name, IBinder remote) {
        synchronized (DriveGearProbe.class) {
            if (active != this) return;
            if (remote == null || (binder != null && binder != remote)) {
                fail("invalid_binder");
            } else if (binder == null) {
                binder = remote;
                handler.removeCallbacks(this);
                handler.post(this);
            }
        }
    }

    public void onServiceDisconnected(ComponentName name) { fail("disconnected"); }

    public void run() {
        synchronized (DriveGearProbe.class) {
            if (active != this) return;
            handler.removeCallbacks(this);
            if (car == null) handler.postDelayed(this, CONNECT_MS);
            else if (binder == null) {
                fail("connect_timeout");
                return;
            }
        }
        String failureState = "create_failed";
        try {
            if (car == null) {
                car = Car.createCar(app, this, handler);
                synchronized (DriveGearProbe.class) { if (active != this) return; }
                failureState = "connect_failed";
                if (car == null) fail("create_failed");
                else car.connect();
                return;
            }
            failureState = "manager_failed";
            if (manager == null) manager = (CarPropertyManager) car.getCarManager(Car.PROPERTY_SERVICE);
            if (manager == null) {
                fail("manager_missing");
                return;
            }
                boolean granted = app.checkSelfPermission("android.car.permission.CAR_POWERTRAIN") == android.content.pm.PackageManager.PERMISSION_GRANTED;
            synchronized (DriveGearProbe.class) {
                if (active != this) return;
                permission = Boolean.toString(granted);
                long now = SystemClock.elapsedRealtime();
                String key = generation + ":" + permission;
                long interval = com.hozonauto.multiwindow.roadtest.RoadTestLog.Archive.remaining() > 0 ? 2000 : 30000;
                if (!key.equals(reportedPermission) || now < permissionAt || now - permissionAt >= interval) {
                    reportedPermission = key; permissionAt = now;
                    com.hozonauto.multiwindow.roadtest.RoadTestLog.ssLog("nav_collection", "request=" + generation
                            + " phase=powertrain_permission stage=before_read success=" + granted + " count=" + retries);
                }
            }
            failureState = "read_failed";
            long started = SystemClock.elapsedRealtime();
            CarPropertyValue value = manager.getProperty(PROPERTY_ID, 0);
            synchronized (DriveGearProbe.class) {
                if (active != this) return;
                if (value == null || value.getStatus() != 0) reading = new Reading("unavailable");
                else if (value.getPropertyId() != PROPERTY_ID || value.getAreaId() != 0) reading = new Reading("wrong_property");
                else if (!(value.getValue() instanceof Integer)) reading = new Reading("wrong_type");
                else {
                    int raw = (Integer) value.getValue();
                    if (raw == DRIVE && !reading.inDrive(SystemClock.elapsedRealtime())) driveWindow++;
                    reading = new Reading(raw, started, raw == DRIVE ? "drive" : "not_drive", driveWindow);
                }
                reading = reading.observed(value, started);
                diagnostic("gear_read", generation);
                handler.postDelayed(this, POLL_MS);
            }
            NavCollector.gearChanged();
        } catch (SecurityException denied) {
            fail("permission_denied");
        } catch (Throwable failure) {
            fail(failureState);
        }
    }

    private void fail(String reason) {
        synchronized (DriveGearProbe.class) {
            if (active != this) return;
            if ("permission_denied".equals(reason)) permission = "false";
            reading = new Reading(reason);
            diagnostic("gear_failure", generation);
            boolean retry = retries < MAX_RETRIES;
            handler.post(new Runnable() { public void run() { NavCollector.gearChanged(); } });
            close(!retry);
            active = retry ? new DriveGearProbe(app, handler, retries + 1) : null;
            if (retry) handler.postDelayed(active, POLL_MS << retries);
        }
    }

    private void close(final boolean stop) {
        handler.removeCallbacks(this);
        handler.post(new Runnable() {
            public void run() {
                try {
                    if (car != null) car.disconnect();
                } catch (Throwable ignored) {
                } finally {
                    manager = null;
                    car = null;
                    if (stop) handler.getLooper().quit();
                }
            }
        });
    }
}
