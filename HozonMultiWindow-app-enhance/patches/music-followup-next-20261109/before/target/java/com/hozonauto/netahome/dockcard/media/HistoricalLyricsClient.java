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

    Document fetch(LyricProtocol.Track captured, Cancel cancellation) throws IOException {
        if (!eligible(captured)) throw new IOException("metadata_unavailable");
        long deadline = SystemClock.elapsedRealtime() + DEADLINE_MS;
        String query = URLEncoder.encode(captured.title + " " + captured.artist, "UTF-8");
        String search = get("/api/search/get?type=1&offset=0&limit=3&s=" + query,
                SEARCH_BYTES, cancellation, deadline);
        try {
            long selected = match(search, captured);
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

    private static long match(String reply, LyricProtocol.Track track) throws JSONException, IOException {
        JSONObject envelope = new JSONObject(reply);
        if (envelope.optInt("code", 200) != 200) throw new IOException("search_status");
        JSONObject result = envelope.optJSONObject("result");
        JSONArray songs = result == null ? null : result.optJSONArray("songs");
        if (songs == null || songs.length() == 0)
            throw new MatchFailure("search_empty", OfflineMusicDiagnostics.SEARCH_EMPTY);
        long selected = 0, best = Long.MAX_VALUE;
        boolean ambiguous = false;
        boolean titleMatched = false, validCandidate = false, artistMatched = false;
        String title = normalize(track.title), artist = normalize(track.artist);
        for (int i = 0; i < Math.min(3, songs.length()); i++) {
            JSONObject song = songs.optJSONObject(i);
            if (song == null || !title.equals(normalize(song.optString("name", "")))) continue;
            titleMatched = true;
            long id = song.optLong("id", 0), duration = song.optLong("duration", song.optLong("dt", 0));
            JSONArray singers = song.optJSONArray("artists");
            if (singers == null) singers = song.optJSONArray("ar");
            if (id <= 0 || duration <= 0 || duration > Integer.MAX_VALUE || singers == null
                    || singers.length() == 0 || singers.length() > 16) continue;
            validCandidate = true;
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
            artistMatched = true;
            if (difference > 8000L) continue;
            if (difference < best) { selected = id; best = difference; ambiguous = false; }
            else if (difference == best && selected != id) ambiguous = true;
        }
        if (selected == 0) throw new MatchFailure("candidate_mismatch",
                !titleMatched ? OfflineMusicDiagnostics.TITLE_MISMATCH
                : !validCandidate ? OfflineMusicDiagnostics.CANDIDATE_INVALID
                : !artistMatched ? OfflineMusicDiagnostics.ARTIST_MISMATCH
                : OfflineMusicDiagnostics.DURATION_MISMATCH);
        if (ambiguous) throw new IOException("ambiguous_candidate");
        return selected;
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
