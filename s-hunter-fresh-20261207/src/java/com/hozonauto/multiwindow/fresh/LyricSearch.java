package com.hozonauto.multiwindow.fresh;

import android.os.SystemClock;
import org.json.JSONArray;
import org.json.JSONObject;
import org.json.JSONTokener;
import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.net.ssl.HttpsURLConnection;

final class LyricSearch {
    private static final int RESULT_STARTED = 1;
    private static final int RESULT_OK = 2;
    private static final int RESULT_NO_RESULT = 3;
    private static final int RESULT_FAILED = 4;
    private static final int RESULT_CANCELLED = 5;
    private static final int RESULT_CACHE_HIT = 6;
    private static final int RESULT_CACHE_MISS = 7;
    private static final int RESULT_SKIPPED = 8;
    private static final int RESULT_THROTTLED = 9;
    private static final int RESULT_REJECTED = 10;
    private static final int RESULT_SYNCED = 11;
    private static final int RESULT_PLAIN = 12;
    private static final int RESULT_EMPTY_LYRICS = 13;

    private static final int DETAIL_NONE = 0;
    private static final int DETAIL_INVALID_TITLE = 1;
    private static final int DETAIL_INPUT_READY = 2;
    private static final int DETAIL_CACHE_POSITIVE = 3;
    private static final int DETAIL_CACHE_NEGATIVE = 4;
    private static final int DETAIL_RATE_LIMIT = 5;
    private static final int DETAIL_TRANSPORT = 6;
    private static final int DETAIL_HTTP = 7;
    private static final int DETAIL_EMPTY_RESPONSE = 8;
    private static final int DETAIL_DEADLINE = 9;
    private static final int DETAIL_INTERRUPTED = 10;
    private static final int DETAIL_BAD_RESPONSE = 11;

    private static final int SOURCE_NONE = 0;
    private static final int SOURCE_CACHE = 1;
    private static final int SOURCE_NETEASE = 2;
    private static final int SOURCE_LRCLIB = 3;
    private static final int SOURCE_QISHUI = 4;
    private static final int SOURCE_QQ = 5;
    private static final int SOURCE_KUGOU = 6;
    private static final int SOURCE_MOBILE = 7;
    private static final int SOURCE_KUWO = 8;
    private static final Pattern SHARE_URI = Pattern.compile("https://www\\.qishui\\.com/share/track\\?track_id=([0-9]{6,24})");
    private static final Pattern TITLE_NOTE = Pattern.compile("^(.{2,100}?)[\\s]*[（(【]([^()（）【】]{2,120})[)）】]$");
    private static final Pattern VERSION_NOTE = Pattern.compile("(?i)live|remix|mix|cover|instrumental|demo|remaster|acoustic|dj|feat|版|唱|伴奏|升调|降调|加速|慢速|纯音乐|现场|原声|串烧|合辑|抒情|组曲");

    private static final int CONNECT_TIMEOUT_MS = 1400;
    private static final int READ_TIMEOUT_MS = 1800;
    private static final long TOTAL_BUDGET_MS = 15000L;
    private static final int MAX_RESPONSE_BYTES = 384 * 1024;
    private static final int MAX_LYRIC_CHARS = 64 * 1024;
    private static final int MAX_INPUT_CHARS = 256;
    private static final int MAX_QUERY_CHARS = 768;
    private static final int MAX_RESULTS = 128;
    private static final int MAX_CACHE_ENTRIES = 48;
    private static final int MAX_CACHE_BYTES = 512 * 1024;
    private static final long POSITIVE_CACHE_MS = 6L * 60L * 60L * 1000L;
    private static final long MAX_BACKOFF_MS = 2L * 60L * 1000L;
    private static final long MAX_DURATION_DELTA_MS = 8000L;

    private static final Pattern TIMESTAMP = Pattern.compile("\\[(\\d{1,3}:\\d{2}(?:[.:]\\d{1,3})?)\\]");
    private static final Pattern TIMESTAMP_REPLACE = Pattern.compile("\\[\\d{1,3}:\\d{2}(?:[.:]\\d{1,3})?\\]");
    private static final Pattern SPACE = Pattern.compile("\\s+");
    private static final Pattern ARTIST_SPLIT = Pattern.compile("(?i)\\s*(?:,|、|/|&|\\+|;|\\bfeat(?:uring)?\\b|\\bwith\\b)\\s*");
    private static final String[] VERSION_TERMS = {
            "liveversion", "live", "现场版", "现场", "演唱会", "coverversion", "cover", "翻唱版", "翻唱",
            "dj", "remix", "mix", "karaoke", "instrumental", "伴奏", "纯音乐", "demo", "试听版",
            "remastered", "remaster", "重制版", "重录版", "升调版", "降调版"
    };
    private static final String[][] VERSION_GROUPS = {
            {"live"}, {"现场"}, {"cover"}, {"翻唱"}, {"伴奏"}, {"升调"}, {"降调"},
            {"remix"}, {"dj"}, {"sped"}, {"slowed"}, {"ktv"}
    };

    private static final Object CACHE_LOCK = new Object();
    private static final LinkedHashMap<String, CacheEntry> CACHE = new LinkedHashMap<String, CacheEntry>(16, 0.75f, true);
    private static int cacheBytes;
    private static final ThreadLocal<AtomicBoolean> CANCELLATION = new ThreadLocal<AtomicBoolean>();
    private static final ProviderGate[] GATES = {null, null, new ProviderGate(250L), new ProviderGate(500L),
            new ProviderGate(400L), new ProviderGate(350L), new ProviderGate(350L), null, new ProviderGate(350L)};
    static { GATES[SOURCE_MOBILE] = GATES[SOURCE_KUGOU]; }

    private LyricSearch() { }

    static String shareId(String uri) {
        if (uri == null || uri.length() > 120) return "";
        Matcher match = SHARE_URI.matcher(uri);
        return match.matches() ? match.group(1) : "";
    }

    private static String mainTitle(String title) {
        Matcher note = TITLE_NOTE.matcher(title);
        if (!note.matches() || VERSION_NOTE.matcher(note.group(2)).find()) return title;
        String suffix = note.group(2);
        if (suffix.length() < 8 && !suffix.contains("主题曲") && !suffix.contains("插曲")) return title;
        return note.group(1).trim();
    }

    static final class Outcome {
        final String lyric;
        final boolean retryable;

        Outcome(String lyric, boolean retryable) {
            this.lyric = lyric;
            this.retryable = retryable;
        }
    }

    static Outcome find(android.content.Context application, String key, String title, String artist, String album, long durationMs, int request,
            MusicPlayback.Snapshot snapshot, AtomicBoolean cancelled) {
        CANCELLATION.set(cancelled);
        try {
            return findActive(application, key, title, artist, album, durationMs, request, snapshot);
        } finally {
            CANCELLATION.remove();
        }
    }

    private static Outcome findActive(android.content.Context application, String key, String title, String artist, String album, long durationMs, int request,
            MusicPlayback.Snapshot snapshot) {
        diagnostic(request, 10, RESULT_STARTED, DETAIL_NONE);

        String cleanTitle = cleanField(title);
        String cleanArtist = cleanField(artist);
        String cleanAlbum = cleanField(album);
        if (isInterrupted()) {
            diagnostic(request, 11, RESULT_CANCELLED, DETAIL_INTERRUPTED);
            return finish(request, RESULT_CANCELLED, SOURCE_NONE, false, null);
        }
        if (cleanTitle.length() == 0) {
            diagnostic(request, 11, RESULT_REJECTED, DETAIL_INVALID_TITLE);
            return finish(request, RESULT_NO_RESULT, SOURCE_NONE, false, null);
        }
        diagnostic(request, 11, RESULT_OK, cleanArtist.length() == 0 ? DETAIL_INPUT_READY + 1 : DETAIL_INPUT_READY);

        LyricMatch song = new LyricMatch(cleanTitle, cleanArtist, durationMs);
        key = "lrc16:" + key;
        CacheEntry cached = cacheGet(key, SystemClock.elapsedRealtime());
        if (cached != null && song.rejection(cached.lyric) == 0 && !isInterrupted()) {
            diagnostic(request, 12, RESULT_CACHE_HIT, DETAIL_CACHE_POSITIVE);
            return finish(request, RESULT_CACHE_HIT, SOURCE_CACHE, true, cached.lyric);
        }
        diagnostic(request, 12, cached == null ? RESULT_CACHE_MISS : RESULT_REJECTED, DETAIL_CACHE_POSITIVE);
        if (application != null && !isInterrupted()) {
            String previous = LyricFiles.restore(application, key, request, song);
            if (previous != null && !isInterrupted()) {
                cachePut(key, previous, SystemClock.elapsedRealtime());
                return finish(request, RESULT_CACHE_HIT, SOURCE_CACHE, true, previous);
            }
        }
        if (isInterrupted()) return finish(request, RESULT_CANCELLED, SOURCE_NONE, false, null);
        Online online = new Online(song, request, snapshot);
        String hit = online.resolve();
        if (isInterrupted()) return finish(request, RESULT_CANCELLED, SOURCE_NONE, false, null);
        if (hit != null) {
            cachePut(key, hit, SystemClock.elapsedRealtime());
            if (application != null && !isInterrupted()) LyricFiles.save(application, key, hit, request);
            return finish(request, RESULT_SYNCED, online.provider, true, hit);
        }
        long now = SystemClock.elapsedRealtime();
        long deadline = now + TOTAL_BUDGET_MS;
        boolean qishui = online.origin.equals("soda");
        String qishuiTrack = qishui ? online.sodaCandidate : "";
        if (isInterrupted()) return finish(request, RESULT_CANCELLED, SOURCE_NONE, false, null);
        Diagnostic.lyricTrace(request, 50, online.provider, now >= online.end ? 9 : online.errors > 0 ? 4 : 3,
                online.errors, online.attempt);
        String shortTitle = mainTitle(cleanTitle);
        int[] sources = {SOURCE_QISHUI, SOURCE_NETEASE, SOURCE_QQ, SOURCE_KUGOU, SOURCE_LRCLIB};
        LyricChoice best = null;
        boolean complete = online.errors == 0;
        boolean retryable = online.retryable || now >= online.end;
        for (int index = qishui ? 0 : 1; index < sources.length && !isInterrupted(); index++) {
            int provider = sources[index];
            long reserve = (sources.length - index - 1) * 1700L;
            long limit = Math.min(deadline - reserve, SystemClock.elapsedRealtime() + 4600L);
            Attempt attempt = new Attempt(provider, request, limit, online);
            diagnostic(request, 30, RESULT_STARTED, provider);
            LyricChoice candidate = null;
            try {
                candidate = attempt.search(cleanTitle, shortTitle, cleanArtist, cleanAlbum, durationMs, qishuiTrack);
            } catch (Exception malformed) {
                attempt.failure = DETAIL_BAD_RESPONSE;
            }
            if (candidate != null && (candidate.payload.synchronizedLyrics ? song.rejection(candidate.payload.text)
                    : song.conflicts(candidate.payload.text)) != 0) {
                diagnostic(request, 35, RESULT_REJECTED, provider);
                candidate = null;
            }
            int result = isInterrupted() ? RESULT_CANCELLED : candidate != null
                    ? (candidate.payload.synchronizedLyrics ? RESULT_SYNCED : RESULT_PLAIN)
                    : attempt.failure == DETAIL_RATE_LIMIT ? RESULT_THROTTLED
                    : attempt.failure != 0 ? RESULT_FAILED : RESULT_NO_RESULT;
            diagnostic(request, 39, result, provider * 100 + attempt.failure);
            complete &= attempt.failure == 0;
            retryable |= attempt.retryable;
            if (candidate != null && better(candidate, best)) best = candidate;
            if (best != null && best.payload.synchronizedLyrics) break;
        }
        if (isInterrupted()) return finish(request, RESULT_CANCELLED, SOURCE_NONE, false, null);
        if (best != null) {
            boolean synced = best.payload.synchronizedLyrics;
            if (synced) {
                cachePut(key, best.payload.text, SystemClock.elapsedRealtime());
                if (application != null && !isInterrupted()) LyricFiles.save(application, key, best.payload.text, request);
            }
            return finish(request, synced ? RESULT_SYNCED : RESULT_PLAIN, best.source, synced, best.payload.text, !synced && retryable);
        }
        return finish(request, complete ? RESULT_NO_RESULT : RESULT_FAILED, SOURCE_NONE, false, null, retryable);
    }

    private static Outcome finish(int request, int result, int source, boolean synchronizedLyrics, String lyric) {
        return finish(request, result, source, synchronizedLyrics, lyric, false);
    }

    private static Outcome finish(int request, int result, int source, boolean synchronizedLyrics, String lyric, boolean retryable) {
        int detail = source * 10 + (synchronizedLyrics ? 2 : lyric == null ? 0 : 1);
        diagnostic(request, 19, result, detail);
        return new Outcome(lyric, retryable);
    }

    private static void diagnostic(int request, int stage, int result, int detail) {
        try {
            Diagnostic.lyric(request, stage, result, detail);
        } catch (Throwable ignored) { }
    }

    private static boolean isInterrupted() {
        AtomicBoolean cancelled = CANCELLATION.get();
        return Thread.currentThread().isInterrupted() || cancelled != null && cancelled.get();
    }

    private static String cleanField(String value) {
        if (value == null) return "";
        StringBuilder cleaned = new StringBuilder(Math.min(value.length(), MAX_INPUT_CHARS));
        for (int index = 0; index < value.length() && cleaned.length() < MAX_INPUT_CHARS; index++) {
            char character = value.charAt(index);
            if (character >= 0x20 && character != 0x7f && Character.getType(character) != Character.FORMAT) cleaned.append(character);
        }
        return SPACE.matcher(cleaned.toString()).replaceAll(" ").trim();
    }

    static boolean hasTimedLyrics(String value) {
        return LyricMatch.timed(value);
    }

    private static CacheEntry cacheGet(String key, long now) {
        synchronized (CACHE_LOCK) {
            CacheEntry entry = CACHE.get(key);
            if (entry == null) return null;
            if (entry.expiresAt <= now) {
                CACHE.remove(key);
                cacheBytes -= entry.bytes;
                return null;
            }
            return entry;
        }
    }

    private static void cachePut(String key, String lyric, long now) {
        long ttl = POSITIVE_CACHE_MS;
        int size = key.length() * 2 + (lyric == null ? 0 : lyric.length() * 2);
        if (size > MAX_CACHE_BYTES) return;
        synchronized (CACHE_LOCK) {
            if (isInterrupted()) return;
            CacheEntry previous = CACHE.remove(key);
            if (previous != null) cacheBytes -= previous.bytes;
            while (CACHE.size() >= MAX_CACHE_ENTRIES || cacheBytes + size > MAX_CACHE_BYTES) {
                Iterator<Map.Entry<String, CacheEntry>> iterator = CACHE.entrySet().iterator();
                if (!iterator.hasNext()) break;
                CacheEntry removed = iterator.next().getValue();
                cacheBytes -= removed.bytes;
                iterator.remove();
            }
            CacheEntry entry = new CacheEntry(lyric, now + ttl, size);
            CACHE.put(key, entry);
            cacheBytes += size;
        }
    }

    private static String neteaseSearchUrl(String title, String artist) throws IOException {
        String query = title + (artist.length() == 0 ? "" : " " + artist);
        return "https://music.163.com/api/search/get/web?csrf_token=&s=" + encode(query)
                + "&type=1&offset=0&total=true&limit=10";
    }

    private static String lrclibSearchUrl(String title, String artist, String album) throws IOException {
        StringBuilder query = new StringBuilder(title);
        if (artist.length() != 0) query.append(' ').append(artist);
        if (album.length() != 0) query.append(' ').append(album);
        if (query.length() > MAX_QUERY_CHARS) query.setLength(MAX_QUERY_CHARS);
        return "https://lrclib.net/api/search?q=" + encode(query.toString());
    }

    private static String encode(String value) throws IOException {
        return URLEncoder.encode(value, "UTF-8").replace("+", "%20");
    }

    private static final class Online {
        final LyricMatch song;
        final int request;
        final String origin, direct, sodaCandidate;
        final long end = SystemClock.elapsedRealtime() + 24000L;
        final Map<String, HttpResponse> seen = new LinkedHashMap<String, HttpResponse>();
        final java.util.Set<String> recovered = new java.util.HashSet<String>();
        int recoveryCount;
        boolean retryable;
        int provider, errors, attempt;

        Online(LyricMatch song, int request, MusicPlayback.Snapshot snapshot) {
            this.song = song;
            this.request = request;
            String player = snapshot.playerPackage;
            String media = snapshot.mediaId;
            String id = "";
            String source = "";
            if (snapshot.qishui || "com.luna.music".equals(player)) {
                source = "soda";
                id = snapshot.qishui ? snapshot.qishuiTrack : shareId(media);
            } else if ("io.neta.music".equals(player) && media.contains(":")) {
                int split = media.indexOf(':');
                source = media.substring(0, split);
                id = media.substring(split + 1);
            } else if ("com.netease.cloudmusic".equals(player) || "com.netease.cloudmusic.car".equals(player)) {
                source = "netease";
                id = media;
            } else if ("cn.kuwo.player".equals(player) || "cn.kuwo.kwmusiccar".equals(player)) {
                source = "kuwo";
                id = media;
            } else if ("com.tencent.qqmusic".equals(player) || "com.tencent.qqmusiccar".equals(player)) {
                source = "qq";
            } else if ("com.kugou.android".equals(player) || "com.kugou.android.auto".equals(player)) {
                source = "kugou";
            }
            origin = source;
            if (source.equals("kuwo")) id = id.replaceFirst("^MUSIC_", "");
            if (source.equals("soda")) direct = id.matches("[0-9]{6,24}") ? id : "";
            else direct = (source.equals("netease") || source.equals("kuwo")) && id.matches("[1-9][0-9]{0,18}") ? id : "";
            boolean bare = source.equals("soda") && direct.isEmpty()
                    && ("com.luna.music".equals(player) || "com.luna.music.car".equals(player))
                    && (snapshot.lyricInput & (16 | 64 | 256)) == 0 && media.matches("[0-9]{19}")
                    && !song.title.isEmpty() && !song.artist.isEmpty() && song.duration > 0;
            sodaCandidate = bare ? media : source.equals("soda") ? direct : "";
            Diagnostic.lyricTrace(request, 56, 0, direct.isEmpty() ? bare ? 2 : 0 : 1,
                    snapshot.lyricInput, media.length(), sodaCandidate.length(), song.title.length(),
                    song.artist.length(), bounded(song.duration / 1000));
        }

        int[] priority() {
            if (origin.equals("soda")) return new int[] {4, 2, 5, 6, 7, 8, 3};
            if (origin.equals("qq")) return new int[] {5, 6, 7, 2, 8, 3};
            if (origin.equals("kugou")) return new int[] {6, 7, 5, 2, 8, 3};
            if (origin.equals("kuwo")) return new int[] {8, 6, 7, 5, 2, 3};
            return new int[] {2, 5, 6, 7, 8, 3};
        }

        String resolve() {
            for (int source : priority()) {
                if (isInterrupted() || SystemClock.elapsedRealtime() >= end) break;
                provider = source;
                long started = SystemClock.elapsedRealtime();
                int before = errors;
                String hit = null;
                Diagnostic.lyricTrace(request, 40, provider, 1, attempt, bounded(end - started));
                if (!direct.isEmpty() && (source == SOURCE_NETEASE && origin.equals("netease")
                        || source == SOURCE_KUWO && origin.equals("kuwo") || source == SOURCE_QISHUI)) {
                    hit = fetch(true);
                }
                if (hit == null && !isInterrupted() && SystemClock.elapsedRealtime() < end) hit = fetch(false);
                long now = SystemClock.elapsedRealtime();
                int state = isInterrupted() ? 5 : now >= end ? 9 : hit != null ? 11 : errors > before ? 4 : 3;
                Diagnostic.lyricTrace(request, 49, provider, state, attempt, bounded(now - started));
                if (state == 11) return hit;
            }
            return null;
        }

        private String fetch(boolean byId) {
            int mode = byId ? 1 : 2;
            Diagnostic.lyricTrace(request, 41, provider, mode, attempt + 1);
            String text = null;
            int rejection;
            try {
                text = byId ? detail(direct, "") : search();
                rejection = song.rejection(text);
            } catch (IOException failure) {
                rejection = 7;
            } catch (Exception malformed) {
                errors++;
                rejection = 8;
            }
            if (isInterrupted()) rejection = 10;
            else if (SystemClock.elapsedRealtime() >= end) rejection = 9;
            Diagnostic.lyricTrace(request, 45, provider, mode, attempt, rejection);
            return rejection == 0 ? LyricMatch.clean(text) : null;
        }

        private String requestKey(String url, String form) {
            if (url.startsWith("https://music.163.com/api/song/lyric?id=")) return url.split("&", 2)[0];
            if (url.startsWith("https://c.y.qq.com/lyric/")) return "qq/" + url.split("songmid=", 2)[1].split("&", 2)[0];
            if (url.startsWith("https://lyrics.kugou.com/download?")) return "kg/" + url.split("&id=", 2)[1].split("&", 2)[0];
            if (url.startsWith("https://lyrics.kugou.com/search?") && url.endsWith("&hash=")) return url.substring(0, url.length() - 6);
            return url + "\n" + form;
        }

        HttpResponse call(int source, String url, String form, int phase, long limit) {
            int number = ++attempt;
            String key = requestKey(url, form);
            if (SystemClock.elapsedRealtime() >= limit) return HttpResponse.failure(0, 4);
            if (isInterrupted()) return HttpResponse.cancelled();
            HttpResponse previous = seen.get(key);
            if (previous != null) {
                int decision = recoveryDecision(previous, recovered.contains(key), recoveryCount, limit - SystemClock.elapsedRealtime());
                Diagnostic.lyricTrace(request, 57, source, phase, number, decision, recoveryCount, previous.status, previous.failureKind);
                if (decision != 1) {
                    Diagnostic.lyricTrace(request, 46, source, phase, number, previous.status);
                    return previous;
                }
            }
            ProviderGate gate = GATES[source];
            long start = SystemClock.elapsedRealtime();
            Diagnostic.lyricTrace(request, 42, source, phase, number, bounded(limit - start));
            HttpResponse reply;
            if (isInterrupted()) reply = HttpResponse.cancelled();
            else if (!gate.acquire(limit)) reply = isInterrupted() ? HttpResponse.cancelled()
                    : HttpResponse.failure(0, SystemClock.elapsedRealtime() >= limit ? 4 : 6);
            else {
                if (previous != null) { recovered.add(key); recoveryCount++; }
                reply = timedRequest(url, form, Math.min(limit, SystemClock.elapsedRealtime() + 4000L), source);
                if (!reply.cancelled) gate.record(reply.status, reply.failureKind == 2 ? 0 : reply.failureKind);
            }
            int reason = reply.cancelled ? DETAIL_INTERRUPTED : reply.body == null ? statusDetail(reply) : 0;
            if (reason != 0 && !reply.cancelled) {
                errors++;
                retryable |= reply.status == 0 || reply.status >= 500 || reply.status == 429 || reason == DETAIL_EMPTY_RESPONSE;
            }
            Diagnostic.lyricTrace(request, 43, source, phase, number, reply.status, reason, bounded(SystemClock.elapsedRealtime() - start));
            Diagnostic.lyricTrace(request, 59, source, phase, number, reply.status, reply.failureKind,
                    reply.body == null ? 0 : bounded(reply.body.length()), responseShape(reply.body));
            if (!reply.cancelled && reply.failureKind != 6) seen.put(key, reply);
            return reply;
        }

        private String body(String url, String form, int phase) throws IOException {
            if (isInterrupted() || SystemClock.elapsedRealtime() >= end) throw new IOException();
            HttpResponse reply = call(provider, url, form, phase, end);
            if (reply.body == null || isInterrupted() || SystemClock.elapsedRealtime() >= end) throw new IOException();
            return reply.body;
        }

        private JSONObject json(String url, String form, int phase) throws Exception {
            JSONObject root = new JSONObject(body(url, form, phase));
            int code = root.optInt("code", 0);
            int status = root.optInt("status_code", 0);
            if (provider == SOURCE_KUGOU || provider == SOURCE_MOBILE) {
                int service = root.optInt("status", 200);
                if (service != 1 && service != 200) status = service == 0 ? -1 : service;
            }
            int ret = root.optInt("retcode", 0);
            int business = status != 0 ? status : ret != 0 ? ret : code;
            if (business != 0 && business != 200) {
                Diagnostic.lyricTrace(request, 47, provider, phase, attempt, business);
                errors++;
                throw new IOException();
            }
            return root;
        }

        private String search() throws Exception {
            String query = encode((song.title + " " + song.artist).trim());
            JSONArray rows;
            if (provider == SOURCE_NETEASE) {
                JSONObject root = json("https://music.163.com/api/search/get/web", "s=" + query + "&type=1&limit=10&offset=0", 1);
                rows = array(root.optJSONObject("result"), "songs");
            } else if (provider == SOURCE_QQ) {
                JSONObject root = json("https://c.y.qq.com/soso/fcgi-bin/client_search_cp?format=json&n=6&w=" + query, "", 1);
                JSONObject data = root.optJSONObject("data");
                rows = array(data == null ? null : data.optJSONObject("song"), "list");
            } else if (provider == SOURCE_QISHUI) {
                JSONObject root = json(queryUrl(provider, song.title, song.artist, "", song.duration), "", 1);
                JSONArray groups = array(root, "result_groups");
                rows = new JSONArray();
                for (int group = 0; group < groups.length() && !isInterrupted(); group++) {
                    JSONArray list = array(groups.optJSONObject(group), "data");
                    for (int index = 0; index < list.length(); index++) {
                        JSONObject row = list.optJSONObject(index);
                        JSONObject entity = row == null ? null : row.optJSONObject("entity");
                        if (entity != null && entity.optJSONObject("track") != null) rows.put(entity.optJSONObject("track"));
                    }
                }
            } else if (provider == SOURCE_KUWO) {
                rows = array(json("https://search.kuwo.cn/r.s?all=" + query
                        + "&ft=music&itemset=web_2013&client=kt&pn=0&rn=6&rformat=json", "", 1), "abslist");
            } else if (provider == SOURCE_KUGOU || provider == SOURCE_MOBILE) {
                String hash = "";
                if (provider == SOURCE_MOBILE) {
                    JSONObject root = json("https://mobilecdn.kugou.com/api/v3/search/song?keyword=" + query
                            + "&page=1&pagesize=6&showtype=1", "", 1);
                    JSONObject match = pick(array(root.optJSONObject("data"), "info"), SOURCE_MOBILE);
                    if (match == null) return null;
                    hash = match.optString("hash", "");
                    if (hash.isEmpty() || hash.length() > 128) return null;
                }
                String keyword = song.artist.isEmpty() ? song.title : song.artist + " - " + song.title;
                rows = array(json("https://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword=" + encode(keyword)
                        + "&duration=" + song.duration + (hash.isEmpty() ? "" : "&hash=" + encode(hash)), "", hash.isEmpty() ? 1 : 3), "candidates");
            } else {
                String first = "https://lrclib.net/api/search?track_name=" + encode(song.title) + "&artist_name=" + encode(song.artist);
                JSONObject match = pick(new JSONArray(body(first, "", 1)), SOURCE_LRCLIB);
                if (match == null) match = pick(new JSONArray(body("https://lrclib.net/api/search?q=" + query, "", 4)), SOURCE_LRCLIB);
                return match == null ? null : match.optString("syncedLyrics", "");
            }
            JSONObject match = pick(rows, provider == SOURCE_MOBILE ? SOURCE_KUGOU : provider);
            if (match == null) return null;
            String id = match.optString("id", "");
            if (provider == SOURCE_QQ) id = match.optString("songmid", match.optString("mid", ""));
            if (provider == SOURCE_KUWO) id = match.optString("MUSICRID", "").replaceFirst("^MUSIC_", "");
            return detail(id, match.optString("accesskey", ""));
        }

        private static JSONArray array(JSONObject root, String field) {
            JSONArray value = root == null ? null : root.optJSONArray(field);
            return value == null ? new JSONArray() : value;
        }

        private JSONObject pick(JSONArray rows, int type) {
            JSONObject winner = null;
            int best = -999, versions = 0, titles = 0, low = 0, unavailable = 0, plain = 0;
            for (int index = 0; index < Math.min(MAX_RESULTS, rows.length()) && !isInterrupted() && SystemClock.elapsedRealtime() < end; index++) {
                JSONObject item = rows.optJSONObject(index);
                if (item == null) { unavailable++; continue; }
                String name = item.optString("name", "");
                String artist = "";
                long duration = item.optLong("duration");
                if (type == SOURCE_NETEASE || type == SOURCE_QQ) {
                    JSONObject first = array(item, type == SOURCE_QQ ? "singer" : "artists").optJSONObject(0);
                    if (first != null) artist = first.optString("name", "");
                    if (type == SOURCE_QQ) {
                        name = item.optString("songname", "");
                        duration = item.optLong("interval") * 1000L;
                    }
                } else if (type == SOURCE_QISHUI) {
                    if (item.optString("id", "").isEmpty()) { unavailable++; continue; }
                    artist = joinArtists(item.optJSONArray("artists"));
                } else if (type == SOURCE_KUWO) {
                    name = item.optString("SONGNAME", "");
                    artist = item.optString("ARTIST", "");
                    duration = 0;
                } else if (type == SOURCE_KUGOU) {
                    name = item.optString("song", "");
                    artist = item.optString("singer", "");
                } else {
                    if (duration > 0 && duration < 10000) duration *= 1000L;
                    if (type == SOURCE_MOBILE) {
                        name = item.optString("songname", "");
                        artist = item.optString("singername", "");
                        if (duration <= 0) duration = item.optLong("timelength");
                    } else {
                        if (item.optBoolean("instrumental")) { unavailable++; continue; }
                        if (!LyricMatch.timed(item.optString("syncedLyrics", ""))) { plain++; continue; }
                        name = item.optString("trackName", name);
                        artist = item.optString("artistName", item.optString("artist", ""));
                    }
                }
                int score = publicScore(song.title, song.artist, song.duration, name, artist, duration);
                if (type == SOURCE_QISHUI && (song.score(name, artist, duration) < LyricMatch.MIN_SCORE
                        || song.duration > 0 && duration > 0
                        && absoluteDifference(song.duration, duration) > MAX_DURATION_DELTA_MS)) {
                    low++;
                    continue;
                }
                if (index < 3) {
                    int titleScore = points(song.title, name, 100, 55, -80);
                    int artistScore = points(song.artist, artist, 70, 45, -45);
                    Diagnostic.lyricTrace(request, 58, provider, type, index, score, titleScore,
                            artistScore, durationPoints(song.duration, duration),
                            bounded(Math.abs(song.duration - duration)), name.length(), artist.length(), LyricMatch.MIN_SCORE);
                }
                if (score == LyricMatch.VERSION) versions++;
                else if (score == LyricMatch.TITLE) titles++;
                else if (score < LyricMatch.MIN_SCORE) low++;
                else if (score > best) winner = item;
                best = Math.max(score, best);
            }
            Diagnostic.lyricTrace(request, 44, provider, type, attempt, rows.length(), versions, titles, low,
                    unavailable, plain, best, LyricMatch.MIN_SCORE);
            return winner;
        }

        private String detail(String id, String access) throws Exception {
            if (id.isEmpty() || id.length() > 128) return null;
            if (provider == SOURCE_NETEASE) {
                if (!id.matches("[0-9]{1,19}")) return null;
                JSONObject root = json("https://music.163.com/api/song/lyric?id=" + id + "&lv=-1&kv=-1&tv=-1&yv=-1&rv=-1", "", 2);
                return layers(layer(root, "lrc"), layer(root, "rlyric"), layer(root, "tlyric"));
            }
            if (provider == SOURCE_QQ) {
                JSONObject root = json("https://c.y.qq.com/lyric/fcgi-bin/fcg_query_lyric_new.fcg?songmid=" + encode(id)
                        + "&g_tk=5381&format=json&loginUin=0&hostUin=0&inCharset=utf8&outCharset=utf-8&notice=0&platform=yqq.json&needNewCode=0", "", 2);
                String translation;
                try { translation = decoded(root, "trans"); } catch (IllegalArgumentException invalid) { translation = ""; }
                return layers(decoded(root, "lyric"), "", translation);
            }
            if (provider == SOURCE_KUGOU || provider == SOURCE_MOBILE) {
                if (access.isEmpty() || access.length() > 256) return null;
                JSONObject root = json("https://lyrics.kugou.com/download?ver=1&client=pc&id=" + encode(id)
                        + "&accesskey=" + encode(access) + "&fmt=lrc&charset=utf8", "", 2);
                return decoded(root, "content");
            }
            JSONArray rows;
            boolean soda = provider == SOURCE_QISHUI;
            if (soda) {
                if (!id.matches("[0-9]{6,24}")) return null;
                JSONObject audio = shareAudio(body(qishuiUrl(id), "", 2), id);
                JSONObject identity = audio == null ? null : audio.optJSONObject("trackInfo");
                if (identity == null) identity = audio;
                if (!verifiedSoda(identity, id, song)) {
                    Diagnostic.lyricTrace(request, 56, 1, 0, 1);
                    return null;
                }
                Diagnostic.lyricTrace(request, 56, 1, 1, 1);
                rows = array(audio.optJSONObject("lyrics"), "sentences");
            } else {
                JSONObject root = json("https://www.kuwo.cn/openapi/v1/www/lyric/getlyric?musicId=" + encode(id), "", 2);
                rows = array(root.optJSONObject("data"), "lrclist");
            }
            StringBuilder lrc = new StringBuilder();
            for (int index = 0; index < Math.min(4096, rows.length()) && !isInterrupted(); index++) {
                if (SystemClock.elapsedRealtime() >= end || lrc.length() > MAX_LYRIC_CHARS) return null;
                JSONObject row = rows.optJSONObject(index);
                if (row == null) continue;
                long millis = soda ? row.optLong("startMs", -1) : (long) (row.optDouble("time", -1) * 1000);
                if (millis < 0 || millis >= 60000000L) continue;
                String text = row.optString(soda ? "text" : "lineLyric", "").trim();
                if (soda && text.isEmpty()) {
                    JSONArray words = array(row, "words");
                    StringBuilder joined = new StringBuilder();
                    for (int wordIndex = 0; wordIndex < Math.min(1024, words.length()); wordIndex++) {
                        JSONObject word = words.optJSONObject(wordIndex);
                        if (word != null) joined.append(word.optString("text", word.optString("word", "")));
                    }
                    text = joined.toString();
                }
                if (!text.isEmpty()) lrc.append(String.format(Locale.ROOT, "[%02d:%02d.%03d]", millis / 60000,
                        millis / 1000 % 60, millis % 1000)).append(text.replace('\r', ' ').replace('\n', ' ')).append('\n');
            }
            return lrc.toString();
        }

        private String layers(String original, String phonetic, String translation) {
            if (!LyricMatch.timed(original)) return LyricMatch.timed(translation) ? translation : original;
            StringBuilder merged = new StringBuilder(original);
            for (String layer : new String[] {phonetic, translation}) {
                if (LyricMatch.timed(layer) && !original.equals(layer) && merged.length() + 1 + layer.length() <= MAX_LYRIC_CHARS) {
                    merged.append('\n').append(layer);
                }
            }
            return merged.toString();
        }

        private String layer(JSONObject root, String name) {
            JSONObject data = root.optJSONObject(name);
            return data == null ? "" : data.optString("lyric", "");
        }

        private String decoded(JSONObject root, String key) {
            byte[] bytes = Base64.decode(root.optString(key, ""), Base64.DEFAULT);
            String text = new String(bytes, java.nio.charset.StandardCharsets.UTF_8);
            return text.indexOf('\uFFFD') == -1 ? text : "";
        }
    }

    private static final java.util.concurrent.ThreadPoolExecutor HTTP = new java.util.concurrent.ThreadPoolExecutor(
            1, 1, 30L, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.ArrayBlockingQueue<Runnable>(1));

    private static HttpResponse timedRequest(final String url, final String form, final long deadline, final int provider) {
        if (isInterrupted()) return HttpResponse.cancelled();
        java.util.concurrent.Future<HttpResponse> task = HTTP.submit(new java.util.concurrent.Callable<HttpResponse>() {
            public HttpResponse call() { return get(url, form, deadline, provider); }
        });
        try {
            HttpResponse reply = task.get(Math.max(0, deadline - SystemClock.elapsedRealtime()), java.util.concurrent.TimeUnit.MILLISECONDS);
            return SystemClock.elapsedRealtime() >= deadline ? HttpResponse.failure(0, 4) : reply;
        } catch (InterruptedException cancelled) {
            Thread.currentThread().interrupt();
            return HttpResponse.cancelled();
        } catch (java.util.concurrent.TimeoutException timeout) {
            return HttpResponse.failure(0, 4);
        } catch (java.util.concurrent.ExecutionException failure) {
            return HttpResponse.failure(0, 1);
        } finally {
            if (!task.isDone()) task.cancel(true);
            HTTP.purge();
        }
    }

    private static final class Attempt {
        final int provider;
        final int request;
        final long deadline;
        int failure;
        boolean retryable;

        final Online online;

        Attempt(int provider, int request, long deadline, Online online) {
            this.online = online;
            this.provider = provider;
            this.request = request;
            this.deadline = deadline;
        }

        private String fetch(String address, int stage) {
            long started = SystemClock.elapsedRealtime();
            HttpResponse response = online.call(provider, address, "", stage, deadline);
            boolean empty = response.status == 200 && response.failureKind != 3
                    && (response.body == null || response.body.trim().isEmpty());
            diagnostic(request, stage, response.status == 0 ? RESULT_FAILED : response.status,
                    bounded(SystemClock.elapsedRealtime() - started));
            if (response.body == null || response.body.trim().isEmpty()) {
                failure = response.cancelled ? DETAIL_INTERRUPTED : statusDetail(response);
                retryable |= !response.cancelled && (empty || response.status == 0 || response.status >= 500);
                diagnostic(request, stage, RESULT_FAILED, failure);
                return null;
            }
            return response.body;
        }

        LyricChoice search(String title, String main, String artist, String album, long duration, String share)
                throws Exception {
            if (provider == SOURCE_QISHUI && !share.isEmpty() && duration > 0 && !artist.isEmpty()) {
                diagnostic(request, 31, RESULT_STARTED, 3);
                LyricChoice direct = byTrack(share, title, artist, album, duration);
                if (direct != null) return direct;
            }
            String simplifiedArtist = canonicalArtist(artist);
            boolean canRefine = !title.equals(main) || !artist.equals(simplifiedArtist)
                    || (provider == SOURCE_LRCLIB && !album.isEmpty());
            boolean conciseFirst = provider == SOURCE_KUGOU || provider == SOURCE_QQ;
            for (int pass = 0; pass < (canRefine && !conciseFirst ? 2 : 1); pass++) {
                boolean refined = pass != 0 || conciseFirst;
                String queryTitle = refined ? main : title;
                String queryArtist = refined ? simplifiedArtist : artist;
                diagnostic(request, 31, RESULT_STARTED, refined ? 2 : 1);
                String address = queryUrl(provider, queryTitle, queryArtist, refined ? "" : album, duration);
                String body = fetch(address, 32);
                if (body == null) break;
                SearchBatch batch;
                if (provider == SOURCE_NETEASE) batch = parseNetease(body, title, artist, album, duration);
                else if (provider == SOURCE_LRCLIB) batch = parseLrclib(body, title, artist, album, duration);
                else batch = parseCatalog(provider, body, title, artist, album, duration);
                diagnostic(request, 33, batch.badResponse ? RESULT_FAILED : RESULT_OK, batch.candidates.size());
                emitRejections(request, 33, batch.rejections);
                if (batch.badResponse) { failure = DETAIL_BAD_RESPONSE; break; }
                if (batch.candidates.isEmpty()) continue;
                if (provider == SOURCE_LRCLIB) {
                    LyricChoice match = bestLrclibChoice(batch.candidates);
                    if (match == null) diagnostic(request, 35, RESULT_EMPTY_LYRICS, 0);
                    return match;
                }
                LyricChoice best = null;
                for (int index = 0; index < Math.min(3, batch.candidates.size()); index++) {
                    RankedCandidate match = batch.candidates.get(index);
                    if (provider == SOURCE_QISHUI) {
                        String identified = shareId(match.url);
                        if (share.equals(identified)) continue;
                        LyricChoice selected = byTrack(identified, title, artist, album, duration);
                        if (selected != null) return selected;
                        continue;
                    }
                    diagnostic(request, 34, RESULT_STARTED, index + 1);
                    String response = fetch(match.url, 34);
                    if (response == null) break;
                    LyricPayload payload;
                    try {
                        if (provider == SOURCE_NETEASE) payload = parseNeteaseLyric(response);
                        else payload = decodeLyrics(response, provider);
                    } catch (Exception invalid) {
                        failure = DETAIL_BAD_RESPONSE;
                        diagnostic(request, 35, RESULT_FAILED, failure);
                        continue;
                    }
                    if (payload == null) {
                        diagnostic(request, 35, RESULT_EMPTY_LYRICS, index + 1);
                        continue;
                    }
                    diagnostic(request, 35, payload.synchronizedLyrics ? RESULT_SYNCED : RESULT_PLAIN, index + 1);
                    LyricChoice choice = new LyricChoice(match, payload, provider);
                    if (better(choice, best)) best = choice;
                    if (payload.synchronizedLyrics) break;
                }
                return best;
            }
            return null;
        }

        private LyricChoice byTrack(String id, String title, String artist, String album, long duration) {
            if (id.isEmpty() || artist.isEmpty() || duration <= 0) return null;
            String[] pages = { "https://beta-luna.douyin.com/luna/h5/seo_track?track_id=" + id + "&device_platform=web",
                    qishuiUrl(id), "https://api.qishui.com/luna/pc/track_v2?track_id=" + id
                    + "&media_type=track&aid=386088&device_platform=web&channel=pc_web" };
            for (int index = 0; index < pages.length && !isInterrupted(); index++) {
                diagnostic(request, 36, RESULT_STARTED, index + 1);
                String body = fetch(pages[index], 34);
                if (body == null) {
                    diagnostic(request, 36, RESULT_FAILED, index + 1);
                    if (failure != DETAIL_EMPTY_RESPONSE && index != 1) break;
                    continue;
                }
                try {
                    JSONObject root = index == 1 ? shareAudio(body, id) : new JSONObject(body);
                    JSONObject status = root == null ? null : root.optJSONObject("status_info");
                    if (root == null || (root.has("status_code") && root.optInt("status_code", -1) != 0)
                            || (status != null && status.has("status_code") && status.optInt("status_code", -1) != 0)) {
                        diagnostic(request, 36, RESULT_REJECTED, index + 1);
                        continue;
                    }
                    JSONObject envelope = index == 0 ? root.optJSONObject("seo_track") : root;
                    JSONObject track = envelope == null ? null : envelope.optJSONObject(index == 1 ? "trackInfo" : "track");
                    if (!verifiedSoda(track, id, online.song)) {
                        Diagnostic.lyricTrace(request, 56, 1, 0, index + 2);
                        diagnostic(request, 36, RESULT_REJECTED, index + 1);
                        continue;
                    }
                    Diagnostic.lyricTrace(request, 56, 1, 1, index + 2);
                    int[] reasons = new int[6];
                    RankedCandidate candidate = qishuiCandidate(track, title, artist, album, duration, reasons);
                    if (candidate == null) {
                        emitRejections(request, 33, reasons);
                        diagnostic(request, 36, RESULT_REJECTED, index + 1);
                        return null;
                    }
                    JSONObject lyric = envelope.optJSONObject("lyric");
                    if (lyric == null) lyric = root.optJSONObject("lyric");
                    LyricPayload payload = index == 1 ? sentences(root, duration)
                            : lyric == null ? null : fromMilliseconds(lyric.optString("content", ""), duration);
                    if (payload != null && payload.synchronizedLyrics) {
                        diagnostic(request, 36, RESULT_SYNCED, index + 1);
                        failure = 0;
                        return new LyricChoice(candidate, payload, provider);
                    }
                    diagnostic(request, 36, RESULT_EMPTY_LYRICS, index + 1);
                } catch (org.json.JSONException invalid) {
                    diagnostic(request, 36, RESULT_FAILED, index + 1);
                    failure = DETAIL_BAD_RESPONSE;
                }
            }
            return null;
        }
    }

    private static String queryUrl(int provider, String title, String artist, String album, long duration) throws IOException {
        if (provider == SOURCE_NETEASE) return neteaseSearchUrl(title, artist);
        if (provider == SOURCE_LRCLIB) return lrclibSearchUrl(title, artist, album);
        String query = encode((title + " " + artist).trim());
        if (provider == SOURCE_QISHUI) return "https://api.qishui.com/luna/pc/search/track?q=" + query
                + "&cursor=0&search_method=input&aid=386088&device_platform=web&channel=pc_web";
        if (provider == SOURCE_QQ) return "https://c.y.qq.com/soso/fcgi-bin/client_search_cp?format=json&p=1&n=10&w=" + query;
        return "https://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword="
                + encode(artist.isEmpty() ? title : artist + " - " + title) + "&duration=" + duration + "&hash=";
    }

    private static String qishuiUrl(String id) {
        return "https://www.qishui.com/share/track?track_id=" + id;
    }

    private static HttpResponse get(String address, String form, long deadline, int provider) {
        HttpsURLConnection connection = null;
        try {
            if (isInterrupted()) return HttpResponse.cancelled();
            long remaining = deadline - SystemClock.elapsedRealtime();
            if (remaining <= 0L) return HttpResponse.failure(0, 4);
            URL url = new URL(address);
            if (!"https".equalsIgnoreCase(url.getProtocol())) return HttpResponse.failure(0, 5);
            connection = (HttpsURLConnection) url.openConnection();
            connection.setRequestMethod(form.isEmpty() ? "GET" : "POST");
            connection.setConnectTimeout((int) Math.min(CONNECT_TIMEOUT_MS, remaining));
            connection.setReadTimeout((int) Math.min(READ_TIMEOUT_MS, remaining));
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            int maxBytes = provider == SOURCE_QISHUI ? 1024 * 1024 : MAX_RESPONSE_BYTES;
            connection.setRequestProperty("Accept", "application/json");
            connection.setRequestProperty("Accept-Charset", "utf-8");
            if (provider != SOURCE_LRCLIB) {
                if (provider == SOURCE_NETEASE) connection.setRequestProperty("Referer", "https://music.163.com/");
                if (provider == SOURCE_QQ) connection.setRequestProperty("Referer", "https://y.qq.com/");
                if (provider == SOURCE_QISHUI) connection.setRequestProperty("Referer", "https://www.qishui.com/");
                connection.setRequestProperty("User-Agent",
                        "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 Chrome/120.0 Mobile Safari/537.36");
            } else {
                connection.setRequestProperty("User-Agent", "HozonLyricSearch/1.0 (Android)");
            }
            if (provider == SOURCE_KUWO) connection.setRequestProperty("Referer", "https://www.kuwo.cn/");
            if (provider == SOURCE_LRCLIB) connection.setRequestProperty("Lrclib-Client", "HozonLyricSearch/1.0 (Android)");
            if (provider == SOURCE_KUGOU || provider == SOURCE_MOBILE) connection.setRequestProperty("User-Agent", "Mozilla/5.0");
            if (!form.isEmpty()) {
                connection.setDoOutput(true);
                connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
                try (java.io.OutputStream output = connection.getOutputStream()) {
                    output.write(form.getBytes("UTF-8"));
                }
            }
            int status = connection.getResponseCode();
            if (isInterrupted()) return HttpResponse.cancelled();
            if (status != 200) return HttpResponse.status(status);
            long contentLength = connection.getContentLengthLong();
            if (contentLength > maxBytes) return HttpResponse.failure(status, 3);
            InputStream input = connection.getInputStream();
            if (input == null) return HttpResponse.failure(status, 2);
            byte[] bytes;
            try (InputStream response = input; ByteArrayOutputStream output = new ByteArrayOutputStream()) {
                byte[] buffer = new byte[4096];
                int total = 0;
                int count;
                while ((count = response.read(buffer)) != -1) {
                    if (isInterrupted()) return HttpResponse.cancelled();
                    if (SystemClock.elapsedRealtime() >= deadline) return HttpResponse.failure(0, 4);
                    total += count;
                    if (total > maxBytes) return HttpResponse.failure(status, 3);
                    output.write(buffer, 0, count);
                }
                bytes = output.toByteArray();
            }
            if (isInterrupted()) return HttpResponse.cancelled();
            String body = new String(bytes, "UTF-8");
            return body.trim().isEmpty() ? HttpResponse.failure(status, 2) : HttpResponse.body(status, body);
        } catch (java.net.SocketTimeoutException timeout) {
            return HttpResponse.failure(0, 4);
        } catch (Exception ignored) {
            return isInterrupted() ? HttpResponse.cancelled() : HttpResponse.failure(0, 1);
        } finally {
            if (connection != null) connection.disconnect();
        }
    }

    private static SearchBatch parseCatalog(int provider, String body, String title, String artist, String album,
            long duration) throws Exception {
        SearchBatch batch = new SearchBatch();
        JSONObject root = new JSONObject(body);
        if (provider == SOURCE_QISHUI) {
            if (root.optInt("status_code", 0) != 0) { batch.badResponse = true; return batch; }
            JSONArray groups = root.getJSONArray("result_groups");
            int inspected = 0;
            for (int group = 0; group < Math.min(16, groups.length()) && !isInterrupted(); group++) {
                JSONArray entries = groups.getJSONObject(group).optJSONArray("data");
                if (entries == null) continue;
                for (int row = 0; row < entries.length() && inspected < 20; row++) {
                    JSONObject entity = entries.getJSONObject(row).optJSONObject("entity");
                    JSONObject track = entity == null ? null : entity.optJSONObject("track");
                    if (track == null) continue;
                    inspected++;
                    RankedCandidate candidate = qishuiCandidate(track, title, artist, album, duration, batch.rejections);
                    if (candidate != null) batch.candidates.add(candidate);
                }
            }
        } else {
            boolean qq = provider == SOURCE_QQ;
            if (qq ? root.optInt("code", -1) != 0 : root.optInt("status", -1) != 200) {
                batch.badResponse = true;
                return batch;
            }
            JSONArray songs = qq ? root.getJSONObject("data").getJSONObject("song").getJSONArray("list")
                    : root.getJSONArray("candidates");
            for (int index = 0; index < Math.min(MAX_RESULTS, songs.length()) && !isInterrupted(); index++) {
                JSONObject song = songs.optJSONObject(index);
                if (song == null) continue;
                String name = song.optString(qq ? "songname" : "song", "");
                String singer = qq ? joinArtists(song.optJSONArray("singer")) : song.optString("singer", "");
                long millis = qq ? song.optLong("interval") * 1000L : song.optLong("duration");
                long id = song.optLong(qq ? "songid" : "id");
                RankedCandidate candidate = rank(id, name, singer, song.optString("albumname", ""), millis, null,
                        title, artist, album, duration, batch.rejections);
                if (candidate == null || id <= 0) continue;
                if (qq) {
                    String mid = song.optString("songmid", "");
                    if (!mid.matches("[a-zA-Z0-9]{5,40}")) continue;
                    candidate.url = "https://c.y.qq.com/lyric/fcgi-bin/fcg_query_lyric_new.fcg?format=json&nobase64=0&songmid=" + mid;
                } else {
                    String key = song.optString("accesskey", "");
                    if (key.isEmpty() || key.length() > 256) continue;
                    candidate.url = "https://lyrics.kugou.com/download?ver=1&client=pc&fmt=lrc&charset=utf8&id="
                            + id + "&accesskey=" + encode(key);
                }
                batch.candidates.add(candidate);
            }
        }
        sortCandidates(batch.candidates);
        return batch;
    }

    private static RankedCandidate qishuiCandidate(JSONObject track, String title, String artist, String album,
            long duration, int[] rejections) {
        String id = track.optString("id", "");
        if (!id.matches("[0-9]{6,24}")) return null;
        JSONObject record = track.optJSONObject("album");
        RankedCandidate candidate = rank(track.optLong("id"), track.optString("name", ""),
                joinArtists(track.optJSONArray("artists")), record == null ? "" : record.optString("name", ""),
                track.optLong("duration"), null, title, artist, album, duration, rejections);
        if (candidate != null) candidate.url = qishuiUrl(id);
        return candidate;
    }

    private static LyricPayload decodeLyrics(String body, int provider) throws org.json.JSONException {
        JSONObject root = new JSONObject(body);
        boolean qq = provider == SOURCE_QQ;
        if (qq ? root.optInt("code", -1) != 0 || root.optInt("retcode", 0) != 0 : root.optInt("status", -1) != 200)
            return null;
        String encoded = root.optString(qq ? "lyric" : "content", "");
        if (encoded.isEmpty()) return null;
        byte[] bytes = Base64.decode(encoded, Base64.DEFAULT);
        if (bytes.length > 4 * MAX_LYRIC_CHARS) return null;
        String decoded = new String(bytes, java.nio.charset.StandardCharsets.UTF_8);
        if (decoded.indexOf('\uFFFD') >= 0) return null;
        return usablePayload(decoded);
    }

    private static LyricPayload fromMilliseconds(String raw, long duration) {
        if (raw.isEmpty() || raw.length() > MAX_LYRIC_CHARS) return null;
        if (hasTimedLyrics(raw)) return usablePayload(raw);
        Pattern stamp = Pattern.compile("^\\[([0-9]{1,9}),[0-9]{1,9}\\](.*)$");
        Pattern word = Pattern.compile("<[0-9]{1,9},[0-9]{1,9}(?:,[0-9]{1,4})?>");
        StringBuilder output = new StringBuilder();
        long last = -1;
        for (String line : raw.split("\\r?\\n", 4097)) {
            if (isInterrupted() || output.length() > MAX_LYRIC_CHARS) return null;
            Matcher match = stamp.matcher(line);
            if (!match.matches()) continue;
            long time = Long.parseLong(match.group(1));
            if (time < last || time > duration + MAX_DURATION_DELTA_MS || time >= 60000000L) return null;
            last = time;
            output.append(String.format(Locale.ROOT, "[%02d:%02d.%03d]", time / 60000, time / 1000 % 60, time % 1000))
                    .append(word.matcher(match.group(2)).replaceAll("")).append('\n');
        }
        return usablePayload(output.toString());
    }

    private static JSONObject shareAudio(String page, String expected) throws org.json.JSONException {
        int marker = page.indexOf("_ROUTER_DATA");
        int start = marker < 0 ? -1 : page.indexOf('=', marker);
        if (start < 0 || start - marker > 30) return null;
        Object data = new JSONTokener(page.substring(start + 1)).nextValue();
        if (!(data instanceof JSONObject)) return null;
        JSONObject details = ((JSONObject) data).getJSONObject("loaderData").getJSONObject("track_page");
        JSONObject audio = details.getJSONObject("audioWithLyricsOption");
        return expected.equals(details.optString("track_id", ""))
                && expected.equals(audio.optString("track_id", "")) ? audio : null;
    }

    private static LyricPayload sentences(JSONObject audio, long duration) throws org.json.JSONException {
        JSONArray lines = audio.getJSONObject("lyrics").getJSONArray("sentences");
        StringBuilder lrc = new StringBuilder();
        long previous = -1;
        for (int index = 0; index < Math.min(lines.length(), 4096); index++) {
            if (isInterrupted() || lrc.length() >= MAX_LYRIC_CHARS) return null;
            JSONObject line = lines.getJSONObject(index);
            long millis = line.optLong("startMs", -1);
            if (millis < 0 || millis < previous || millis >= 60000000L || millis > duration + MAX_DURATION_DELTA_MS) return null;
            previous = millis;
            String text = line.optString("text", "");
            JSONArray words = line.optJSONArray("words");
            if (text.isEmpty() && words != null) {
                StringBuilder joined = new StringBuilder();
                for (int wordIndex = 0; wordIndex < Math.min(1024, words.length()); wordIndex++) {
                    JSONObject word = words.getJSONObject(wordIndex);
                    joined.append(word.optString("text", word.optString("word", "")));
                }
                text = joined.toString();
            }
            lrc.append(String.format(Locale.ROOT, "[%02d:%02d.%03d]", millis / 60000, millis / 1000 % 60, millis % 1000))
                    .append(text.replace('\n', ' ').replace('\r', ' ')).append('\n');
        }
        return usablePayload(lrc.toString());
    }

    private static SearchBatch parseNetease(String body, String title, String artist, String album, long durationMs) {
        SearchBatch batch = new SearchBatch();
        try {
            JSONObject root = new JSONObject(body);
            if (root.optInt("code", -1) != 200) { batch.badResponse = true; return batch; }
            JSONObject result = root.optJSONObject("result");
            JSONArray songs = result == null ? null : result.optJSONArray("songs");
            if (songs == null) return batch;
            int count = Math.min(songs.length(), MAX_RESULTS);
            for (int index = 0; index < count && !isInterrupted(); index++) {
                JSONObject song = songs.optJSONObject(index);
                if (song == null) continue;
                long id = song.optLong("id", 0L);
                String songTitle = song.optString("name", "");
                JSONObject albumObject = song.optJSONObject("album");
                String songAlbum = albumObject == null ? "" : albumObject.optString("name", "");
                JSONArray artists = song.optJSONArray("artists");
                String songArtist = joinArtists(artists);
                long songDuration = song.optLong("duration", 0L);
                RankedCandidate candidate = rank(id, songTitle, songArtist, songAlbum, songDuration,
                        null, title, artist, album, durationMs, batch.rejections);
                if (candidate != null && id > 0L) {
                    candidate.url = "https://music.163.com/api/song/lyric?id=" + id + "&lv=1&kv=1&tv=-1";
                    batch.candidates.add(candidate);
                }
            }
            sortCandidates(batch.candidates);
        } catch (Exception ignored) {
            batch.badResponse = true;
        }
        return batch;
    }

    private static SearchBatch parseLrclib(String body, String title, String artist, String album, long durationMs) {
        SearchBatch batch = new SearchBatch();
        try {
            JSONArray results = new JSONArray(body);
            int count = Math.min(results.length(), MAX_RESULTS);
            for (int index = 0; index < count && !isInterrupted(); index++) {
                JSONObject item = results.optJSONObject(index);
                if (item == null) continue;
                String trackTitle = item.optString("trackName", "");
                String trackArtist = item.optString("artistName", "");
                String trackAlbum = item.optString("albumName", "");
                long trackDuration = Math.round(item.optDouble("duration", 0.0d) * 1000.0d);
                long id = item.optLong("id", index + 1L);
                LyricPayload payload = parseLrclibLyrics(item);
                RankedCandidate candidate = rank(id, trackTitle, trackArtist, trackAlbum, trackDuration,
                        payload, title, artist, album, durationMs, batch.rejections);
                if (candidate != null) batch.candidates.add(candidate);
            }
            sortCandidates(batch.candidates);
        } catch (Exception ignored) {
            batch.badResponse = true;
        }
        return batch;
    }

    private static RankedCandidate rank(long id, String candidateTitle, String candidateArtist,
            String candidateAlbum, long candidateDurationMs, LyricPayload payload,
            String title, String artist, String album, long durationMs, int[] rejections) {
        if (versionMismatch(title, candidateTitle)) {
            rejections[2]++;
            return null;
        }
        int artistScore = points(artist, candidateArtist, 70, 45, -45);
        long difference = 0L;
        if (durationMs > 0L && candidateDurationMs > 0L) {
            difference = absoluteDifference(durationMs, candidateDurationMs);
            if (difference > MAX_DURATION_DELTA_MS) {
                rejections[4]++;
                return null;
            }
        }
        int identityScore = publicScore(title, artist, durationMs, candidateTitle, candidateArtist, candidateDurationMs);
        if (identityScore < 100) {
            rejections[artistScore < 0 ? 3 : 5]++;
            return null;
        }
        return new RankedCandidate(id, candidateTitle, candidateArtist, candidateAlbum,
                candidateDurationMs, identityScore, difference, payload);
    }

    private static int publicScore(String title, String artist, long duration,
            String candidateTitle, String candidateArtist, long candidateDuration) {
        if (versionMismatch(title, candidateTitle)) return LyricMatch.VERSION;
        return points(title, candidateTitle, 100, 55, -80)
                + points(artist, candidateArtist, 70, 45, -45) + durationPoints(duration, candidateDuration);
    }

    private static int points(String expected, String actual, int exact, int partial, int mismatch) {
        String left = normalize(expected), right = normalize(actual);
        if (left.isEmpty() || right.isEmpty()) return 0;
        if (left.equals(right)) return exact;
        return left.contains(right) || right.contains(left) ? partial : mismatch;
    }

    private static int durationPoints(long expected, long actual) {
        if (expected <= 0 || actual <= 0) return 0;
        long delta = absoluteDifference(expected, actual);
        return delta <= 2000L ? 35 : delta <= 5000L ? 25 : delta <= 15000L ? 5 : -20;
    }

    private static int similarity(String expected, String actual, int exact, int partial) {
        if (expected.length() == 0 || actual.length() == 0) return 0;
        if (expected.equals(actual)) return exact;
        int shorter = Math.min(expected.length(), actual.length());
        int longer = Math.max(expected.length(), actual.length());
        if (shorter >= 2 && (expected.contains(actual) || actual.contains(expected))) {
            long ratio = shorter * 100L / longer;
            if (ratio >= 65L) return partial;
            return shorter >= 3 ? Math.max(10, partial / 2) : 0;
        }
        return 0;
    }

    private static int titleSimilarity(String expected, String actual) {
        if (expected.length() == 0 || actual.length() == 0) return -80;
        if (expected.equals(actual)) return 100;
        return expected.contains(actual) || actual.contains(expected) ? 55 : -80;
    }

    private static int artistSimilarity(String expected, String actual) {
        String expectedNormalized = normalize(stripArtistPrefix(expected));
        String actualNormalized = normalize(stripArtistPrefix(actual));
        if (expectedNormalized.length() == 0) return 0;
        if (actualNormalized.length() == 0) return -45;
        if (expectedNormalized.equals(actualNormalized)) return 70;
        if (expectedNormalized.contains(actualNormalized) || actualNormalized.contains(expectedNormalized)) return 45;
        return -45;
    }

    private static String canonicalArtist(String value) {
        String clean = stripArtistPrefix(value);
        return "摩登兄弟刘宇宁".equals(clean) ? "刘宇宁" : clean;
    }

    private static String stripArtistPrefix(String artist) {
        String value = artist == null ? "" : artist.trim();
        String normalizedPrefix = value.toLowerCase(Locale.ROOT);
        String[] prefixes = {"歌手:", "歌手：", "艺人:", "艺人：", "artist:", "artist：", "原唱:", "原唱：", "演唱:" , "演唱："};
        for (String prefix : prefixes) {
            if (normalizedPrefix.startsWith(prefix.toLowerCase(Locale.ROOT))) {
                value = value.substring(prefix.length()).trim();
                break;
            }
        }
        return value;
    }

    private static String titleCore(String value) {
        String normalized = normalize(value);
        for (String term : VERSION_TERMS) normalized = normalized.replace(normalize(term), "");
        return normalized;
    }

    private static boolean versionMismatch(String expectedTitle, String candidateTitle) {
        String expected = normalize(expectedTitle);
        String candidate = normalize(candidateTitle);
        for (String[] group : VERSION_GROUPS) {
            boolean expectedHas = hasAny(expected, group);
            boolean candidateHas = hasAny(candidate, group);
            if (expectedHas != candidateHas) return true;
        }
        return false;
    }

    private static boolean hasAny(String value, String[] terms) {
        for (String term : terms) if (value.contains(normalize(term))) return true;
        return false;
    }

    private static String normalize(String value) {
        if (value == null || value.length() == 0) return "";
        return value.toLowerCase(Locale.ROOT).replaceAll("[\\s\\p{Z}\\p{P}\\p{Cf}]+", "");
    }

    private static long absoluteDifference(long left, long right) {
        if (left >= right) return left - right < 0L ? Long.MAX_VALUE : left - right;
        return right - left < 0L ? Long.MAX_VALUE : right - left;
    }

    private static boolean ambiguous(List<RankedCandidate> candidates) {
        if (candidates.size() < 2) return false;
        RankedCandidate first = candidates.get(0);
        RankedCandidate second = candidates.get(1);
        return first.id != second.id && first.score == second.score
                && first.durationDifferenceMs == second.durationDifferenceMs
                && (!normalize(first.artist).equals(normalize(second.artist))
                || !normalize(first.title).equals(normalize(second.title)) || first.album.isEmpty()
                || !normalize(first.album).equals(normalize(second.album)));
    }

    private static void sortCandidates(List<RankedCandidate> candidates) {
        Collections.sort(candidates, new Comparator<RankedCandidate>() {
            public int compare(RankedCandidate left, RankedCandidate right) {
                return Integer.compare(right.score, left.score);
            }
        });
    }

    private static LyricPayload parseNeteaseLyric(String body) {
        if (body == null) return null;
        try {
            JSONObject root = new JSONObject(body);
            if (root.optBoolean("nolyric", false) || root.optBoolean("uncollected", false)) return null;
            JSONObject lrc = root.optJSONObject("lrc");
            String lyric = lrc == null ? null : lrc.optString("lyric", null);
            return usablePayload(lyric);
        } catch (Exception ignored) {
            return null;
        }
    }

    private static LyricPayload parseLrclibLyrics(JSONObject item) {
        String synchronizedText = item.optString("syncedLyrics", null);
        LyricPayload payload = usablePayload(synchronizedText);
        if (payload != null && payload.synchronizedLyrics) return payload;
        return usablePayload(item.optString("plainLyrics", null));
    }

    private static LyricPayload usablePayload(String text) {
        if (text == null) return null;
        String value = text.replace("\uFEFF", "").trim();
        if (value.length() == 0 || value.length() > MAX_LYRIC_CHARS || isPlaceholder(value)) return null;
        int contentCharacters = 0;
        int timedLines = 0;
        int lyricLines = 0;
        String[] lines = value.split("\\r?\\n");
        for (String line : lines) {
            if (isInterrupted()) return null;
            Matcher timestamps = TIMESTAMP.matcher(line);
            boolean hasTimestamp = timestamps.find();
            String content = TIMESTAMP_REPLACE.matcher(line).replaceAll("").trim();
            if (hasTimestamp && content.length() != 0) timedLines++;
            if (content.length() == 0 || isMetadataLine(content)) continue;
            int lineCharacters = 0;
            for (int index = 0; index < content.length(); index++) {
                if (Character.isLetterOrDigit(content.charAt(index))) lineCharacters++;
            }
            if (lineCharacters != 0) {
                lyricLines++;
                contentCharacters += lineCharacters;
            }
        }
        if (contentCharacters < 4 || lyricLines == 0) return null;
        return new LyricPayload(value, timedLines >= 2);
    }

    static boolean isPlaceholder(String text) {
        if (LyricMatch.timed(text) || text.length() > 2048) return false;
        String[] placeholders = {"zanwugeci", "meiyougeci", "gecijiazai", "gecisousuozhong",
                "lyricsnotavailable", "nolyric", "undefined", "null", "instrumental", "歌词加载中",
                "正在加载歌词", "纯音乐", "纯音乐请欣赏", "暂无歌词", "没有歌词", "查无歌词"};
        for (String line : text.split("\n")) {
            if (isMetadataLine(line) || LyricMatch.content(line).isEmpty()) continue;
            String value = normalize(TIMESTAMP_REPLACE.matcher(line).replaceAll(""));
            if (value.isEmpty()) continue;
            boolean placeholder = false;
            for (String phrase : placeholders) {
                if (value.equals(phrase) || value.startsWith("纯音乐请欣赏") || value.startsWith("暂无歌词")) {
                    placeholder = true;
                    break;
                }
            }
            if (!placeholder) return false;
        }
        return true;
    }

    private static boolean isMetadataLine(String line) {
        String value = line.trim().toLowerCase(Locale.ROOT);
        return value.startsWith("[ti:") || value.startsWith("[ar:") || value.startsWith("[al:")
                || value.startsWith("[by:") || value.startsWith("[offset:")
                || value.startsWith("[re:") || value.startsWith("[ve:");
    }

    private static LyricChoice bestLrclibChoice(List<RankedCandidate> candidates) {
        LyricChoice best = null;
        for (RankedCandidate candidate : candidates) {
            if (candidate.payload == null) continue;
            LyricChoice choice = new LyricChoice(candidate, candidate.payload, SOURCE_LRCLIB);
            if (better(choice, best)) best = choice;
        }
        return best;
    }

    private static boolean better(LyricChoice candidate, LyricChoice current) {
        if (current == null) return true;
        if (candidate.payload.synchronizedLyrics != current.payload.synchronizedLyrics)
            return candidate.payload.synchronizedLyrics;
        return candidate.candidate.score > current.candidate.score;
    }

    private static void emitRejections(int request, int stage, int[] rejections) {
        for (int reason = 1; reason < rejections.length; reason++) {
            if (rejections[reason] > 0) diagnostic(request, stage, RESULT_REJECTED, reason * 100 + rejections[reason]);
        }
    }

    private static String joinArtists(JSONArray artists) {
        if (artists == null) return "";
        StringBuilder joined = new StringBuilder();
        int count = Math.min(artists.length(), 5);
        for (int index = 0; index < count; index++) {
            JSONObject artist = artists.optJSONObject(index);
            if (artist == null) continue;
            String name = artist.optString("name", "");
            if (name.length() == 0) continue;
            if (joined.length() != 0) joined.append(" / ");
            joined.append(name);
        }
        return joined.toString();
    }

    private static int statusDetail(HttpResponse response) {
        if (response.failureKind == 6) return DETAIL_RATE_LIMIT;
        if (response.status == 0) return response.failureKind == 4 ? DETAIL_DEADLINE : DETAIL_TRANSPORT;
        if (response.failureKind == 3) return DETAIL_BAD_RESPONSE;
        if (response.status >= 200 && response.status < 300) return DETAIL_EMPTY_RESPONSE;
        return DETAIL_HTTP;
    }

    private static int bounded(long value) {
        if (value < 0L) return 0;
        return (int) Math.min(value, 65535L);
    }

    private static int recoveryDecision(HttpResponse response, boolean alreadyRecovered, int count, long remaining) {
        if (response.cancelled || response.body != null || response.failureKind == 3) return 0;
        if (!(response.status == 0 && (response.failureKind == 1 || response.failureKind == 4)
                || response.status == 200 && response.failureKind == 2
                || response.status == 429 || response.status >= 500)) return 0;
        if (alreadyRecovered) return 2;
        if (count >= 2) return 3;
        return remaining <= 1000L ? 4 : 1;
    }

    private static int responseShape(String body) {
        if (body == null) return 0;
        String text = body.trim();
        if (text.isEmpty()) return 1;
        char first = text.charAt(0);
        return first == '{' ? 2 : first == '[' ? 3 : first == '<' ? 4 : 5;
    }

    private static boolean verifiedSoda(JSONObject track, String expected, LyricMatch song) {
        if (track == null || !expected.equals(track.optString("id", ""))
                || song.title.isEmpty() || song.artist.isEmpty() || song.duration <= 0) return false;
        String name = track.optString("name", "");
        String artist = joinArtists(track.optJSONArray("artists"));
        long duration = track.optLong("duration");
        if (name.isEmpty() || artist.isEmpty() || duration <= 0
                || song.score(name, artist, duration) < LyricMatch.MIN_SCORE
                || publicScore(song.title, song.artist, song.duration, name, artist, duration) < LyricMatch.MIN_SCORE) return false;
        return qishuiCandidate(track, song.title, song.artist, "", song.duration, new int[6]) != null;
    }

    private static long numericId(String value) {
        try {
            long parsed = Long.parseLong(value);
            return parsed > 0 ? parsed : 0;
        } catch (NumberFormatException invalid) { return 0; }
    }

    private static final class ProviderGate {
        private final long minimumIntervalMs;
        private long lastRequestAt;
        private long retryAt;
        private int consecutiveFailures;

        ProviderGate(long minimumIntervalMs) {
            this.minimumIntervalMs = minimumIntervalMs;
        }

        synchronized boolean acquire(long deadline) {
            long now = SystemClock.elapsedRealtime();
            if (now < retryAt || now >= deadline) return false;
            long waitMs = minimumIntervalMs - (now - lastRequestAt);
            if (lastRequestAt != 0L && waitMs > 0) {
                if (now + waitMs >= deadline) return false;
                try {
                    Thread.sleep(waitMs);
                } catch (InterruptedException cancelled) {
                    Thread.currentThread().interrupt();
                    return false;
                }
            }
            lastRequestAt = SystemClock.elapsedRealtime();
            return true;
        }

        synchronized void record(int status, int failureKind) {
            if (status == 200 && failureKind == 0) {
                consecutiveFailures = 0;
                retryAt = 0L;
                return;
            }
            if (status == 429 || status >= 500 || status == 0 || failureKind != 0) {
                consecutiveFailures = Math.min(consecutiveFailures + 1, 6);
                long backoff = Math.min(MAX_BACKOFF_MS, 5000L << Math.min(consecutiveFailures - 1, 5));
                retryAt = SystemClock.elapsedRealtime() + backoff;
            }
        }
    }

    private static final class CacheEntry {
        final String lyric;
        final long expiresAt;
        final int bytes;

        CacheEntry(String lyric, long expiresAt, int bytes) {
            this.lyric = lyric;
            this.expiresAt = expiresAt;
            this.bytes = bytes;
        }
    }

    private static final class HttpResponse {
        final int status;
        final String body;
        final int failureKind;
        final boolean cancelled;

        HttpResponse(int status, String body, int failureKind, boolean cancelled) {
            this.status = status;
            this.body = body;
            this.failureKind = failureKind;
            this.cancelled = cancelled;
        }

        static HttpResponse status(int status) { return new HttpResponse(status, null, 0, false); }
        static HttpResponse body(int status, String body) { return new HttpResponse(status, body, 0, false); }
        static HttpResponse failure(int status, int failureKind) { return new HttpResponse(status, null, failureKind, false); }
        static HttpResponse cancelled() { return new HttpResponse(0, null, 0, true); }
    }

    private static final class SearchBatch {
        final List<RankedCandidate> candidates = new ArrayList<RankedCandidate>();
        final int[] rejections = new int[6];
        boolean badResponse;
    }

    private static final class RankedCandidate {
        String url;
        final long id;
        final String title;
        final String artist;
        final String album;
        final long durationMs;
        final int score;
        final long durationDifferenceMs;
        final LyricPayload payload;

        RankedCandidate(long id, String title, String artist, String album, long durationMs,
                int score, long durationDifferenceMs, LyricPayload payload) {
            this.id = id;
            this.title = title;
            this.artist = artist;
            this.album = album;
            this.durationMs = durationMs;
            this.score = score;
            this.durationDifferenceMs = durationDifferenceMs;
            this.payload = payload;
        }
    }

    private static final class LyricPayload {
        final String text;
        final boolean synchronizedLyrics;

        LyricPayload(String text, boolean synchronizedLyrics) {
            this.text = text;
            this.synchronizedLyrics = synchronizedLyrics;
        }
    }

    private static final class LyricChoice {
        final RankedCandidate candidate;
        final LyricPayload payload;
        final int source;

        LyricChoice(RankedCandidate candidate, LyricPayload payload, int source) {
            this.candidate = candidate;
            this.payload = payload;
            this.source = source;
        }
    }
}
