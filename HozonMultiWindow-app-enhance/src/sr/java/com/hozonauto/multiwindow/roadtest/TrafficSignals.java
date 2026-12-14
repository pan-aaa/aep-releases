package com.hozonauto.multiwindow.roadtest;

import java.util.Arrays;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

public final class TrafficSignals {
    private static final long TTL = 5000;
    private final int[] car = new int[4];
    private final boolean[] current = new boolean[4];
    private final long[] freshUntil = new long[4];
    private int[] map = new int[4];
    private long[] expiry = new long[4];
    private long[] countdownEnd = new long[4];
    private int inconsistent;
    private long lastStamp, streamDeadline;
    private boolean navigation, hasPoint, cleared;
    private double longitude, latitude;
    String reason = "start";

    public void vehicle(int type, int color, long now) {
        if (type < 1 || type > 3 || color < 0 || color > 3) return;
        int slot = type == 3 ? 3 : 3 - type;
        car[slot] = -color;
        current[slot] = true;
        freshUntil[slot] = now + TTL;
    }

    public static int span(int side, int gap, boolean turn, int[] widths, boolean stacked) {
        int start = turn ? 0 : 1;
        int width = (5 - start) * gap;
        for (int slot = start; slot < 4; slot++) {
            width += stacked ? Math.max(side, widths[slot]) : side + widths[slot];
        }
        return width;
    }

    private boolean reject(String cause) {
        reason = cause;
        return false;
    }

    public boolean receive(String json, int count, boolean clear, boolean navigating, double lon, double lat,
                           long stamp, long wall, long now) {
        boolean empty = clear || count == 0;
        if (stamp <= 0 || stamp < lastStamp || stamp > wall || wall - stamp >= TTL
                || stamp == lastStamp && (!empty || cleared)) return reject("stale");
        int[] next = new int[4];
        long[] ends = new long[4];
        long[] clocks = new long[4];
        int mismatch = 0;
        long arrival = now - (wall - stamp);
        if (!clear) {
            if (json == null || json.length() > 8192 || count < 0 || count > 4) return reject("size");
            try {
                JSONTokener tokens = new JSONTokener(json);
                JSONArray items = new JSONArray(tokens);
                if (tokens.nextClean() != 0 || items.length() != count) return reject("count");
                for (int index = 0; index < count; index++) {
                    JSONObject item = items.getJSONObject(index);
                    if (!(item.opt("dir") instanceof Integer) || !(item.opt("status") instanceof Integer))
                        return reject("type");
                    int slot = item.getInt("dir");
                    int status = item.getInt("status");
                    if (slot < 0 || slot > 3 || next[slot] != 0) return reject("direction");
                    int color = status == 0 ? 1 : status == 1 ? 3 : status == 3 ? 2 : 0;
                    if (color == 0) return reject("color");
                    int seconds = item.opt("countdown") instanceof Integer ? item.getInt("countdown") : 0;
                    if (seconds < 1 || seconds > 999) seconds = 0;
                    Object rawEnd = item.opt("curEndTime");
                    if (rawEnd != null && !(rawEnd instanceof Long || rawEnd instanceof Integer)) return reject("end");
                    long end = item.optLong("curEndTime", 0);
                    if (end < 0) return reject("end");
                    long duration = end > 0 ? end - stamp : seconds == 0 ? TTL : seconds * 1000L;
                    ends[slot] = arrival + Math.min(TTL, duration);
                    if (seconds > 0 && duration > (seconds - 1) * 1000L && duration <= seconds * 1000L)
                        clocks[slot] = arrival + duration;
                    else if (seconds > 0) mismatch |= 1 << slot;
                    next[slot] = color;
                }
            } catch (JSONException malformed) { return reject("json"); }
        }
        boolean restarted = !empty && hasPoint && now >= streamDeadline;
        boolean moved = hasPoint && (lon != longitude || lat != latitude);
        boolean changed = lastStamp != 0 && (navigation != navigating || !empty && (cleared || restarted || moved));
        if (changed) Arrays.fill(current, false);
        if (!empty) { hasPoint = true; longitude = lon; latitude = lat; }
        cleared = empty;
        reason = restarted ? "stream_restart" : changed ? "junction_reset" : empty ? "clear" : "snapshot";
        streamDeadline = arrival + TTL;
        lastStamp = stamp;
        navigation = navigating;
        map = next;
        expiry = ends;
        countdownEnd = clocks;
        inconsistent = mismatch;
        return true;
    }

    String mapObservation(long now) {
        if (lastStamp == 0) return "地图增强灯态 · 等待广播";
        if (cleared) return "地图增强灯态 · 已清屏";
        if (now >= streamDeadline) return "地图增强灯态 · 已断流";
        for (long end : expiry) {
            if (end > now) return "地图增强灯态 · " + ((now - streamDeadline + TTL) / 1000) + " 秒前收到";
        }
        return "地图增强灯态 · 当前相位已结束";
    }

    String decision(long now) {
        int phase = 0, stream = 0, expiredCar = 0, excludedCar = 0;
        for (int slot = 0; slot < 4; slot++) {
            int bit = 1 << slot;
            if (map[slot] != 0 && now >= expiry[slot]) {
                if (expiry[slot] < streamDeadline) phase |= bit;
                else stream |= bit;
            }
            if (car[slot] != 0) {
                if (now >= freshUntil[slot]) expiredCar |= bit;
                else if (!current[slot]) excludedCar |= bit;
            }
        }
        return " mismatch=" + inconsistent + " phaseEnd=" + phase + " streamEnd=" + stream
                + " carEnd=" + expiredCar + " noFusion=" + excludedCar;
    }

    public int[] display(int mode, boolean digits, long now) {
        int[] result = new int[4];
        for (int slot = 0; slot < 4; slot++) {
            int vehicle = mode != 2 && (mode == 3 || current[slot]) && now < freshUntil[slot] ? car[slot] : 0;
            int light = mode != 3 && now < expiry[slot] ? map[slot] : 0;
            if (light == 0 || mode == 1 && vehicle != 0) result[slot] = vehicle;
            else {
                long remaining = countdownEnd[slot] - now;
                int seconds = digits && remaining > 0 ? (int) ((remaining + 999) / 1000) : 0;
                result[slot] = light * 1000 + seconds;
            }
        }
        return result;
    }

    long delay(long now) {
        long wake = Long.MAX_VALUE;
        for (int slot = 0; slot < 4; slot++) {
            if (car[slot] != 0 && freshUntil[slot] > now) wake = Math.min(wake, freshUntil[slot]);
            if (expiry[slot] <= now) continue;
            wake = Math.min(wake, expiry[slot]);
            long remaining = countdownEnd[slot] - now;
            if (remaining > 0) wake = Math.min(wake, now + 1 + (remaining - 1) % 1000);
        }
        return wake == Long.MAX_VALUE ? 0 : wake - now;
    }
}
