package com.hozonauto.netahome.dockcard.media;

import android.media.MediaMetadata;
import android.os.Bundle;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The selected Neta session's recording document header, not a playback event protocol. */
final class NetaSessionLyrics {
    static final String PACKAGE = "io.neta.music";
    private static final String PREFIX = "io.neta.music.lyrics.";
    private static final String LYRIC = "android.media.metadata.LYRIC";
    private static final Pattern LENGTH = Pattern.compile("(\\d{1,3}):([0-5]?\\d)(?:[.:](\\d{1,3}))?");
    private static final Pattern ARTIST_SEPARATOR = Pattern.compile("(?i)\\s+(?:feat\\.?|ft\\.?|featuring|with)\\s+|[/\\\\&、,，;；+×]");
    private static final String[] VERSIONS = { "live", "伴奏", "翻唱", "升调", "降调", "remix", "dj", "sped", "slowed", "ktv", "remaster" };
    private NetaSessionLyrics() { }

    static final class Input {
        final String id, state, artist, lrc;
        Input(String mediaId, String status, String originalArtist, String lyrics) {
            id = mediaId; state = status; artist = originalArtist; lrc = lyrics;
        }
        boolean sameHeader(Input other) {
            return other != null && id.equals(other.id) && state.equals(other.state);
        }
        boolean same(Input other) {
            return sameHeader(other) && artist.equals(other.artist)
                    && (lrc == null ? other.lrc == null : lrc.equals(other.lrc));
        }
        boolean hasArtist() { return !artist.isEmpty(); }
        LyricDocument document(MediaMetadata metadata) {
            if (!"ready".equals(state) || lrc == null) return null;
            try { return agrees(lrc, metadata, artist) ? LyricDocument.parse(lrc) : null; }
            catch (RuntimeException malformed) { return null; }
        }
    }

    /** Wrong lyric type/size rejects the document only; header failure rejects the identity. */
    static Input read(String packageName, MediaMetadata metadata, Bundle extras) {
        if (!PACKAGE.equals(packageName) || metadata == null || extras == null) return null;
        try {
            Bundle raw = new Bundle(extras);
            Object version = raw.get(PREFIX + "VERSION");
            Object mediaId = raw.get(PREFIX + "MEDIA_ID"), state = raw.get(PREFIX + "STATE");
            Object artist = raw.get(PREFIX + "ARTIST");
            if (!(version instanceof Long) || ((Long) version).longValue() != 1L
                    || !(mediaId instanceof String) || !(state instanceof String)) return null;
            String id = (String) mediaId, status = (String) state;
            String original = artist instanceof String && bounded((String) artist) ? (String) artist : "";
            if (!bounded(id) || id.indexOf(':') <= 0 || id.indexOf(':') == id.length() - 1
                    || !("ready".equals(status) || "loading".equals(status) || "unavailable".equals(status))) return null;
            CharSequence actual = metadata.getText(MediaMetadata.METADATA_KEY_MEDIA_ID);
            if (actual == null || actual.length() > 512 || !id.contentEquals(actual)) return null;
            Object lyric = raw.get(LYRIC);
            String lrc = lyric instanceof String && ((String) lyric).length() <= LyricDocument.MAX_CHARS ? (String) lyric : null;
            return new Input(id, status, original, lrc);
        } catch (RuntimeException malformed) { return null; }
    }

    static Input fence(Input first, Input second) {
        if (first == null || !first.sameHeader(second)) return null;
        if (first.same(second)) return first;
        String artist = first.artist.equals(second.artist) ? first.artist : "";
        String lrc = first.lrc == null || !first.lrc.equals(second.lrc) ? null : first.lrc;
        return new Input(first.id, first.state, artist, lrc);
    }

    static MediaMetadata restoreArtist(MediaMetadata raw, Input identity) {
        if (!identity.hasArtist()) return raw;
        CharSequence artist = raw.getText(MediaMetadata.METADATA_KEY_ARTIST);
        if (artist != null && identity.artist.contentEquals(artist)) return raw;
        return new MediaMetadata.Builder(raw).putString(MediaMetadata.METADATA_KEY_ARTIST, identity.artist).build();
    }

    /** A source-document rejection boundary, independent of empirical search matching. */
    private static boolean agrees(String lrc, MediaMetadata metadata, String artist) {
        CharSequence name = metadata.getText(MediaMetadata.METADATA_KEY_TITLE);
        String title = name == null || name.length() > 512 ? "" : name.toString();
        String expectedTitle = normalized(title), expectedArtist = normalized(artist);
        String[] expectedArtistParts = null;
        int expectedVersions = versions(title);
        long duration = metadata.getLong(MediaMetadata.METADATA_KEY_DURATION);
        for (int start = 0; start < lrc.length();) {
            int end = lrc.indexOf('\n', start);
            if (end < 0) end = lrc.length();
            String line = lrc.substring(start, end).trim();
            start = end + 1;
            if (line.startsWith("\uFEFF")) line = line.substring(1).trim();
            if (!line.startsWith("[") || !line.endsWith("]")) continue;
            int colon = line.indexOf(':');
            if (colon <= 1) continue;
            String key = line.substring(1, colon).trim().toLowerCase(Locale.ROOT);
            if (!"ti".equals(key) && !"ar".equals(key) && !"length".equals(key)) continue;
            String value = line.substring(colon + 1, line.length() - 1).trim();
            if (value.isEmpty()) continue;
            if (!bounded(value)) return false;
            if ("ti".equals(key)) {
                if (!compatibleNormalized(expectedTitle, normalized(value))) return false;
                int actualVersions = versions(value);
                if (actualVersions != 0 && actualVersions != expectedVersions) return false;
            }
            if ("ar".equals(key) && !compatibleNormalized(expectedArtist, normalized(value))) {
                if (expectedArtistParts == null) expectedArtistParts = normalizedArtistParts(artist);
                if (!compatibleArtistParts(expectedArtistParts, normalizedArtistParts(value))) return false;
            }
            if ("length".equals(key) && duration > 0) {
                Matcher time = LENGTH.matcher(value);
                if (time.matches()) {
                    String fraction = time.group(3);
                    long millis = fraction == null ? 0L : Long.parseLong(fraction) * (fraction.length() == 1 ? 100L : fraction.length() == 2 ? 10L : 1L);
                    long length = Long.parseLong(time.group(1)) * 60000L + Long.parseLong(time.group(2)) * 1000L + millis;
                    if (Math.abs(length - duration) > Math.max(15000L, duration / 10L)) return false;
                }
            }
        }
        return true;
    }

    private static boolean compatibleNormalized(String left, String right) {
        return left.isEmpty() || right.isEmpty() || left.contains(right) || right.contains(left);
    }

    private static String[] normalizedArtistParts(String value) {
        String[] parts = ARTIST_SEPARATOR.split(value);
        for (int i = 0; i < parts.length; i++) parts[i] = normalized(parts[i]);
        return parts;
    }

    private static boolean compatibleArtistParts(String[] expected, String[] actual) {
        for (String left : expected) {
            if (left.isEmpty()) continue;
            for (String right : actual) {
                if (!right.isEmpty() && (left.contains(right) || right.contains(left))) return true;
            }
        }
        return false;
    }

    private static String normalized(String value) {
        String lower = value.toLowerCase(Locale.ROOT);
        StringBuilder text = new StringBuilder(lower.length());
        for (int i = 0; i < lower.length(); i++) if (Character.isLetterOrDigit(lower.charAt(i))) text.append(lower.charAt(i));
        return text.toString();
    }

    private static int versions(String value) {
        String lower = value.toLowerCase(Locale.ROOT);
        int result = lower.contains("现场") ? 1 : 0;
        for (int i = 0; i < VERSIONS.length; i++) {
            String version = VERSIONS[i];
            boolean found = version.charAt(0) > 127 ? lower.contains(version)
                    : versionWord(lower, version);
            if (found) result |= 1 << i;
        }
        return result;
    }

    private static boolean versionWord(String text, String version) {
        for (int at = text.indexOf(version); at >= 0; at = text.indexOf(version, at + 1)) {
            int end = at + version.length();
            boolean left = at > 0 && text.charAt(at - 1) >= 'a' && text.charAt(at - 1) <= 'z';
            boolean right = end < text.length() && text.charAt(end) >= 'a' && text.charAt(end) <= 'z';
            if (!left && !right) return true;
        }
        return false;
    }

    private static boolean bounded(String value) {
        if (value.length() == 0 || value.length() > 512 || !value.equals(value.trim())) return false;
        for (int i = 0; i < value.length(); i++) if (Character.isISOControl(value.charAt(i))) return false;
        return true;
    }
}
