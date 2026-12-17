package com.hozonauto.netahome.dockcard.media;

import android.media.MediaMetadata;
import android.os.Bundle;
/** The selected Neta session's recording document header, not a playback event protocol. */
final class NetaSessionLyrics {
    static final String PACKAGE = "io.neta.music";
    private static final String PREFIX = "io.neta.music.lyrics.";
    private static final String LYRIC = "android.media.metadata.LYRIC";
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
            try {
                String clean=OnlineLyricsFlow.clean(lrc);
                String title=metadata.getString(MediaMetadata.METADATA_KEY_TITLE);
                if(title==null || !OnlineLyricsFlow.headers(title,artist,clean)) return null;
                return LyricDocument.parseHistorical(clean);
            }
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

    static Input fromPlayer(MediaMetadata metadata) {
        if (metadata == null) return null;
        try {
            for (String key : new String[]{LYRIC, "android.media.metadata.LYRICS", "lrc", "lyrics", "lyric"}) {
                CharSequence value = metadata.getText(key);
                if (value == null || value.length() > LyricDocument.MAX_CHARS || value.length() == 0) continue;
                String text = value.toString();
                String id = metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_ID);
                String artist = metadata.getString(MediaMetadata.METADATA_KEY_ARTIST);
                return new Input(id == null ? "" : id, "ready", artist == null ? "" : artist, text);
            }
        } catch (RuntimeException malformed) { return null; }
        return null;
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

    private static boolean bounded(String value) {
        if (value.length() == 0 || value.length() > 512 || !value.equals(value.trim())) return false;
        for (int i = 0; i < value.length(); i++) if (Character.isISOControl(value.charAt(i))) return false;
        return true;
    }
}
