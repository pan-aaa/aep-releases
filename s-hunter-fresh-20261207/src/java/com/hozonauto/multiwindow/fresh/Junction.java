package com.hozonauto.multiwindow.fresh;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

public final class Junction {
    private static final int VALID_MS = 5000;
    private static final String SPACE = "[ \\t\\n\\r]*";
    private static final java.util.regex.Pattern ELEMENT = java.util.regex.Pattern.compile(
            SPACE + "([\\[{},\\]])|" + SPACE + "\"([A-Za-z0-9_]+)\"" + SPACE + ":" + SPACE + "-?(?:0|[1-9][0-9]*)");
    private static final int[] DIRECTION = {0, 2, 1, 3};
    private final int[] recognized = new int[4];
    private final long[] detected = new long[4];
    private int eligible;
    private Phase[] phases = new Phase[4];
    private long newest, validUntil;
    private boolean guiding, hasPoint, flushed;
    private double east, north;
    int outcome;

    private static final class Phase {
        final int hue;
        final long finishAt, until;
        final boolean inconsistent;

        Phase(JSONObject light, long sent, long origin) throws JSONException {
            Object status = light.opt("status");
            if (Integer.valueOf(0).equals(status)) hue = 1;
            else if (Integer.valueOf(1).equals(status)) hue = 3;
            else if (Integer.valueOf(3).equals(status)) hue = 2;
            else throw new JSONException("status");
            Object value = light.opt("countdown");
            int valid = value instanceof Integer ? (Integer) value : -1;
            int seconds = valid > 0 && valid <= 999 ? valid : 0;
            Object finish = light.opt("curEndTime");
            if (finish != null && !(finish instanceof Integer) && !(finish instanceof Long)) throw new JSONException("end");
            long end = finish == null ? 0 : ((Number) finish).longValue();
            if (end < 0) throw new JSONException("end");
            long span = end != 0 ? end - sent : seconds > 0 ? seconds * 1000L : VALID_MS;
            until = origin + Math.min(span, VALID_MS);
            finishAt = seconds != 0 && span > 0 && 1 + (span - 1) / 1000 == seconds ? origin + span : 0;
            inconsistent = seconds > 0 && finishAt == 0;
        }

        int secondsLeft(long time) {
            return time < finishAt ? 1 + (int) ((finishAt - time - 1) / 1000) : 0;
        }

        int show(long time, boolean clock) {
            if (time >= until) return 0;
            return hue * 1000 + (clock ? secondsLeft(time) : 0);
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
        int count = 4 - first;
        int total = count * diameter + (count + 1) * interval;
        for (int index = first; index < text.length; index++)
            total += vertical ? Math.max(0, text[index] - diameter) : text[index];
        return total;
    }

    private static boolean numericArray(String payload) {
        java.util.regex.Matcher token = ELEMENT.matcher(payload);
        java.util.Set<String> keys = new java.util.HashSet<>();
        String expected = "[";
        int offset = 0;
        while (token.region(offset, payload.length()).lookingAt()) {
            offset = token.end();
            String punctuation = token.group(1);
            if (punctuation == null) {
                if (!expected.equals("field") || !keys.add(token.group(2))) return false;
                expected = ",}";
            } else {
                if (!expected.contains(punctuation)) return false;
                switch (punctuation.charAt(0)) {
                    case '[': expected = "{]"; break;
                    case '{': keys.clear(); expected = "field"; break;
                    case '}': expected = ",]"; break;
                    case ',': expected = expected.equals(",]") ? "{" : "field"; break;
                    case ']':
                        while (offset < payload.length()) {
                            if (" \r\n\t".indexOf(payload.charAt(offset++)) < 0) return false;
                        }
                        return true;
                    default: return false;
                }
            }
        }
        return false;
    }

    public boolean publish(long sent, long current, long time, boolean route, double lon, double lat,
                           boolean erase, int size, String payload) {
        outcome = 1;
        if (sent <= 0 || sent < newest || current < sent || current - sent >= VALID_MS) return false;
        if (sent == newest && (flushed || !erase && size != 0)) return false;
        Phase[] replacement = new Phase[4];
        if (!erase) {
            outcome = 2;
            if (payload == null || payload.length() > 8192 || size < 0 || size > 4) return false;
            if (!numericArray(payload)) return false;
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
        boolean resumed = active && hasPoint && time >= validUntil;
        boolean departed = resumed || newest > 0 && guiding != route
                || active && (flushed || hasPoint && (east != lon || north != lat));
        flushed = !active;
        if (departed) eligible = 0;
        if (active) { hasPoint = true; east = lon; north = lat; }
        newest = sent;
        validUntil = time + VALID_MS - (current - sent);
        guiding = route;
        phases = replacement;
        outcome = resumed ? 7 : departed ? 6 : active ? 0 : 5;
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

    int mapReasons(long time) {
        int flags = 0;
        for (int index = 0; index < phases.length; index++) {
            Phase lamp = phases[index];
            if (lamp == null) continue;
            if (lamp.inconsistent) flags |= 1 << index;
            if (time >= lamp.until) flags |= (lamp.until < validUntil ? 16 : 256) << index;
        }
        return flags;
    }

    int carReasons(long time) {
        int flags = 0;
        for (int index = 1; index < recognized.length; index++) {
            if (recognized[index] == 0) continue;
            if (time - detected[index] >= VALID_MS) flags |= 1 << index;
            else if ((eligible & (1 << index)) == 0) flags |= 16 << index;
        }
        return flags;
    }

    long nextTick(long time) {
        long delta = VALID_MS + 1;
        for (int index = 0; index < 4; index++) {
            long lifetime = VALID_MS - (time - detected[index]);
            if (recognized[index] != 0 && lifetime > 0) delta = Math.min(delta, lifetime);
            Phase phase = phases[index];
            if (phase == null || phase.until <= time) continue;
            delta = Math.min(delta, phase.until - time);
            int remaining = phase.secondsLeft(time);
            if (remaining > 0) delta = Math.min(delta, phase.finishAt - time - (remaining - 1) * 1000L);
        }
        return delta > VALID_MS ? 0 : delta;
    }
}
