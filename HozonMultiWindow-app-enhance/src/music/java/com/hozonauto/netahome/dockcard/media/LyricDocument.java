package com.hozonauto.netahome.dockcard.media;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Immutable, bounded local lyrics. No file, network or cross-track cache. */
public final class LyricDocument {
    public static final int MAX_CHARS = 65536;
    public static final int MAX_LINES = 1024;
    public static final int MAX_LINE_CHARS = 1024;
    private static final Pattern STAMP = Pattern.compile("\\[(\\d{1,3}):([0-5]\\d)(?:[.:](\\d{1,3}))?\\]");
    private static final Pattern OFFSET = Pattern.compile("(?im)^\\[offset:([+-]?\\d{1,7})\\]\\s*$");
    private static final Pattern PLAIN_HEADER = Pattern.compile("(?:\\[[A-Za-z][A-Za-z0-9_-]{0,31}:[^\\]\\r\\n]*\\]\\s*)+");
    private static final Pattern PLAIN_TIMING = Pattern.compile("[\\[(]\\s*[+-]?\\d|\\d\\s*[:：]\\s*\\d|-->|<\\s*[/!?]?\\s*[A-Za-z]");
    private static final java.util.concurrent.atomic.AtomicLong SERIALS=new java.util.concurrent.atomic.AtomicLong();
    private final long serial=nextSerial();
    private static long nextSerial() {
        long before;
        do { before=SERIALS.get();if(before==Long.MAX_VALUE) return 0; }
        while(!SERIALS.compareAndSet(before,before+1));
        return before+1;
    }
    long serial() { return serial; }
    long timeAt(int index) { return times==null || index<0 || index>=times.length?-1:times[index]; }
    /** Original indices only; nearest nonempty neighbor in this immutable document. */
    int neighbor(int index,int direction) {
        if(index<0 || index>=lines.size() || direction!=1 && direction!=-1) return -1;
        for(int row=index+direction,visited=0;row>=0 && row<lines.size() && visited<MAX_LINES;row+=direction,visited++)
            if(!lines.get(row).isEmpty()) return row;
        return -1;
    }
    private final List<String> lines;
    private final long[] times;
    private final boolean plain;

    private LyricDocument(List<String> text, long[] at) {
        this(text, at, false);
    }

    private LyricDocument(List<String> text, long[] at, boolean untimedText) {
        lines = Collections.unmodifiableList(new ArrayList<String>(text));
        times = at;
        plain = untimedText;
    }

    public List<String> lines() { return lines; }
    public boolean timed() { return times != null; }
    public boolean plain() { return plain; }

    /** Keep empty timed rows as rests; an entirely empty document is rejected. */
    public static LyricDocument parse(String input) {
        if (input == null || input.length() > MAX_CHARS) return null;
        input = input.replace("\ufeff", "");
        long offset = 0;
        Matcher offsets = OFFSET.matcher(input);
        while (offsets.find()) offset = Long.parseLong(offsets.group(1));
        ArrayList<Row> rows = new ArrayList<Row>();
        boolean anyText = false;
        String[] raw = input.split("\\r?\\n", -1);
        if (raw.length > MAX_LINES) return null;
        for (String line : raw) {
            Matcher stamps = STAMP.matcher(line);
            ArrayList<Long> at = new ArrayList<Long>();
            int end = 0;
            while (stamps.find()) {
                // Only a contiguous prefix of timestamps is accepted.
                if (stamps.start() != end) break;
                long ms = Long.parseLong(stamps.group(1)) * 60000L
                        + Long.parseLong(stamps.group(2)) * 1000L;
                String fraction = stamps.group(3);
                if (fraction != null) ms += Long.parseLong(fraction)
                        * (fraction.length() == 1 ? 100 : fraction.length() == 2 ? 10 : 1);
                at.add(Math.max(0L, ms + offset));
                end = stamps.end();
                if (at.size() > MAX_LINES) return null;
            }
            if (at.isEmpty()) continue;
            String text = clean(line.substring(end));
            if (text == null) return null;
            anyText |= !text.isEmpty();
            for (Long ms : at) {
                rows.add(new Row(ms, text));
                if (rows.size() > MAX_LINES) return null;
            }
        }
        if (rows.isEmpty() || !anyText) return null;
        Collections.sort(rows, new Comparator<Row>() {
            @Override public int compare(Row a, Row b) { return Long.compare(a.ms, b.ms); }
        });
        ArrayList<String> text = new ArrayList<String>();
        ArrayList<Long> at = new ArrayList<Long>();
        for (Row row : rows) {
            int last = at.size() - 1;
            if (last >= 0 && at.get(last).longValue() == row.ms) {
                // Bilingual/simultaneous lines occupy one timestamp and remain bounded.
                String merged = text.get(last).isEmpty() ? row.text
                        : row.text.isEmpty() ? text.get(last) : text.get(last) + " / " + row.text;
                if (merged.length() > MAX_LINE_CHARS) return null;
                text.set(last, merged);
            } else {
                at.add(row.ms);
                text.add(row.text);
            }
        }
        long[] times = new long[at.size()];
        for (int i = 0; i < times.length; i++) times[i] = at.get(i);
        return new LyricDocument(text, times);
    }

    /** Historical metadata search alone may display genuine untimed text as a static preview. */
    public static LyricDocument parseHistorical(String input) {
        LyricDocument timed = parse(input);
        if (timed != null) return hasOriginalTimedContent(input) ? timed : null;
        if (input == null || input.length() > MAX_CHARS) return null;
        input = input.replace("\ufeff", "");
        String[] raw = input.split("\\r?\\n", -1);
        if (raw.length > MAX_LINES) return null;
        ArrayList<String> text = new ArrayList<String>();
        for (String line : raw) {
            String value = clean(line);
            if (value == null) return null;
            // Broken/unsupported time axes are format failures, never an untimed fallback.
            if (PLAIN_TIMING.matcher(value).find()) return null;
            if (value.isEmpty() || PLAIN_HEADER.matcher(value).matches()) continue;
            text.add(value);
        }
        return hasContent(text) ? new LyricDocument(text, null, true) : null;
    }

    private static boolean hasOriginalTimedContent(String input) {
        ArrayList<String> original = new ArrayList<String>();
        for (String line : input.replace("\ufeff", "").split("\\r?\\n", -1)) {
            Matcher stamps = STAMP.matcher(line);
            int end = 0;
            while (stamps.find()) {
                if (stamps.start() != end) break;
                end = stamps.end();
            }
            if (end > 0) {
                String value = clean(line.substring(end));
                if (value != null) original.add(value);
            }
        }
        return hasContent(original);
    }

    private static boolean hasContent(List<String> lines) {
        for (String line : lines) {
            String value = line.toLowerCase(java.util.Locale.ROOT)
                    .replaceAll("<[/]?[0-9]{1,3}:[0-9]{1,2}(?:[.:][0-9]{1,3})?>", "")
                    .replaceAll("[\\p{Z}\\s\\p{P}\\p{Cf}]+", "");
            if (!value.isEmpty() && !value.equals("暂无歌词") && !value.equals("暂时没有歌词")
                    && !value.equals("暂无歌词请欣赏") && !value.equals("纯音乐")
                    && !value.equals("纯音乐请欣赏") && !value.equals("纯音乐请您欣赏")
                    && !value.equals("此歌曲为没有填词的纯音乐请您欣赏")
                    && !value.equals("instrumental") && !value.equals("nolyric") && !value.equals("nolyrics")) return true;
        }
        return false;
    }

    /** A push index refers to the original list; do not filter/reindex blank rows. */
    public static LyricDocument window(List<?> input, int index) {
        if (input == null || input.isEmpty() || input.size() > MAX_LINES
                || index < 0 || index >= input.size()) return null;
        ArrayList<String> copy = new ArrayList<String>();
        int chars = 0;
        for (Object value : input) {
            if (value != null && !(value instanceof String)) return null;
            String line = clean(value == null ? "" : (String) value);
            if (line == null || (chars += line.length()) > MAX_CHARS) return null;
            copy.add(line);
        }
        if (copy.get(index).isEmpty()) return null;
        return new LyricDocument(copy, null);
    }

    private static String clean(String text) {
        if (text.length() > MAX_LINE_CHARS) return null;
        return text.replaceAll("[\\p{Cntrl}&&[^\\t]]", "").trim();
    }

    public int indexAt(long progressMs) {
        if (times == null) return -1;
        int low = 0, high = times.length;
        while (low < high) {
            int mid = (low + high) >>> 1;
            if (times[mid] <= progressMs) low = mid + 1;
            else high = mid;
        }
        return low - 1;
    }

    public long elapsedInLine(int index, long progressMs) {
        return times == null || index < 0 ? 0 : Math.max(0, progressMs - times[index]);
    }

    long nextChangeDelay(long progressMs) {
        int next = indexAt(progressMs) + 1;
        return times == null || next >= times.length ? Long.MAX_VALUE
                : Math.max(1L, times[next] - progressMs);
    }

    public long lineDuration(int index, long trackDurationMs) {
        long duration = 8000L;
        if (times != null && index >= 0 && index < times.length) {
            if (index + 1 < times.length) duration = times[index + 1] - times[index];
            else if (trackDurationMs > times[index]) duration = trackDurationMs - times[index];
        }
        return Math.max(2500L, Math.min(30000L, duration));
    }

    private static final class Row {
        final long ms;
        final String text;
        Row(long at, String line) { ms = at; text = line; }
    }
}
