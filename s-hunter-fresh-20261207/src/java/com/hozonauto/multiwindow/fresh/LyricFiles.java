package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.util.AtomicFile;
import android.util.Base64;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import org.json.JSONArray;

final class LyricFiles {
    private static final long WEEK = 7L * 24 * 60 * 60 * 1000;
    private static final int CAPACITY = 128 * 1024;

    private LyricFiles() { }

    private static String fingerprint(String text) throws NoSuchAlgorithmException {
        byte[] digest = MessageDigest.getInstance("SHA-256").digest(text.getBytes(StandardCharsets.UTF_8));
        return Base64.encodeToString(digest, Base64.NO_WRAP);
    }

    private static File location(Context context, String hash) throws IOException {
        File folder = context.getCacheDir();
        if (folder == null) throw new IOException("unavailable");
        return new File(folder, "fresh-timed-lrc16-" + (hash.hashCode() & 31));
    }

    static String restore(Context context, String key, int request, LyricMatch song) {
        int result = 7;
        try {
            String hash = fingerprint(key);
            File file = location(context, hash);
            if (!file.isFile() || file.length() > CAPACITY) return null;
            byte[] bytes = new AtomicFile(file).readFully();
            JSONArray entry = new JSONArray(new String(bytes, StandardCharsets.UTF_8));
            if (!hash.equals(entry.getString(0))) return null;
            long age = System.currentTimeMillis() - entry.getLong(1);
            if (age < 0 || age >= WEEK) { result = 8; return null; }
            String text = entry.getString(2);
            if (text.length() > 65536 || !fingerprint(text).equals(entry.getString(3))
                    || song.rejection(text) != 0) { result = 10; return null; }
            result = 6;
            return text;
        } catch (Exception invalid) {
            result = 4;
            return null;
        } finally {
            Diagnostic.lyric(request, 37, result, 1);
        }
    }

    static void save(Context context, String key, String text, int request) {
        AtomicFile destination = null;
        FileOutputStream pending = null;
        int result = 4;
        try {
            String hash = fingerprint(key);
            byte[] entry = new JSONArray().put(hash).put(System.currentTimeMillis()).put(text).put(fingerprint(text))
                    .toString().getBytes(StandardCharsets.UTF_8);
            if (entry.length > CAPACITY || Thread.currentThread().isInterrupted()) { result = 8; return; }
            destination = new AtomicFile(location(context, hash));
            pending = destination.startWrite();
            pending.write(entry);
            destination.finishWrite(pending);
            pending = null;
            result = 2;
        } catch (Exception unavailable) {
            if (destination != null && pending != null) {
                try { destination.failWrite(pending); } catch (RuntimeException ignored) { }
            }
        } finally {
            Diagnostic.lyric(request, 37, result, 2);
        }
    }
}
