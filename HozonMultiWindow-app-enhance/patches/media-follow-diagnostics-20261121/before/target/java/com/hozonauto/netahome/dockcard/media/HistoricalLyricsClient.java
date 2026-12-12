package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** Historical metadata search only: a matching result never proves source playback identity. */
final class HistoricalLyricsClient {
    static final long DEADLINE_MS = 18000L;
    private static final int SEARCH_BYTES = 262144, LYRIC_BYTES = 393216;
    private static final String ORIGIN = "https://music.163.com";
    private static final long DEFAULT_SERVICE_DELAY_MS = 60000L;
    // Shared by both empirical routes. It survives Run/provider replacement and song changes.
    private static volatile long serviceUntil;

    static final class Cancel {
        private volatile boolean cancelled;
        private HttpURLConnection connection;
        synchronized boolean attach(HttpURLConnection next) {
            if (cancelled) return false;
            connection = next; return true;
        }
        synchronized void detach(HttpURLConnection previous) {
            if (connection == previous) connection = null;
        }
        void cancel() {
            HttpURLConnection active;
            synchronized (this) { cancelled = true; active = connection; connection = null; }
            if (active != null) {
                try { active.disconnect(); } catch (RuntimeException unavailable) { /* Cancellation stays terminal. */ }
            }
        }
        void check(long deadline) throws IOException {
            if (cancelled || Thread.currentThread().isInterrupted()) throw new IOException("cancelled");
            if (SystemClock.elapsedRealtime() >= deadline) throw new IOException("deadline");
        }
    }

    static final class Document {
        final String lrc;
        final long candidateId;
        Document(String text, long selected) { lrc = text; candidateId = selected; }
    }

    /** Fixed rejection category only; callers never log search content or metadata. */
    static final class MatchFailure extends IOException {
        final int diagnosticReason;
        MatchFailure(String message, int reason) { super(message); diagnosticReason = reason; }
    }

    /** Fixed categories and bounded numeric detail only; no response or exception text is retained. */
    static final class FetchFailure extends IOException {
        static final int TRANSPORT = 1, NO_LYRICS = 2, UNCOLLECTED = 3, FORMAT = 4, BUSINESS = 5, SERVICE = 6;
        final int kind, httpStatus, businessCode;
        final long retryAfterMs;
        FetchFailure(int category, int status, int code, long retry) {
            super("fetch_failure"); kind = category; httpStatus = status; businessCode = code; retryAfterMs = retry;
        }
    }

    static long serviceRetryAt() { return serviceUntil; }

    static boolean isServiceFailure(Exception error) {
        return error instanceof FetchFailure && ((FetchFailure) error).kind == FetchFailure.SERVICE;
    }

    /** Typed HTTP/transport failures need explicit retry wiring in the external route. */
    static boolean isTransportFailure(Exception error) {
        return error instanceof FetchFailure && ((FetchFailure) error).kind == FetchFailure.TRANSPORT
                || error instanceof java.net.SocketTimeoutException;
    }

    private static synchronized void extendServiceCooldown(long delay) {
        long now = SystemClock.elapsedRealtime(), positive = Math.max(0L, delay);
        long until = positive > Long.MAX_VALUE - now ? Long.MAX_VALUE : now + positive;
        if (until > serviceUntil) serviceUntil = until;
    }

    private static FetchFailure serviceFailure(int status, int code) {
        long remaining = Math.max(0L, serviceUntil - SystemClock.elapsedRealtime());
        return new FetchFailure(FetchFailure.SERVICE, status, code, remaining);
    }

    private static FetchFailure businessFailure(int code) {
        if (code == 429 || code == 503) {
            extendServiceCooldown(DEFAULT_SERVICE_DELAY_MS);
            return serviceFailure(0, code);
        }
        return new FetchFailure(FetchFailure.BUSINESS, 0, code, 0);
    }

    Document fetch(LyricProtocol.Track captured, Cancel cancellation, OfflineMusicDiagnostics.Trace trace) throws IOException {
        if (!eligible(captured)) throw new IOException("metadata_unavailable");
        int[] observation = searchShape(captured);
        try {
            long deadline = SystemClock.elapsedRealtime() + DEADLINE_MS;
            String query = URLEncoder.encode(captured.title + " " + captured.artist, "UTF-8");
            String search = get("/api/search/get?type=1&offset=0&limit=3&s=" + query,
                    SEARCH_BYTES, cancellation, deadline);
            final long selected;
            try { selected = match(search, captured, observation, trace); }
            catch (JSONException malformed) { throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0); }
            String plain = null;
            IOException failure = null, transport = null;
            for (int endpoint = 0; endpoint < 2; endpoint++) {
                cancellation.check(deadline);
                try {
                    String reply = endpoint == 0
                            ? get("/api/song/lyric?id=" + selected + "&lv=-1&kv=-1&tv=-1&rv=-1&yv=-1",
                                    LYRIC_BYTES, cancellation, deadline)
                            : postLyric(selected, cancellation, deadline);
                    Variant answer = lyric(reply);
                    cancellation.check(deadline);
                    if (answer.timed) return new Document(answer.text, selected);
                    if (plain == null) plain = answer.text;
                    if (SystemClock.elapsedRealtime() < serviceUntil) break;
                } catch (IOException unavailable) {
                    // Server protection stops more network work; already obtained plain content stays usable.
                    if (terminal(unavailable)) throw unavailable;
                    cancellation.check(deadline);
                    if (isServiceFailure(unavailable)) {
                        if (plain != null) return plainResult(plain, selected, trace);
                        throw unavailable;
                    }
                    failure = unavailable;
                    if (isTransportFailure(unavailable)) transport = unavailable;
                    if (SystemClock.elapsedRealtime() < serviceUntil) {
                        if (plain != null) return plainResult(plain, selected, trace);
                        throw serviceFailure(0, 0);
                    }
                }
            }
            cancellation.check(deadline);
            if (plain != null) return plainResult(plain, selected, trace);
            // A transient endpoint failure means absence was not established on every route.
            if (transport != null) throw transport;
            if (failure != null) throw failure;
            throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0);
        } finally { OfflineMusicDiagnostics.search(trace, observation); }
    }

    private static Document plainResult(String text, long selected, OfflineMusicDiagnostics.Trace trace) {
        OfflineMusicDiagnostics.record(7, OfflineMusicDiagnostics.LYRIC_PLAIN, trace);
        return new Document(text, selected);
    }

    private static final class Variant {
        final String text;
        final boolean timed;
        Variant(String value, boolean hasTimeline) { text = value; timed = hasTimeline; }
    }

    private static Variant lyric(String reply) throws IOException {
        try {
            JSONObject envelope = new JSONObject(reply);
            int code = envelope.optInt("code", 200);
            if (code != 0 && code != 200) throw businessFailure(code);
            if (envelope.optBoolean("nolyric", false))
                throw new FetchFailure(FetchFailure.NO_LYRICS, 200, code, 0);
            if (envelope.optBoolean("uncollected", false))
                throw new FetchFailure(FetchFailure.UNCOLLECTED, 200, code, 0);
            String lrc = lyricField(envelope, "lrc");
            LyricDocument parsed = lrc == null ? null : LyricDocument.parseHistorical(lrc);
            if (parsed != null && !parsed.plain()) return new Variant(lrc, true);
            String converted = NeteaseLyricCodec.yrcToLrc(lyricField(envelope, "yrc"));
            if (converted != null && LyricDocument.parse(converted) != null) return new Variant(converted, true);
            if (parsed != null) return new Variant(lrc, false);
            throw new FetchFailure(FetchFailure.FORMAT, 200, code, 0);
        } catch (JSONException malformed) { throw new FetchFailure(FetchFailure.FORMAT, 200, 0, 0); }
    }

    private static String lyricField(JSONObject envelope, String name) {
        JSONObject body = envelope.optJSONObject(name);
        Object value = body == null ? null : body.opt("lyric");
        return value instanceof String && ((String) value).length() <= LyricDocument.MAX_CHARS ? (String) value : null;
    }

    private static boolean terminal(IOException error) {
        return "cancelled".equals(error.getMessage()) || "deadline".equals(error.getMessage());
    }

    /** Fixed failure categories shared by OEM and external empirical lyric routes. */
    static int failureReason(Exception error) {
        if (error instanceof MatchFailure) return ((MatchFailure) error).diagnosticReason;
        if (error instanceof FetchFailure) {
            switch (((FetchFailure) error).kind) {
                case FetchFailure.NO_LYRICS: return OfflineMusicDiagnostics.NO_LYRICS;
                case FetchFailure.UNCOLLECTED: return OfflineMusicDiagnostics.LYRIC_UNCOLLECTED;
                case FetchFailure.FORMAT: return OfflineMusicDiagnostics.LYRIC_FORMAT;
                case FetchFailure.BUSINESS: return OfflineMusicDiagnostics.LYRIC_BUSINESS;
                case FetchFailure.SERVICE: return OfflineMusicDiagnostics.LYRIC_RATE_LIMIT;
                default: return OfflineMusicDiagnostics.NETWORK;
            }
        }
        if (error instanceof java.net.SocketTimeoutException) return OfflineMusicDiagnostics.TIMEOUT;
        String reason = error.getMessage();
        if ("candidate_mismatch".equals(reason) || "search_empty".equals(reason)) return OfflineMusicDiagnostics.CANDIDATE_MISMATCH;
        if ("ambiguous_candidate".equals(reason)) return OfflineMusicDiagnostics.CANDIDATE_AMBIGUOUS;
        if ("no_lyrics".equals(reason)) return OfflineMusicDiagnostics.NO_LYRICS;
        if ("invalid_lrc".equals(reason) || "malformed_json".equals(reason)) return OfflineMusicDiagnostics.LYRIC_FORMAT;
        if ("deadline".equals(reason)) return OfflineMusicDiagnostics.TIMEOUT;
        if ("cancelled".equals(reason)) return OfflineMusicDiagnostics.CANCELLED;
        return OfflineMusicDiagnostics.NETWORK;
    }

    static boolean eligible(LyricProtocol.Track track) {
        return track != null && track.id != null && track.id.length() > 0 && track.id.length() <= 2048
                && track.title != null && track.title.length() <= 512 && !normalize(track.title).isEmpty()
                && track.artist != null && track.artist.length() <= 512 && !normalize(track.artist).isEmpty()
                && track.album != null && track.album.length() <= 512
                && track.durationMs > 0 && track.durationMs <= Integer.MAX_VALUE;
    }

    private static long match(String reply, LyricProtocol.Track track, int[] observation, OfflineMusicDiagnostics.Trace trace) throws JSONException, IOException {
        JSONObject envelope = new JSONObject(reply);
        int code = envelope.optInt("code", 200);
        if (code != 200) throw businessFailure(code);
        JSONObject result = envelope.optJSONObject("result");
        JSONArray songs = result == null ? null : result.optJSONArray("songs");
        String sourceAlbum = normalizeAlbum(track.album);
        int[] albumDecision = {0, sourceAlbum.isEmpty() ? 0 : 1, 0, 0, 0};
        try {
        observation[12] = songs == null ? 0 : Math.min(4, songs.length());
        if (songs == null || songs.length() == 0) {
            observation[18] = 1;
            throw new MatchFailure("search_empty", OfflineMusicDiagnostics.SEARCH_EMPTY);
        }
        long selected = 0, best = Long.MAX_VALUE;
        long[] tiedIds = new long[3];
        JSONObject[] tiedRows = new JSONObject[3];
        int tiedCount = 0;
        boolean titleMatched = false, validCandidate = false, artistMatched = false;
        String title = normalize(track.title), artist = normalize(track.artist);
        for (int i = 0; i < Math.min(3, songs.length()); i++) {
            observation[13]++;
            JSONObject song = songs.optJSONObject(i);
            if (song == null || !title.equals(normalize(song.optString("name", "")))) continue;
            titleMatched = true; observation[14]++;
            long id = song.optLong("id", 0), duration = song.optLong("duration", song.optLong("dt", 0));
            JSONArray singers = song.optJSONArray("artists");
            if (singers == null) singers = song.optJSONArray("ar");
            if (id <= 0 || duration <= 0 || duration > Integer.MAX_VALUE || singers == null
                    || singers.length() == 0 || singers.length() > 16) continue;
            validCandidate = true; observation[15]++;
            StringBuilder joined = new StringBuilder();
            boolean sameArtist = false;
            for (int j = 0; j < singers.length(); j++) {
                JSONObject singer = singers.optJSONObject(j);
                String name = singer == null ? "" : singer.optString("name", "");
                if (name.length() > 512) throw new IOException("artist_bound");
                String normalized = normalize(name);
                sameArtist |= artist.equals(normalized);
                joined.append(normalized);
            }
            sameArtist |= artist.contentEquals(joined);
            long difference = Math.abs(duration - track.durationMs);
            if (!sameArtist) continue;
            artistMatched = true; observation[16]++;
            if (difference > 8000L) continue;
            observation[17]++;
            if (difference < best) { selected = id; best = difference; tiedCount = 0; }
            if (difference == best) { tiedIds[tiedCount] = id; tiedRows[tiedCount++] = song; }
        }
        int distinct = 0;
        for (int i = 0; i < tiedCount; i++) {
            boolean seen = false;
            for (int j = 0; j < i; j++) seen |= tiedIds[j] == tiedIds[i];
            if (!seen) distinct++;
        }
        albumDecision[0] = distinct;
        boolean ambiguous = distinct > 1;
        if (ambiguous) {
            albumDecision[4] = 3;
            long narrowed = albumChoice(tiedRows, tiedIds, tiedCount, sourceAlbum, albumDecision);
            if (narrowed > 0) { selected = narrowed; ambiguous = false; albumDecision[4] = 2; }
        } else if (selected > 0) albumDecision[4] = 1;
        observation[18] = selected == 0 ? 1 : ambiguous ? 2 : 3;
        if (selected == 0) throw new MatchFailure("candidate_mismatch",
                !titleMatched ? OfflineMusicDiagnostics.TITLE_MISMATCH
                : !validCandidate ? OfflineMusicDiagnostics.CANDIDATE_INVALID
                : !artistMatched ? OfflineMusicDiagnostics.ARTIST_MISMATCH
                : OfflineMusicDiagnostics.DURATION_MISMATCH);
        if (ambiguous) throw new IOException("ambiguous_candidate");
        return selected;
        } finally {
            try { SearchCandidateDiagnostics.record(trace, songs, track, observation[18]); }
            catch (Throwable diagnosticUnavailable) { /* Preserve the original return or failure, including first class load. */ }
            try { OfflineMusicDiagnostics.albumTie(trace, albumDecision); }
            catch (Throwable diagnosticUnavailable) { /* Numeric observation cannot change the search result. */ }
        }
    }

    /** All rows are already eligible and share the original minimum duration difference. */
    private static long albumChoice(JSONObject[] rows, long[] ids, int count, String source, int[] decision) {
        String[] albums = new String[3];
        for (int i = 0; i < count; i++) {
            albums[i] = candidateAlbum(rows[i]);
            if (albums[i].isEmpty()) return 0;
            for (int j = 0; j < i; j++)
                if (ids[j] == ids[i] && !albums[j].equals(albums[i])) return 0;
        }
        decision[2] = 1;
        if (source.isEmpty()) return 0;
        long selected = 0;
        int matches = 0;
        for (int i = 0; i < count; i++) {
            boolean seen = false;
            for (int j = 0; j < i; j++) seen |= ids[j] == ids[i];
            if (!seen && source.equals(albums[i])) { matches++; selected = ids[i]; }
        }
        decision[3] = matches;
        return matches == 1 ? selected : 0;
    }

    /** Both advertised fields must be real objects with readable, consistent string names. */
    private static String candidateAlbum(JSONObject song) {
        boolean first = song.has("album"), second = song.has("al");
        if (!first && !second) return "";
        String a = first ? albumField(song.opt("album")) : "";
        String b = second ? albumField(song.opt("al")) : "";
        if (first && a.isEmpty() || second && b.isEmpty() || first && second && !a.equals(b)) return "";
        return first ? a : b;
    }

    private static String albumField(Object field) {
        if (!(field instanceof JSONObject)) return "";
        Object name = ((JSONObject) field).opt("name");
        return name instanceof String ? normalizeAlbum((String) name) : "";
    }

    /** Keep punctuation and recording/version words; collapse whitespace only. */
    private static String normalizeAlbum(String value) {
        if (value == null || value.isEmpty() || value.length() > 512) return "";
        return Normalizer.normalize(value, Normalizer.Form.NFKC).toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Z}\\s]+", " ").trim();
    }

    /** Numeric shape only. Raw values never leave this worker-local snapshot. */
    private static int[] searchShape(LyricProtocol.Track track) {
        int[] values = new int[19]; values[12] = -1;
        String[] fields = {track.title, track.artist, track.album};
        for (int field = 0; field < fields.length; field++) {
            String value = fields[field]; values[field] = value.length();
            for (int offset = 0; offset < value.length();) {
                int point = value.codePointAt(offset); offset += Character.charCount(point);
                if (Character.getType(point) == Character.FORMAT) values[3 + field]++;
                if (Character.isISOControl(point)) values[6 + field]++;
            }
            int left = 0, right = value.length();
            while (left < right && value.charAt(left) == '\u200b') left++;
            while (right > left && value.charAt(right - 1) == '\u200b') right--;
            values[9 + field] = left + value.length() - right;
        }
        return values;
    }

    private static String normalize(String value) {
        if (value == null || value.length() > 2048) return "";
        return Normalizer.normalize(value, Normalizer.Form.NFKC).toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Z}\\s\\p{Punct}、，；]+", "");
    }

    /** Positive seconds or full HTTP date; valid long delays saturate instead of expiring early. */
    private static long retryDelay(String value) {
        if (value == null || value.length() > 128) return -1L;
        String header = value.trim();
        if (header.isEmpty()) return -1L;
        boolean numeric = true;
        for (int i = 0; i < header.length(); i++) {
            char c = header.charAt(i);
            if (c < '0' || c > '9') { numeric = false; break; }
        }
        if (numeric) {
            long seconds = 0;
            for (int i = 0; i < header.length(); i++) {
                int digit = header.charAt(i) - '0';
                if (seconds > (Long.MAX_VALUE - digit) / 10L) return Long.MAX_VALUE;
                seconds = seconds * 10L + digit;
            }
            if (seconds <= 0) return -1L;
            return seconds > Long.MAX_VALUE / 1000L ? Long.MAX_VALUE : seconds * 1000L;
        }
        String[] formats = {"EEE, dd MMM yyyy HH:mm:ss 'GMT'", "EEEE, dd-MMM-yy HH:mm:ss 'GMT'",
                "EEE MMM d HH:mm:ss yyyy"};
        for (String pattern : formats) {
            SimpleDateFormat format = new SimpleDateFormat(pattern, Locale.US);
            format.setTimeZone(TimeZone.getTimeZone("GMT")); format.setLenient(false);
            if (pattern.indexOf("-yy ") >= 0) {
                // RFC 850 dates use the most recent year no more than 50 years into the future.
                Calendar pivot = Calendar.getInstance(TimeZone.getTimeZone("GMT"), Locale.US);
                pivot.add(Calendar.YEAR, -50); format.set2DigitYearStart(pivot.getTime());
            }
            ParsePosition position = new ParsePosition(0);
            Date parsed = format.parse(header, position);
            if (parsed != null && position.getIndex() == header.length()) {
                long target = parsed.getTime(), now = System.currentTimeMillis();
                if (target <= now) return -1L;
                return now < 0 && target > Long.MAX_VALUE + now ? Long.MAX_VALUE : target - now;
            }
        }
        return -1L;
    }

    private static int timeout(long deadline, int maximum, Cancel cancellation) throws IOException {
        cancellation.check(deadline);
        return (int) Math.max(1L, Math.min((long) maximum, deadline - SystemClock.elapsedRealtime()));
    }

    private static String get(String path, int maximumBytes, Cancel cancellation, long deadline) throws IOException {
        return request(path, null, maximumBytes, cancellation, deadline);
    }

    private static String postLyric(long selected, Cancel cancellation, long deadline) throws IOException {
        cancellation.check(deadline);
        if (SystemClock.elapsedRealtime() < serviceUntil) throw serviceFailure(0, 0);
        final String form;
        try { form = NeteaseLyricCodec.form(selected); }
        catch (IOException unavailable) { throw new FetchFailure(FetchFailure.FORMAT, 0, 0, 0); }
        return request("/weapi/song/lyric", form.getBytes(StandardCharsets.UTF_8), LYRIC_BYTES, cancellation, deadline);
    }

    private static String request(String path, byte[] form, int maximumBytes, Cancel cancellation, long deadline) throws IOException {
        cancellation.check(deadline);
        if (SystemClock.elapsedRealtime() < serviceUntil) throw serviceFailure(0, 0);
        URL url = new URL(ORIGIN + path);
        if (!"https".equals(url.getProtocol()) || !"music.163.com".equals(url.getHost())
                || url.getUserInfo() != null) throw new IOException("endpoint");
        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
        if (!cancellation.attach(connection)) { connection.disconnect(); throw new IOException("cancelled"); }
        int status = 0;
        try {
            connection.setConnectTimeout(timeout(deadline, 3000, cancellation));
            connection.setReadTimeout(timeout(deadline, 4000, cancellation));
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setRequestMethod(form == null ? "GET" : "POST");
            connection.setRequestProperty("Referer", ORIGIN);
            connection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36");
            connection.setRequestProperty("Accept-Encoding", "identity");
            connection.setRequestProperty("Cookie", "");
            connection.setRequestProperty("Authorization", "");
            if (form != null) {
                connection.setDoOutput(true);
                connection.setFixedLengthStreamingMode(form.length);
                connection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
                cancellation.check(deadline);
                try (OutputStream output = connection.getOutputStream()) {
                    cancellation.check(deadline); output.write(form);
                }
            }
            cancellation.check(deadline);
            connection.setReadTimeout(timeout(deadline, 4000, cancellation));
            status = connection.getResponseCode();
            long retry = retryDelay(connection.getHeaderField("Retry-After"));
            boolean service = status == 429 || status == 503 || retry > 0;
            // A genuine server signal also protects a later song if this Run is cancelled meanwhile.
            if (service) extendServiceCooldown(retry > 0 ? retry : DEFAULT_SERVICE_DELAY_MS);
            if (status != 200) {
                if (service) throw serviceFailure(status, 0);
                throw new FetchFailure(FetchFailure.TRANSPORT, status, 0, 0);
            }
            cancellation.check(deadline);
            long length = connection.getContentLengthLong();
            if (length > maximumBytes) throw new FetchFailure(FetchFailure.FORMAT, status, 0, 0);
            try (InputStream input = connection.getInputStream();
                 ByteArrayOutputStream output = new ByteArrayOutputStream(Math.min(maximumBytes, 8192))) {
                byte[] buffer = new byte[4096];
                int total = 0;
                while (true) {
                    connection.setReadTimeout(timeout(deadline, 4000, cancellation));
                    int count = input.read(buffer);
                    if (count < 0) break;
                    if (count == 0) continue;
                    total += count;
                    if (total > maximumBytes) throw new FetchFailure(FetchFailure.FORMAT, status, 0, 0);
                    output.write(buffer, 0, count);
                }
                cancellation.check(deadline);
                return new String(output.toByteArray(), StandardCharsets.UTF_8);
            }
        } catch (IOException unavailable) {
            if (unavailable instanceof FetchFailure || terminal(unavailable)) throw unavailable;
            cancellation.check(deadline);
            if (unavailable instanceof java.net.SocketTimeoutException) throw unavailable;
            throw new FetchFailure(FetchFailure.TRANSPORT, status, 0, 0);
        } finally { cancellation.detach(connection); connection.disconnect(); }
    }
}
