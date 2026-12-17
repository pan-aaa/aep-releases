package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.util.Base64;
import java.util.UUID;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.zip.Deflater;
import java.util.zip.Inflater;
import org.json.JSONObject;

final class DriveStore {
    static final String SESSION = UUID.randomUUID().toString().replace("-", "");
    static final int FRAME_BYTES = 1048576;
    private static final long VOLUME_BYTES = 128L * 1024 * 1024;
    private static final ThreadLocal<String> EXPORT_HEALTH = new ThreadLocal<String>();
    private static final Object IO = new Object();
    private static final Object COUNTERS = new Object();
    private static final ThreadPoolExecutor WRITER = new ThreadPoolExecutor(1, 1, 30,
            TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(8));
    private static volatile File directory;
    private static long queued, written, failed, dropped, recovered, rotated, evictedBytes, lastSuccess, healthChanges;
    private static String failure = "not_initialized";
    static { WRITER.allowCoreThreadTimeOut(true); }

    static void initialize(Context context) {
        try {
            File files = context.getExternalFilesDir("nav-drive");
            if (files == null || !files.isDirectory() || !files.equals(files.getCanonicalFile()))
                throw new IOException("drive_directory");
            directory = files;
            synchronized (COUNTERS) { healthFailure("none"); }
        } catch (Throwable error) { synchronized (COUNTERS) { failed++; healthFailure(error.getClass().getSimpleName()); } }
    }

    private static void healthFailure(String reason) {
        if (!reason.equals(failure)) healthChanges++;
        failure = reason;
    }

    static JSONObject healthSnapshot() throws Exception {
        synchronized (COUNTERS) {
            return new JSONObject().put("scope", "process_cumulative").put("snapshot_atomic", true)
                    .put("observed_elapsed_ms", SystemClock.elapsedRealtime()).put("state_changes", healthChanges)
                    .put("queued", queued).put("written", written).put("failed", failed).put("dropped", dropped)
                    .put("recovered", recovered).put("rotations", rotated).put("evicted_bytes", evictedBytes)
                    .put("last_success_ms", lastSuccess == 0 ? JSONObject.NULL : lastSuccess)
                    .put("last_success_state", lastSuccess == 0 ? "unknown" : "observed")
                    .put("last_success_clock", "elapsed_realtime").put("reason", failure);
        }
    }

    static String health() {
        synchronized (COUNTERS) {
            return "queued=" + queued + " written=" + written + " failed=" + failed + " dropped=" + dropped
                    + " recovered=" + recovered + " rotations=" + rotated + " evicted_bytes=" + evictedBytes
                    + " last_success_ms=" + lastSuccess + " reason=" + failure;
        }
    }
    static String exportHealth() {
        String snapshot = EXPORT_HEALTH.get(); EXPORT_HEALTH.remove();
        return snapshot == null ? "export_not_observed unknown" : snapshot;
    }

    static boolean offer(final String record) {
        if (record == null || record.getBytes(StandardCharsets.UTF_8).length > FRAME_BYTES) {
            synchronized (COUNTERS) { dropped++; healthFailure("frame_budget_1MiB"); }
            return false;
        }
        try {
            WRITER.execute(new Runnable() { public void run() { append(record); } });
            synchronized (COUNTERS) { queued++; }
            return true;
        } catch (Throwable rejected) {
            synchronized (COUNTERS) { dropped++; healthFailure("queue_full"); }
            return false;
        }
    }

    static boolean flush() {
        final java.util.concurrent.CountDownLatch barrier = new java.util.concurrent.CountDownLatch(1);
        try {
            WRITER.execute(new Runnable() { public void run() { barrier.countDown(); } });
            return barrier.await(10, TimeUnit.SECONDS);
        } catch (Throwable failure) { return false; }
    }

    private static File checked(File root, String name) throws IOException {
        File file = new File(root, name);
        if (!file.getCanonicalFile().equals(file.getAbsoluteFile()) || Files.isSymbolicLink(file.toPath())
                || file.exists() && (!file.isFile() || file.length() > VOLUME_BYTES)) throw new IOException("unsafe_drive_file");
        return file;
    }

    private static FileChannel open(File file) throws IOException {
        return FileChannel.open(file.toPath(), StandardOpenOption.READ, StandardOpenOption.WRITE,
                StandardOpenOption.CREATE, LinkOption.NOFOLLOW_LINKS);
    }

    private static byte[] encode(String record) throws Exception {
        byte[] raw = (record + "\n").getBytes(StandardCharsets.UTF_8);
        Deflater compressor = new Deflater(Deflater.BEST_SPEED);
        byte[] bytes = new byte[raw.length + 1024];
        int count;
        try {
            compressor.setInput(raw); compressor.finish(); count = compressor.deflate(bytes);
            if (!compressor.finished()) throw new IOException("compression_budget");
        } finally { compressor.end(); }
        String encoded = Base64.getEncoder().encodeToString(java.util.Arrays.copyOf(bytes, count));
        JSONObject row = new JSONObject(record);
        String key = row.getString("session") + ":" + row.getLong("generation") + ":"
                + row.getLong("drive_window") + ":" + row.getLong("frame");
        int parts = (encoded.length() + 11999) / 12000;
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        for (int part = 0; part < parts; part++) {
            String line = new JSONObject().put("codec", "s-drive-zlib-fragment-v1").put("frame_key", key)
                    .put("part", part).put("parts", parts).put("wall_ms", row.getLong("wall_ms"))
                    .put("data", encoded.substring(part * 12000, Math.min(encoded.length(), (part + 1) * 12000))).toString() + "\n";
            output.write(line.getBytes(StandardCharsets.UTF_8));
        }
        return output.toByteArray();
    }

    private static void append(String record) {
        try {
            byte[] bytes = encode(record);
            synchronized (IO) {
                File root = directory;
                if (root == null) throw new IOException("not_initialized");
                try (FileChannel guard = open(checked(root, ".sr-drive.lock")); FileLock lock = guard.lock()) {
                    File active = checked(root, "sr-drive-0.jsonl");
                    try (FileChannel channel = open(active)) {
                        long size = channel.size();
                        if (size > 0) {
                            ByteBuffer last = ByteBuffer.allocate(1);
                            channel.read(last, size - 1);
                            if (last.array()[0] != 10) {
                                long start = Math.max(0, size - FRAME_BYTES * 2L);
                                ByteBuffer tail = ByteBuffer.allocate((int) (size - start));
                                channel.position(start);
                                while (tail.hasRemaining() && channel.read(tail) > 0) { }
                                int end = tail.position();
                                while (end > 0 && tail.array()[end - 1] != 10) end--;
                                if (end == 0 && start != 0) throw new IOException("bad_tail");
                                channel.truncate(start + end);
                                synchronized (COUNTERS) { recovered++; }
                            }
                        }
                    }
                    if (active.length() + bytes.length > VOLUME_BYTES) {
                        for (int index = 3; index > 0; index--) {
                            File prior = checked(root, "sr-drive-" + (index - 1) + ".jsonl");
                            File next = checked(root, "sr-drive-" + index + ".jsonl");
                            if (!prior.exists()) continue;
                            if (index == 3 && next.exists()) {
                                long bytesEvicted = next.length();
                                synchronized (COUNTERS) { evictedBytes += bytesEvicted; }
                            }
                            Files.move(prior.toPath(), next.toPath(), StandardCopyOption.REPLACE_EXISTING);
                        }
                        synchronized (COUNTERS) { rotated++; }
                    }
                    try (FileChannel channel = open(active)) {
                        long offset = channel.size(); channel.position(offset);
                        try {
                            ByteBuffer buffer = ByteBuffer.wrap(bytes);
                            while (buffer.hasRemaining()) if (channel.write(buffer) <= 0) throw new IOException("short_write");
                        } catch (Throwable error) { channel.truncate(offset); throw error; }
                    }
                    synchronized (COUNTERS) {
                        if (!"none".equals(failure)) recovered++;
                        healthFailure("none"); written++; lastSuccess = SystemClock.elapsedRealtime();
                    }
                }
            }
        } catch (Throwable error) {
            synchronized (COUNTERS) { failed++; healthFailure(error.getClass().getSimpleName()); }
        }
    }

    static long[] export(OutputStream output, long since, long now) throws Exception {
        long[] counts = new long[5];
        EXPORT_HEALTH.set(health());
        synchronized (IO) {
            File root = directory;
            if (root == null || !root.exists()) return counts;
            try (FileChannel guard = open(checked(root, ".sr-drive.lock")); FileLock lock = guard.lock()) {
                for (int index = 3; index >= 0; index--) {
                    File file = checked(root, "sr-drive-" + index + ".jsonl");
                    if (!file.exists()) continue;
                    try (BufferedReader reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8))) {
                        StringBuilder payload = null;
                        String key = null;
                        int next = 0, parts = 0;
                        String line;
                        while ((line = boundedLine(reader)) != null) {
                            if (Thread.currentThread().isInterrupted()) throw new java.io.InterruptedIOException();
                            counts[0]++;
                            try {
                                if (line.length() > 16384) throw new IOException("line_budget");
                                JSONObject piece = new JSONObject(line);
                                if (!"s-drive-zlib-fragment-v1".equals(piece.getString("codec"))) throw new IOException("codec");
                                int part = piece.getInt("part");
                                if (part == 0) {
                                    if (payload != null) counts[4]++;
                                    payload = new StringBuilder(); key = piece.getString("frame_key"); next = 0; parts = piece.getInt("parts");
                                }
                                if (payload == null || part != next++ || !key.equals(piece.getString("frame_key"))
                                        || parts != piece.getInt("parts") || parts < 1 || parts > 256) throw new IOException("fragment_order");
                                payload.append(piece.getString("data"));
                                if (payload.length() > FRAME_BYTES * 2) throw new IOException("frame_budget");
                                if (next < parts) continue;
                                Inflater decoder = new Inflater();
                                byte[] raw = new byte[FRAME_BYTES + 1];
                                int length;
                                try {
                                    decoder.setInput(Base64.getDecoder().decode(payload.toString())); length = decoder.inflate(raw);
                                    if (!decoder.finished() || decoder.getRemaining() != 0 || length >= raw.length) throw new IOException("inflate_budget");
                                } finally { decoder.end(); }
                                payload = null;
                                JSONObject frame = new JSONObject(new String(raw, 0, length, StandardCharsets.UTF_8));
                                counts[1]++;
                                long wall = frame.getLong("wall_ms");
                                if (wall < since || wall > now) { counts[3]++; continue; }
                                try { output.write(raw, 0, length); }
                                catch (IOException sinkFailure) { throw new java.io.UncheckedIOException(sinkFailure); }
                                counts[2]++;
                            } catch (java.io.InterruptedIOException cancelled) { throw cancelled; }
                            catch (java.io.UncheckedIOException sinkFailure) { throw sinkFailure.getCause(); }
                            catch (Exception invalid) { counts[4]++; payload = null; }
                        }
                        if (payload != null) counts[4]++;
                    }
                }
            }
        }
        return counts;
    }

    private static String boundedLine(BufferedReader reader) throws IOException {
        StringBuilder line = new StringBuilder(1024);
        int value;
        boolean any = false, oversized = false;
        while ((value = reader.read()) != -1) {
            any = true;
            if (value == 10) break;
            if (line.length() < 16385) line.append((char) value); else oversized = true;
        }
        if (!any) return null;
        return oversized ? "oversized_invalid_line" : line.toString();
    }
}
