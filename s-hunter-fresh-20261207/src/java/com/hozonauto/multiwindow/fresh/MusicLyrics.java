package com.hozonauto.multiwindow.fresh;

import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.view.View;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class MusicLyrics {
    public interface Listener { void changed(Rendered rendered); }

    public static final class Rendered {
        public final CharSequence text;
        public final boolean visible;
        public final boolean interlude;
        public final int rows;
        public final int result;

        Rendered(CharSequence text, boolean visible, boolean interlude, int rows, int result) {
            this.text = text;
            this.visible = visible;
            this.interlude = interlude;
            this.rows = rows;
            this.result = result;
        }
    }

    private static final int RESULT_NONE = 0;
    private static final int RESULT_PLAYER_SYNC = 1;
    private static final int RESULT_PLAYER_TEXT = 2;
    private static final int RESULT_LOCAL_SYNC = 3;
    private static final int RESULT_LOCAL_TEXT = 4;
    private static final int RESULT_TITLE_SCROLL = 5;
    private static final int RESULT_MISSING = 6;
    private static final int RESULT_CANCELLED = 7;
    private static final int RESULT_ERROR = 8;
    private static final int DETAIL_THIRD_PARTY = 0;
    private static final int DETAIL_OEM = 1;
    private static final int DETAIL_BLUETOOTH = 2;
    private static final int DETAIL_ROWS_3 = 3;
    private static final int DETAIL_ROWS_5 = 5;
    private static final int MAX_INPUT_CHARS = 65536;
    private static final int MAX_ENTRIES = 4096;
    private static final Pattern TIMESTAMP = LyricMatch.TIME;
    private static final Pattern OFFSET = Pattern.compile("\\[offset:([+-]?\\d+)\\]", Pattern.CASE_INSENSITIVE);
    private static final Pattern META = Pattern.compile("\\[(?:ar|ti|al|by|re|ve|length):.*?\\]", Pattern.CASE_INSENSITIVE);
    private static final AtomicInteger REQUESTS = new AtomicInteger();
    private static final ThreadPoolExecutor SEARCHER = new ThreadPoolExecutor(1, 1, 30,
            TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(1), new ThreadFactory() {
                public Thread newThread(Runnable work) {
                    Thread thread = new Thread(work, "s-lyric-search");
                    thread.setDaemon(true);
                    return thread;
                }
            }, new ThreadPoolExecutor.AbortPolicy());
    private static final Handler OEM_MAIN = new Handler(Looper.getMainLooper());
    private static final Object OEM_LOCK = new Object();
    private static int oemSource = -1;
    private static int oemRequest;
    private static int oemIndex;
    private static long oemPosition;
    private static boolean oemPlaying;
    private static String oemTrack = "";
    private static Object oemInfo;
    private static String oemRaw = "";
    private static String oemLastTitle = "";
    private static boolean oemScrolling;
    private static Document oemDocument;
    private static Document oemPlayerDocument;
    private static final ArrayList<String> OEM_SCROLL_LINES = new ArrayList<String>();
    private static String oemRenderKey = "";

    private final Handler main = new Handler(Looper.getMainLooper());
    private final Listener listener;
    private final android.content.Context application;
    private int lastInput = -1;
    private Future<?> search;
    private AtomicBoolean searchCancelled;
    private MusicPlayback.Snapshot latest;
    private Document playerDocument;
    private Document localDocument;
    private Document scrollingDocument;
    private String playerRaw = "";
    private String track = "";
    private String lastTitle = "";
    private String lastRenderKey = "";
    private String lastThemeKey = "";
    private String lastLayoutKey = "";
    private int activeColor = Color.WHITE;
    private int inactiveColor = Color.rgb(180, 190, 200);
    private long frozenPosition;
    private int request;
    private int rows = 3;
    private int source = -1;
    private boolean havePosition;
    private boolean wasPlaying;
    private boolean scrollMode;
    private boolean searchAttempted;
    private boolean pendingLookup;
    private boolean retried;
    private long retryAt;
    private boolean closed;
    private int pendingDrawResult;
    private int drawnResult;
    private int lastLyricGap = Integer.MIN_VALUE;
    private int lastControlGap = Integer.MIN_VALUE;
    private final Runnable lookup = new Runnable() {
        public void run() {
            pendingLookup = false;
            if (!closed && latest != null && latest.connected && source < 0 && !activeSynced()) startSearch(latest);
        }
    };

    public MusicLyrics(Listener listener) {
        this(null, listener);
    }

    MusicLyrics(android.content.Context context, Listener listener) {
        application = context == null ? null : context.getApplicationContext();
        this.listener = listener;
    }

    public void update(final MusicPlayback.Snapshot snapshot, int visibleRows) {
        if (closed || snapshot == null) return;
        rows = visibleRows >= 5 ? 5 : 3;
        latest = snapshot;
        int nextSource = snapshot.oemSource;
        String nextTrack = trackKey(snapshot, nextSource);
        if (!nextTrack.equals(track)) beginTrack(nextTrack, nextSource, snapshot);
        if (!snapshot.connected && (pendingLookup || search != null)) {
            cancelSearch(4);
            request = nextRequest();
            searchAttempted = false;
        }
        if (lastInput != snapshot.lyricInput) {
            lastInput = snapshot.lyricInput;
            log(request, 9, lastInput, snapshot.qishui ? 1 : 0);
        }
        source = nextSource;
        if (snapshot.playing || wasPlaying || !havePosition) {
            frozenPosition = Math.max(0, snapshot.position);
            havePosition = true;
        }
        wasPlaying = snapshot.playing;
        String supplied = bounded(snapshot.lyrics);
        if (supplied.length() != 0 && !supplied.equals(playerRaw)) {
            playerRaw = supplied;
            String normalized = LyricMatch.clean(supplied);
            int conflict = source < 0 ? new LyricMatch(clean(snapshot.title), artistForLyrics(snapshot), snapshot.duration)
                    .conflicts(normalized) : 0;
            Document nativeLyrics = conflict != 0 || LyricSearch.isPlaceholder(normalized) ? null : parse(normalized);
            Diagnostic.lyricTrace(request, 51, nativeLyrics == null ? 0 : nativeLyrics.synced ? 11 : 12, conflict, snapshot.lyricInput);
            if (nativeLyrics != null && (nativeLyrics.synced || playerDocument == null || !playerDocument.synced)) {
                playerDocument = nativeLyrics;
            }
            if (playerDocument != null && playerDocument.synced) {
                localDocument = null;
                cancelSearch(3);
            }
        }
        updateTitleScroll(snapshot);
        if (retryAt != 0 && snapshot.playing && snapshot.connected && !activeSynced()
                && android.os.SystemClock.elapsedRealtime() >= retryAt) {
            retryAt = 0;
            retried = true;
            searchAttempted = false;
            int previousRequest = request;
            request = nextRequest();
            log(request, 7, RESULT_NONE, previousRequest);
        }
        if (nextSource < 0 && snapshot.connected && !activeSynced() && !searchAttempted
                && !snapshot.title.trim().isEmpty() && (snapshot.lyricInput & 128) == 0) {
            searchAttempted = true;
            log(request, 6, RESULT_NONE, snapshot.qishui ? 1 : 0);
            pendingLookup = main.postDelayed(lookup, 750L);
        }
        renderCurrent();
    }

    public void resize(int visibleRows) {
        if (closed) return;
        int nextRows = visibleRows >= 5 ? 5 : 3;
        if (rows == nextRows) return;
        rows = nextRows;
        renderCurrent();
    }

    void palette(int primary, int secondary) {
        if (activeColor == primary && inactiveColor == secondary) return;
        activeColor = primary;
        inactiveColor = secondary;
        lastRenderKey = "";
        renderCurrent();
    }

    void observeUi(int stage, int... fields) {
        if (closed || (stage != 54 && stage != 55)) return;
        String key = request + "/" + java.util.Arrays.toString(fields);
        if (stage == 54) {
            if (key.equals(lastThemeKey)) return;
            lastThemeKey = key;
        } else {
            if (key.equals(lastLayoutKey)) return;
            lastLayoutKey = key;
        }
        Diagnostic.lyricTrace(request, stage, fields);
    }

    public void close() {
        if (closed) return;
        closed = true;
        cancelSearch(2);
        latest = null;
        playerDocument = null;
        localDocument = null;
        scrollingDocument = null;
        if (listener != null) listener.changed(new Rendered("", false, false, rows, RESULT_CANCELLED));
    }

    private void beginTrack(String nextTrack, int nextSource, MusicPlayback.Snapshot snapshot) {
        cancelSearch(1);
        track = nextTrack;
        source = nextSource;
        request = nextRequest();
        lastInput = -1;
        playerRaw = "";
        playerDocument = null;
        localDocument = null;
        scrollingDocument = null;
        lastTitle = "";
        scrollMode = false;
        searchAttempted = false;
        retryAt = 0;
        retried = false;
        drawnResult = pendingDrawResult = 0;
        frozenPosition = Math.max(0, snapshot.position);
        havePosition = true;
        wasPlaying = snapshot.playing;
        lastRenderKey = "";
        log(request, 1, RESULT_NONE, detailSource(nextSource));
    }

    private void updateTitleScroll(MusicPlayback.Snapshot snapshot) {
        if (source != 1 || activeSynced()) {
            lastTitle = snapshot.title == null ? "" : snapshot.title.trim();
            scrollMode = false;
            scrollingDocument = null;
            return;
        }
        String title = snapshot.title == null ? "" : snapshot.title.trim();
        if (!snapshot.playing || title.length() == 0) return;
        if (lastTitle.length() != 0 && !lastTitle.equals(title)) {
            if (!scrollMode) {
                scrollMode = true;
                scrollingDocument = Document.plain(new ArrayList<String>());
                if (lastTitle.length() != 0) scrollingDocument.append(lastTitle, false);
            }
            if (scrollingDocument != null) scrollingDocument.append(title, true);
            log(request, 3, RESULT_TITLE_SCROLL, DETAIL_BLUETOOTH);
        }
        lastTitle = title;
    }

    private Document activeDocument() {
        if (playerDocument != null && playerDocument.synced) return playerDocument;
        if (scrollMode && scrollingDocument != null && !scrollingDocument.entries.isEmpty()) return scrollingDocument;
        if (localDocument != null && localDocument.synced) return localDocument;
        if (playerDocument != null) return playerDocument;
        return localDocument;
    }

    private boolean activeSynced() {
        Document value = activeDocument();
        return value != null && value.synced;
    }

    private void startSearch(final MusicPlayback.Snapshot snapshot) {
        if (source >= 0 || closed) return;
        String title = snapshot.title == null ? "" : snapshot.title.trim();
        String artist = artistForLyrics(snapshot);
        String album = snapshot.album == null ? "" : snapshot.album.trim();
        if (title.length() == 0 || track.length() == 0) return;
        final int currentRequest = request;
        final String expectedTrack = track;
        final long duration = Math.max(0, snapshot.duration);
        final AtomicBoolean cancelled = new AtomicBoolean();
        searchCancelled = cancelled;
        log(currentRequest, 2, RESULT_NONE, playerDocument == null ? 0 : 1);
        try {
            search = SEARCHER.submit(new Runnable() {
                public void run() {
                    boolean transientFailure = false;
                    int result = RESULT_MISSING;
                    Document parsed = null;
                    try {
                        LyricSearch.Outcome found = LyricSearch.find(application, expectedTrack, title, artist, album,
                                duration, currentRequest, snapshot, cancelled);
                        transientFailure = found.retryable;
                        if (Thread.currentThread().isInterrupted()) {
                            log(currentRequest, 5, RESULT_CANCELLED, 1);
                            return;
                        }
                        parsed = parse(bounded(found.lyric), true);
                        if (parsed != null) result = parsed.synced ? RESULT_LOCAL_SYNC : RESULT_LOCAL_TEXT;
                    } catch (RuntimeException failure) {
                        result = RESULT_ERROR;
                    } catch (LinkageError unavailable) {
                        result = RESULT_ERROR;
                    }
                    final Document answer = parsed;
                    final int outcome = result;
                    final boolean retry = transientFailure;
                    if (!main.post(new Runnable() {
                        public void run() {
                            if (closed || cancelled.get() || currentRequest != request || !expectedTrack.equals(track) || activeSynced()
                                    || latest == null || !latest.connected) {
                                log(currentRequest, 5, RESULT_CANCELLED, 1);
                                return;
                            }
                            search = null;
                            if (answer != null && (playerDocument == null || !playerDocument.synced)) {
                                if (answer.synced || playerDocument == null) localDocument = answer;
                            }
                            if (retry && !retried && !activeSynced()) {
                                retryAt = android.os.SystemClock.elapsedRealtime() + 20000L;
                                log(currentRequest, 8, outcome, 20);
                            }
                            log(currentRequest, outcome == RESULT_MISSING || outcome == RESULT_ERROR
                                    ? 4 : 3, outcome, detailSource(source));
                            Document active = activeDocument();
                            Diagnostic.lyricTrace(currentRequest, 52, outcome, active == null ? 0 : active.result);
                            renderCurrent();
                        }
                    })) log(currentRequest, 4, RESULT_ERROR, 2);
                }
            });
        } catch (RejectedExecutionException full) {
            log(currentRequest, 4, RESULT_ERROR, 3);
        }
    }

    private void cancelSearch(int reason) {
        if (searchCancelled != null) searchCancelled.set(true);
        searchCancelled = null;
        main.removeCallbacks(lookup);
        if (pendingLookup) log(request, 5, RESULT_CANCELLED, reason);
        pendingLookup = false;
        Future<?> active = search;
        search = null;
        if (active == null) return;
        active.cancel(true);
        SEARCHER.purge();
        log(request, 5, RESULT_CANCELLED, reason);
    }

    private void renderCurrent() {
        if (closed || latest == null || listener == null) return;
        Document document = activeDocument();
        if (document == null || document.entries.isEmpty()) {
            if (!"empty".equals(lastRenderKey)) {
                lastRenderKey = "empty";
                pendingDrawResult = 0;
                listener.changed(new Rendered("", false, false, rows, RESULT_NONE));
            }
            return;
        }
        long position = latest.playing ? Math.max(0, latest.position) : frozenPosition;
        int index = document.synced ? document.indexAt(position) : document.scrolling ? document.entries.size() - 1 : -1;
        Rendered value = document.render(position, index, rows, activeColor, inactiveColor);
        String signature = document.identity + "/" + positionBucket(document, position) + "/" + index + "/" + rows;
        if (signature.equals(lastRenderKey)) return;
        lastRenderKey = signature;
        boolean pending = value.visible && value.result != drawnResult && pendingDrawResult != value.result;
        if (pending) pendingDrawResult = value.result;
        listener.changed(value);
        if (pending) Diagnostic.lyricTrace(request, 53, value.result, rows);
        int stage = value.interlude ? 21 : document.synced ? 20 : 22;
        log(request, stage, value.result, rows == 5 ? DETAIL_ROWS_5 : DETAIL_ROWS_3);
    }

    private static long positionBucket(Document document, long position) {
        if (!document.synced) return -1;
        int index = document.indexAt(position);
        return index < 0 ? 0 : document.entries.get(index).timeMs;
    }

    private static int detailSource(int source) { return source == 1 ? DETAIL_BLUETOOTH : source < 0 ? DETAIL_THIRD_PARTY : DETAIL_OEM; }

    void observeDraw(int lines, int lyricGap, int controlGap) {
        if (closed || lines <= 0) return;
        if (pendingDrawResult != 0) {
            drawnResult = pendingDrawResult;
            pendingDrawResult = 0;
            log(request, 23, drawnResult, lines);
        } else if (lyricGap == lastLyricGap && controlGap == lastControlGap) {
            return;
        }
        lastLyricGap = lyricGap;
        lastControlGap = controlGap;
        log(request, 24, lyricGap, controlGap);
    }

    private static String artistForLyrics(MusicPlayback.Snapshot snapshot) {
        return clean(snapshot.lyricArtist.isEmpty() ? snapshot.artist : snapshot.lyricArtist);
    }

    private static String trackKey(MusicPlayback.Snapshot snapshot, int source) {
        String mediaId = clean(snapshot.mediaId);
        String artist = artistForLyrics(snapshot);
        String album = clean(snapshot.album);
        long duration = Math.max(0, snapshot.duration);
        if (source == 1) return !mediaId.isEmpty() ? source + "|id|" + mediaId
                : source + "|bt|" + artist + "|" + album + "|" + duration;
        return new org.json.JSONArray().put(snapshot.playerPackage).put(source).put(mediaId).put(snapshot.qishuiTrack)
                .put(artist).put(album).put(duration).put(clean(snapshot.title)).put(snapshot.lyricInput & 128).toString();
    }

    private static String clean(String value) { return value == null ? "" : value.trim(); }

    private static String bounded(String value) {
        if (value == null) return "";
        String normalized = value.replace("\r\n", "\n").replace('\r', '\n');
        return normalized.length() > MAX_INPUT_CHARS ? normalized.substring(0, MAX_INPUT_CHARS) : normalized;
    }

    private static int nextRequest() {
        int value = REQUESTS.incrementAndGet();
        if (value > 0) return value;
        REQUESTS.compareAndSet(value, 0);
        return REQUESTS.incrementAndGet();
    }

    private static void log(int request, int stage, int result, int detail) {
        Diagnostic.lyric(request, stage, result, detail);
    }

    private static Document parse(String raw) { return parse(raw, false); }

    private static Document parse(String raw, boolean local) {
        String value = LyricMatch.clean(bounded(raw));
        if (value.trim().length() == 0) return null;
        TreeMap<Long, MutableEntry> timed = new TreeMap<Long, MutableEntry>();
        ArrayList<String> plain = new ArrayList<String>();
        long offset = 0;
        boolean foundTimestamp = false;
        String[] lines = value.split("\n", -1);
        int limit = Math.min(lines.length, MAX_ENTRIES);
        Matcher offsetMatcher = OFFSET.matcher(value);
        if (offsetMatcher.find()) {
            try { offset = Long.parseLong(offsetMatcher.group(1)); }
            catch (NumberFormatException ignored) { offset = 0; }
        }
        for (int lineIndex = 0; lineIndex < limit; lineIndex++) {
            String line = lines[lineIndex].trim();
            Matcher matcher = TIMESTAMP.matcher(line);
            ArrayList<Long> times = new ArrayList<Long>();
            String text = LyricMatch.content(line);
            if (text.isEmpty()) continue;
            if (!matcher.lookingAt()) {
                if (!META.matcher(line).matches() && !OFFSET.matcher(line).matches()) plain.add(text);
                continue;
            }
            matcher.reset();
            while (matcher.find()) {
                foundTimestamp = true;
                long minutes = parseDigits(matcher.group(1));
                long seconds = parseDigits(matcher.group(2));
                String fraction = matcher.group(3);
                long millis = 0;
                if (fraction != null) {
                    millis = parseDigits(fraction);
                    if (fraction.length() == 1) millis *= 100;
                    else if (fraction.length() == 2) millis *= 10;
                }
                long time = Math.max(0, minutes * 60000 + seconds * 1000 + millis + offset);
                times.add(time);
            }
            for (Long time : times) {
                MutableEntry entry = timed.get(time);
                if (entry == null) {
                    entry = new MutableEntry(time);
                    timed.put(time, entry);
                }
                if (text.length() == 0) entry.interlude = true;
                else if (!contains(entry.text, text)) {
                    if (entry.text.length() != 0) entry.text.append(" / ");
                    entry.text.append(text);
                    entry.interlude = false;
                }
            }
        }
        ArrayList<Entry> entries = new ArrayList<Entry>();
        if (foundTimestamp && !timed.isEmpty()) {
            for (Map.Entry<Long, MutableEntry> item : timed.entrySet()) {
                MutableEntry entry = item.getValue();
                entries.add(new Entry(entry.timeMs, entry.text.toString(), entry.interlude && entry.text.length() == 0));
                if (entries.size() >= MAX_ENTRIES) break;
            }
            return entries.isEmpty() ? null : new Document(entries, true, false, value,
                    local ? RESULT_LOCAL_SYNC : RESULT_PLAYER_SYNC);
        }
        for (String line : plain) {
            entries.add(new Entry(-1, line, false));
            if (entries.size() >= MAX_ENTRIES) break;
        }
        return entries.isEmpty() ? null : new Document(entries, false, false, value,
                local ? RESULT_LOCAL_TEXT : RESULT_PLAYER_TEXT);
    }

    private static long parseDigits(String value) {
        try { return Long.parseLong(value); }
        catch (NumberFormatException ignored) { return 0; }
    }

    private static boolean contains(StringBuilder builder, String value) {
        if (builder.length() == 0) return false;
        String current = builder.toString();
        if (current.equals(value)) return true;
        String separator = " / ";
        int start = 0;
        while (start < current.length()) {
            int end = current.indexOf(separator, start);
            if (end < 0) end = current.length();
            if (current.substring(start, end).equals(value)) return true;
            start = end + separator.length();
        }
        return false;
    }

    private static final class MutableEntry {
        final long timeMs;
        final StringBuilder text = new StringBuilder();
        boolean interlude;
        MutableEntry(long timeMs) { this.timeMs = timeMs; }
    }

    private static final class Entry {
        final long timeMs;
        final String text;
        final boolean interlude;
        Entry(long timeMs, String text, boolean interlude) {
            this.timeMs = timeMs;
            this.text = text;
            this.interlude = interlude;
        }
    }

    private static final class Document {
        final ArrayList<Entry> entries;
        final boolean synced;
        final boolean scrolling;
        final String raw;
        String identity;
        final int result;

        Document(ArrayList<Entry> entries, boolean synced, boolean scrolling, String raw, int result) {
            this.entries = entries;
            this.synced = synced;
            this.scrolling = scrolling;
            this.raw = raw == null ? "" : raw;
            this.result = result;
            this.identity = Integer.toHexString(this.raw.hashCode()) + "/" + entries.size() + "/" + synced + "/" + scrolling;
        }

        static Document plain(ArrayList<String> lines) {
            return new Document(new ArrayList<Entry>(), false, true, "", RESULT_TITLE_SCROLL);
        }

        void append(String line, boolean latest) {
            if (entries.size() >= 64) entries.remove(0);
            entries.add(new Entry(-1, line, false));
            StringBuilder content = new StringBuilder();
            for (Entry entry : entries) content.append(entry.text).append('\n');
            identity = Integer.toHexString(content.toString().hashCode()) + "/" + entries.size() + "/false/true";
        }

        int indexAt(long position) {
            int low = 0;
            int high = entries.size() - 1;
            int selected = -1;
            while (low <= high) {
                int middle = (low + high) >>> 1;
                if (entries.get(middle).timeMs <= position) {
                    selected = middle;
                    low = middle + 1;
                } else {
                    high = middle - 1;
                }
            }
            return selected < 0 ? 0 : selected;
        }

        Rendered render(long position, int preferredIndex, int rows, int primary, int secondary) {
            int count = rows >= 5 ? 5 : 3;
            int center = count / 2;
            int selected = synced ? indexAt(position) : preferredIndex;
            int start = selected < 0 ? 0 : selected - center;
            SpannableStringBuilder text = new SpannableStringBuilder();
            boolean interlude = false;
            for (int row = 0; row < count; row++) {
                if (row != 0) text.append('\n');
                int item = start + row;
                String value = item < 0 || item >= entries.size() ? " " : display(entries.get(item));
                int begin = text.length();
                text.append(value.length() == 0 ? " " : value);
                int end = text.length();
                if (selected >= 0 && item == selected && item < entries.size()) {
                    Entry active = entries.get(item);
                    interlude = active.interlude;
                    text.setSpan(new ForegroundColorSpan(primary),
                            begin, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    text.setSpan(new StyleSpan(Typeface.BOLD), begin, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                } else {
                    text.setSpan(new ForegroundColorSpan(secondary), begin, end,
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                }
            }
            return new Rendered(text, true, interlude, count, this.result);
        }
    }

    private static String display(Entry entry) { return entry.interlude ? "♪ 间奏" : entry.text; }

    private static List<String> visibleRows(Document document, long position, int preferredIndex, int count) {
        int rows = count >= 5 ? 5 : 3;
        int selected = document.synced ? document.indexAt(position) : preferredIndex;
        int start = selected < 0 ? 0 : selected - rows / 2;
        ArrayList<String> values = new ArrayList<String>(rows);
        for (int row = 0; row < rows; row++) {
            int item = start + row;
            values.add(item < 0 || item >= document.entries.size() ? " " : display(document.entries.get(item)));
        }
        return values;
    }

    private static String listText(List<?> values) {
        if (values == null || values.isEmpty()) return "";
        StringBuilder result = new StringBuilder();
        int limit = Math.min(values.size(), MAX_ENTRIES);
        for (int index = 0; index < limit; index++) {
            Object value = values.get(index);
            if (!(value instanceof String)) continue;
            if (result.length() != 0) result.append('\n');
            if (result.length() + ((String) value).length() > MAX_INPUT_CHARS) break;
            result.append(value);
        }
        return result.toString();
    }

    public static void oemUpdate(final int source, final Object mediaInfo, final View mediaInfoView) {
        if (mediaInfo == null || mediaInfoView == null) return;
        final String title = readString(mediaInfo, "getTitle");
        final String artist = readString(mediaInfo, "getArtist");
        final String album = readString(mediaInfo, "getAlbum");
        final String mediaId = readString(mediaInfo, "getMediaId");
        final long duration = Math.max(0, readLong(mediaInfo, "getDuration"));
        final long suppliedPosition = Math.max(0, readLong(mediaInfo, "getProgress"));
        final boolean playing = readBoolean(mediaInfo, "isPlaying");
        final int index = (int) readLong(mediaInfo, "getLyricIndex");
        final List<?> lyrics = readList(mediaInfo, "getLyricList");
        String key = oemTrackKey(source, mediaId, artist, album, duration, title);
        String raw = listText(lyrics);
        Document document;
        boolean clear;
        synchronized (OEM_LOCK) {
            if (!key.equals(oemTrack) || source != oemSource) {
                resetOemLocked();
                oemTrack = key;
                oemSource = source;
                oemRequest = nextRequest();
                log(oemRequest, 1, RESULT_NONE, detailSource(source));
            }
            oemInfo = mediaInfo;
            oemPlaying = playing;
            if (playing || oemDocument == null) oemPosition = suppliedPosition;
            oemIndex = Math.max(0, index);
            if (!raw.equals(oemRaw)) {
                oemRaw = raw;
                int conflict = source == 1 ? 0 : new LyricMatch(title, artist, duration).conflicts(LyricMatch.clean(raw));
                Document incoming = conflict != 0 || LyricSearch.isPlaceholder(raw) ? null : parse(raw);
                int decision = incoming == null ? conflict != 0 ? 2 : 1
                        : oemPlayerDocument != null && oemPlayerDocument.synced && !incoming.synced ? 4 : 0;
                if (decision == 0) oemPlayerDocument = incoming;
                Diagnostic.lyricTrace(oemRequest, 60, 1, decision, source,
                        oemPlayerDocument == null ? 0 : oemPlayerDocument.result, raw.length());
            }
            Document previous = oemDocument;
            document = oemPlayerDocument;
            if (source == 1 && (document == null || !document.synced)) {
                updateOemTitleScrollLocked(title, playing);
                Document scrolling = oemScrollDocumentLocked();
                if (scrolling != null) document = scrolling;
            } else if (document != null && document.synced) {
                oemScrolling = false;
                oemLastTitle = title;
                OEM_SCROLL_LINES.clear();
            }
            oemDocument = document;
            clear = previous != null && document == null;
            if (document == null) oemRenderKey = "";
        }
        if (clear) clearOemView(mediaInfoView);
        else renderOem(mediaInfoView, document, suppliedPosition, index, source);
    }

    public static void oemProgress(int source, Object mediaInfo, View mediaInfoView, long position) {
        if (mediaInfo == null || mediaInfoView == null) return;
        boolean cached;
        synchronized (OEM_LOCK) { cached = source == oemSource && mediaInfo == oemInfo; }
        if (!cached) oemUpdate(source, mediaInfo, mediaInfoView);
        Document document;
        int index;
        long currentPosition;
        synchronized (OEM_LOCK) {
            if (source != oemSource || mediaInfo != oemInfo) return;
            if (oemPlaying) oemPosition = Math.max(0, position);
            document = oemDocument;
            index = oemIndex;
            currentPosition = oemPosition;
        }
        renderOem(mediaInfoView, document, currentPosition, index, source);
    }

    public static void oemLyric(int source, int index, List<?> lyrics, View mediaInfoView) {
        if (mediaInfoView == null) return;
        String raw = listText(lyrics);
        Document document;
        boolean clear;
        long position;
        synchronized (OEM_LOCK) {
            if (source != oemSource || oemInfo == null || oemTrack.isEmpty()) {
                Diagnostic.lyricTrace(oemRequest, 60, 3, 3, source, 0, raw.length());
                return;
            }
            int conflict = source == 1 ? 0 : new LyricMatch(readString(oemInfo, "getTitle"),
                    readString(oemInfo, "getArtist"), readLong(oemInfo, "getDuration")).conflicts(LyricMatch.clean(raw));
            Document parsed = conflict != 0 || LyricSearch.isPlaceholder(raw) ? null : parse(raw);
            int decision = parsed == null ? conflict != 0 ? 2 : 1
                    : oemPlayerDocument != null && oemPlayerDocument.synced && !parsed.synced ? 4 : 0;
            if (!raw.equals(oemRaw)) Diagnostic.lyricTrace(oemRequest, 60, 2, decision, source,
                    decision == 0 ? parsed.result : oemPlayerDocument == null ? 0 : oemPlayerDocument.result, raw.length());
            oemIndex = Math.max(0, index);
            oemRaw = raw;
            if (decision == 0) oemPlayerDocument = parsed;
            Document previous = oemDocument;
            document = oemPlayerDocument;
            if (source == 1 && (document == null || !document.synced) && oemScrolling)
                document = oemScrollDocumentLocked();
            else if (document != null && document.synced) {
                oemScrolling = false;
                OEM_SCROLL_LINES.clear();
            }
            oemDocument = document;
            position = oemPosition;
            clear = previous != null && document == null;
            oemRenderKey = "";
        }
        if (clear) clearOemView(mediaInfoView);
        else renderOem(mediaInfoView, document, position, index, source);
    }

    public static void oemClear(View mediaInfoView) {
        synchronized (OEM_LOCK) { resetOemLocked(); }
    }

    private static String oemTrackKey(int source, String mediaId, String artist, String album,
            long duration, String title) {
        if (mediaId.length() != 0) return source + "|id|" + mediaId + (source == 1 ? "" : "|" + title);
        String key = source + "|" + artist + "|" + album + "|" + duration;
        return source == 1 ? key : key + "|" + title;
    }

    private static void updateOemTitleScrollLocked(String title, boolean playing) {
        if (!playing || title == null || title.trim().length() == 0) return;
        String value = title.trim();
        if (oemLastTitle.length() != 0 && !oemLastTitle.equals(value)) {
            if (!oemScrolling) {
                oemScrolling = true;
                OEM_SCROLL_LINES.clear();
                OEM_SCROLL_LINES.add(oemLastTitle);
            }
            if (OEM_SCROLL_LINES.isEmpty() || !OEM_SCROLL_LINES.get(OEM_SCROLL_LINES.size() - 1).equals(value)) {
                if (OEM_SCROLL_LINES.size() >= 64) OEM_SCROLL_LINES.remove(0);
                OEM_SCROLL_LINES.add(value);
            }
        }
        oemLastTitle = value;
    }

    private static Document oemScrollDocumentLocked() {
        if (!oemScrolling || OEM_SCROLL_LINES.isEmpty()) return null;
        ArrayList<Entry> entries = new ArrayList<Entry>();
        StringBuilder raw = new StringBuilder();
        for (String line : OEM_SCROLL_LINES) {
            entries.add(new Entry(-1, line, false));
            raw.append(line).append('\n');
        }
        return new Document(entries, false, true, raw.toString(), RESULT_TITLE_SCROLL);
    }

    private static void clearOemView(final View view) {
        final int expectedRequest;
        synchronized (OEM_LOCK) { expectedRequest = oemRequest; }
        Runnable clear = new Runnable() {
            public void run() {
                synchronized (OEM_LOCK) { if (expectedRequest != oemRequest) return; }
                try {
                    Method method = view.getClass().getMethod("setLyric", int.class, List.class);
                    method.invoke(view, -1, null);
                } catch (ReflectiveOperationException | RuntimeException ignored) { }
            }
        };
        if (Looper.myLooper() == Looper.getMainLooper()) clear.run();
        else OEM_MAIN.post(clear);
    }

    private static void renderOem(final View view, final Document document, final long position,
            final int index, final int source) {
        if (view == null || document == null || document.entries.isEmpty()) return;
        final int count = view.getHeight() >= 80 ? 5 : 3;
        final List<String> values = visibleRows(document, position, index, count);
        final int selected = count / 2;
        final String key = source + "/" + document.identity + "/" + values.toString() + "/" + selected;
        final int request;
        synchronized (OEM_LOCK) {
            if (key.equals(oemRenderKey)) return;
            oemRenderKey = key;
            request = oemRequest;
        }
        Runnable update = new Runnable() {
            public void run() {
                synchronized (OEM_LOCK) {
                    if (request != oemRequest || document != oemDocument) return;
                }
                try {
                    Method method = view.getClass().getMethod("setLyric", int.class, List.class);
                    method.invoke(view, selected, values);
                    boolean interlude = document.synced && document.indexAt(position) >= 0
                            && document.entries.get(document.indexAt(position)).interlude;
                    log(request, interlude ? 21 : document.synced ? 20 : 22,
                            document.result,
                            count == 5 ? DETAIL_ROWS_5 : DETAIL_ROWS_3);
                } catch (ReflectiveOperationException | RuntimeException ignored) { }
            }
        };
        if (Looper.myLooper() == Looper.getMainLooper()) update.run();
        else OEM_MAIN.post(update);
    }

    private static void resetOemLocked() {
        oemRequest = nextRequest();
        oemSource = -1;
        oemIndex = 0;
        oemPosition = 0;
        oemPlaying = false;
        oemTrack = "";
        oemInfo = null;
        oemRaw = "";
        oemLastTitle = "";
        oemScrolling = false;
        oemDocument = null;
        oemPlayerDocument = null;
        OEM_SCROLL_LINES.clear();
        oemRenderKey = "";
    }

    private static String readString(Object target, String method) {
        Object value = invoke(target, method);
        return value instanceof String ? bounded((String) value) : "";
    }

    private static long readLong(Object target, String method) {
        Object value = invoke(target, method);
        return value instanceof Number ? ((Number) value).longValue() : 0;
    }

    private static boolean readBoolean(Object target, String method) {
        return Boolean.TRUE.equals(invoke(target, method));
    }

    private static List<?> readList(Object target, String method) {
        Object value = invoke(target, method);
        return value instanceof List<?> ? (List<?>) value : null;
    }

    private static Object invoke(Object target, String method) {
        if (target == null) return null;
        try { return target.getClass().getMethod(method).invoke(target); }
        catch (ReflectiveOperationException | RuntimeException ignored) { return null; }
    }
}
