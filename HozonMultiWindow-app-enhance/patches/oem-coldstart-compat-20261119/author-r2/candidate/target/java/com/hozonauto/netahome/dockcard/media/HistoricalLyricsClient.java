package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** Historical metadata search only: a matching result never proves source playback identity. */
final class HistoricalLyricsClient {
    static final long DEADLINE_MS = 18000L;
    private static final int SEARCH_BYTES = 262144, LYRIC_BYTES = 393216;
    private static final String ORIGIN = "https://music.163.com";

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

    Document fetch(LyricProtocol.Track captured, Cancel cancellation, OfflineMusicDiagnostics.Trace trace) throws IOException {
        if (!eligible(captured)) throw new IOException("metadata_unavailable");
        int[] observation = searchShape(captured);
        try {
        long deadline = SystemClock.elapsedRealtime() + DEADLINE_MS;
        String query = URLEncoder.encode(captured.title + " " + captured.artist, "UTF-8");
        String search = get("/api/search/get?type=1&offset=0&limit=3&s=" + query,
                SEARCH_BYTES, cancellation, deadline);
        try {
            long selected = match(search, captured, observation, trace);
            cancellation.check(deadline);
            String reply = get("/api/song/lyric?id=" + selected + "&lv=-1&kv=-1&tv=-1",
                    LYRIC_BYTES, cancellation, deadline);
            JSONObject envelope = new JSONObject(reply);
            if (envelope.optInt("code", 200) != 200 || envelope.optBoolean("nolyric", false)
                    || envelope.optBoolean("uncollected", false)) throw new IOException("no_lyrics");
            JSONObject body = envelope.optJSONObject("lrc");
            String lrc = body == null ? null : body.optString("lyric", null);
            if (lrc == null || lrc.length() > LyricDocument.MAX_CHARS
                    || LyricDocument.parse(lrc) == null) throw new IOException("invalid_lrc");
            cancellation.check(deadline);
            return new Document(lrc, selected);
        } catch (JSONException malformed) { throw new IOException("malformed_json", malformed); }
        } finally { OfflineMusicDiagnostics.search(trace, observation); }
    }

    /** Fixed failure categories shared by OEM and external empirical lyric routes. */
    static int failureReason(Exception error) {
        if (error instanceof MatchFailure) return ((MatchFailure) error).diagnosticReason;
        String reason = error.getMessage();
        if ("candidate_mismatch".equals(reason) || "search_empty".equals(reason)) return OfflineMusicDiagnostics.CANDIDATE_MISMATCH;
        if ("ambiguous_candidate".equals(reason)) return OfflineMusicDiagnostics.CANDIDATE_AMBIGUOUS;
        if ("no_lyrics".equals(reason) || "invalid_lrc".equals(reason)) return OfflineMusicDiagnostics.NO_LYRICS;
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
        if (envelope.optInt("code", 200) != 200) throw new IOException("search_status");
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

    private static String get(String path, int maximumBytes, Cancel cancellation, long deadline) throws IOException {
        cancellation.check(deadline);
        URL url = new URL(ORIGIN + path);
        if (!"https".equals(url.getProtocol()) || !"music.163.com".equals(url.getHost())
                || url.getUserInfo() != null) throw new IOException("endpoint");
        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
        if (!cancellation.attach(connection)) { connection.disconnect(); throw new IOException("cancelled"); }
        try {
            connection.setConnectTimeout(3000);
            connection.setReadTimeout(4000);
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setRequestMethod("GET");
            connection.setRequestProperty("Referer", ORIGIN);
            connection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36");
            connection.setRequestProperty("Accept-Encoding", "identity");
            connection.setRequestProperty("Cookie", "");
            connection.setRequestProperty("Authorization", "");
            if (connection.getResponseCode() != 200) throw new IOException("http_status");
            cancellation.check(deadline);
            long length = connection.getContentLengthLong();
            if (length > maximumBytes) throw new IOException("body_bound");
            try (InputStream input = connection.getInputStream();
                 ByteArrayOutputStream output = new ByteArrayOutputStream(Math.min(maximumBytes, 8192))) {
                byte[] buffer = new byte[4096];
                int total = 0;
                while (true) {
                    cancellation.check(deadline);
                    int count = input.read(buffer);
                    if (count < 0) break;
                    if (count == 0) continue;
                    total += count;
                    if (total > maximumBytes) throw new IOException("body_bound");
                    output.write(buffer, 0, count);
                }
                cancellation.check(deadline);
                return new String(output.toByteArray(), StandardCharsets.UTF_8);
            }
        } finally { cancellation.detach(connection); connection.disconnect(); }
    }
}
