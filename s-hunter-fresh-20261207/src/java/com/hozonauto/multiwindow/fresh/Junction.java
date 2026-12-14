package com.hozonauto.multiwindow.fresh;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

public final class Junction {
    private static final int VALID_MS = 5000;
    private static final int[] DIRECTION = {0, 2, 1, 3};
    private final int[] recognized = new int[4];
    private final long[] detected = new long[4];
    private int eligible;
    private Phase[] phases = new Phase[4];
    private long newest;
    private boolean guiding, hasPoint, flushed;
    private double east, north;
    int outcome;

    private static final class Phase {
        final int hue, seconds;
        final long start, until;

        Phase(JSONObject light, long sent, long origin) throws JSONException {
            Object status = light.opt("status");
            if (Integer.valueOf(0).equals(status)) hue = 1;
            else if (Integer.valueOf(1).equals(status)) hue = 3;
            else if (Integer.valueOf(3).equals(status)) hue = 2;
            else throw new JSONException("status");
            Object value = light.opt("countdown");
            int valid = value instanceof Integer ? (Integer) value : -1;
            seconds = valid > 0 && valid <= 999 ? valid : 0;
            Object finish = light.opt("curEndTime");
            if (finish != null && !(finish instanceof Integer) && !(finish instanceof Long)) throw new JSONException("end");
            long end = finish == null ? 0 : ((Number) finish).longValue();
            if (end < 0) throw new JSONException("end");
            start = origin;
            long span = end != 0 ? end - sent : seconds > 0 ? seconds * 1000L : VALID_MS;
            until = start + Math.min(span, VALID_MS);
        }

        int show(long time, boolean clock) {
            if (time >= until) return 0;
            int left = seconds - (int) ((time - start) / 1000);
            return hue * 1000 + (clock && left > 0 ? left : 0);
        }
    }

    public void detect(int alarm, int light, long time) {
        if (alarm <= 0 || alarm >= DIRECTION.length || light < 0 || light > 3) return;
        int index = DIRECTION[alarm];
        recognized[index] = light;
        eligible |= 1 << index;
        detected[index] = time;
    }

    public static int measure(int first, int diameter, int interval, int[] text, boolean vertical) {
        int total = (4 - first) * diameter + (3 - first) * interval;
        for (int index = first; index < text.length; index++)
            total += vertical ? Math.max(0, text[index] - diameter) : text[index];
        return total;
    }

    public boolean publish(long sent, long current, long time, boolean route, double lon, double lat,
                           boolean erase, int size, String payload) {
        outcome = 1;
        if (sent <= newest || current < sent || current - sent >= VALID_MS) return false;
        Phase[] replacement = new Phase[4];
        if (!erase) {
            outcome = 2;
            if (payload == null || payload.length() > 8192 || size < 0 || size > 4) return false;
            try {
                JSONTokener parser = new JSONTokener(payload);
                JSONArray lights = new JSONArray(parser);
                if (lights.length() != size || parser.nextClean() != 0) return false;
                for (int pos = 0; pos < size; pos++) {
                    JSONObject lamp = lights.getJSONObject(pos);
                    outcome = 3;
                    Object key = lamp.opt("dir");
                    if (!(key instanceof Integer)) return false;
                    int slot = (Integer) key;
                    if (slot < 0 || slot >= replacement.length || replacement[slot] != null) return false;
                    outcome = 4;
                    replacement[slot] = new Phase(lamp, sent, time - (current - sent));
                }
            } catch (JSONException invalid) { return false; }
        }
        boolean active = !erase && size > 0;
        boolean departed = newest > 0 && (guiding != route || active && hasPoint && (flushed || east != lon || north != lat));
        flushed = !active;
        if (departed) eligible = 0;
        if (active) { hasPoint = true; east = lon; north = lat; }
        newest = sent;
        guiding = route;
        phases = replacement;
        outcome = departed ? 6 : active ? 0 : 5;
        return true;
    }

    public int[] read(long time, int choice, boolean countdown) {
        int[] lamps = new int[4];
        for (int index = 0; index < lamps.length; index++) {
            int local = time - detected[index] < VALID_MS ? -recognized[index] : 0;
            if (choice != 3 && (eligible & (1 << index)) == 0) local = 0;
            int remote = phases[index] == null ? 0 : phases[index].show(time, countdown);
            switch (choice) {
                case 1: lamps[index] = local != 0 ? local : remote; break;
                case 2: lamps[index] = remote; break;
                case 3: lamps[index] = local; break;
                default: lamps[index] = remote != 0 ? remote : local;
            }
        }
        return lamps;
    }

    long nextTick(long time) {
        long delta = VALID_MS + 1;
        for (int index = 0; index < 4; index++) {
            long lifetime = VALID_MS - (time - detected[index]);
            if (recognized[index] != 0 && lifetime > 0) delta = Math.min(delta, lifetime);
            Phase phase = phases[index];
            if (phase == null || phase.until <= time) continue;
            delta = Math.min(delta, phase.until - time);
            if (phase.seconds > 0) delta = Math.min(delta, 1000 - (time - phase.start) % 1000);
        }
        return delta > VALID_MS ? 0 : delta;
    }
}
