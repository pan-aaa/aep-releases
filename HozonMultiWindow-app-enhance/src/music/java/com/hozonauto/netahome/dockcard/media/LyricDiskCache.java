package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.util.AtomicFile;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

final class LyricDiskCache {
    private static final int MAX_BYTES = 128 * 1024;
    private static final long MAX_AGE = 7L * 86400000L;

    private LyricDiskCache() { }

    private static byte[] digest(byte[] data) throws NoSuchAlgorithmException {
        return MessageDigest.getInstance("SHA-256").digest(data);
    }

    private static AtomicFile slot(Context context, byte[] fingerprint) throws IOException {
        File cache = context.getCacheDir();
        if (cache == null) throw new IOException("cache_unavailable");
        return new AtomicFile(new File(cache, "multiwindow-lrc-v1-" + (fingerprint[0] & 31)));
    }

    static synchronized HistoricalLyricsClient.Document read(Context context, String key,
            HistoricalLyricsClient.Cancel request) {
        int result = OfflineMusicDiagnostics.UNAVAILABLE;
        try {
            byte[] fingerprint = digest(key.getBytes(StandardCharsets.UTF_8));
            AtomicFile file = slot(context, fingerprint);
            try (DataInputStream input = new DataInputStream(file.openRead())) {
                byte[] stored = new byte[32];
                input.readFully(stored);
                if (!MessageDigest.isEqual(fingerprint, stored)) return null;
                long age = System.currentTimeMillis() - input.readLong();
                if (age < 0 || age >= MAX_AGE) { result = OfflineMusicDiagnostics.STALE; return null; }
                int provider = input.readInt();
                int size = input.readInt();
                if (provider < 1 || (provider > 6 && provider != 9) || size < 1 || size > MAX_BYTES) throw new IOException("header");
                input.readFully(stored);
                byte[] body = new byte[size];
                input.readFully(body);
                if (input.read() != -1 || !MessageDigest.isEqual(stored, digest(body))) throw new IOException("body");
                String lyric = new String(body, StandardCharsets.UTF_8);
                LyricDocument parsed = LyricDocument.parseHistorical(lyric);
                if (parsed == null || !parsed.timed()) throw new IOException("timing");
                HistoricalLyricsClient.Document answer = new HistoricalLyricsClient.Document(lyric, 0);
                answer.provider = provider;
                result = OfflineMusicDiagnostics.OK;
                return answer;
            }
        } catch (java.io.FileNotFoundException missing) {
            return null;
        } catch (Exception invalid) {
            result = OfflineMusicDiagnostics.LYRIC_FORMAT;
            return null;
        } finally {
            request.event(6, result, 2, 0, 0, 0);
        }
    }

    static synchronized void write(Context context, String key, HistoricalLyricsClient.Document document,
            HistoricalLyricsClient.Cancel request) {
        AtomicFile file = null;
        FileOutputStream stream = null;
        int result = OfflineMusicDiagnostics.UNAVAILABLE;
        try {
            byte[] body = document.lrc.getBytes(StandardCharsets.UTF_8);
            if (body.length > MAX_BYTES) { result = OfflineMusicDiagnostics.REFUSED; return; }
            byte[] fingerprint = digest(key.getBytes(StandardCharsets.UTF_8));
            file = slot(context, fingerprint);
            stream = file.startWrite();
            DataOutputStream output = new DataOutputStream(stream);
            output.write(fingerprint);
            output.writeLong(System.currentTimeMillis());
            output.writeInt(document.provider);
            output.writeInt(body.length);
            output.write(digest(body));
            output.write(body);
            output.flush();
            request.check(Long.MAX_VALUE);
            file.finishWrite(stream);
            stream = null;
            result = OfflineMusicDiagnostics.OK;
        } catch (Exception unavailable) {
            if (file != null && stream != null) {
                try { file.failWrite(stream); } catch (RuntimeException ignored) { }
            }
        } finally {
            request.event(6, result, 3, document.provider, 0, 0);
        }
    }
}
