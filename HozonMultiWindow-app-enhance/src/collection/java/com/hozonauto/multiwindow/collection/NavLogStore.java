package com.hozonauto.multiwindow.collection;

import android.content.Context;
import android.os.SystemClock;
import android.system.ErrnoException;
import android.system.Os;
import android.system.OsConstants;
import android.system.StructStat;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.nio.charset.StandardCharsets;
import java.nio.file.LinkOption;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.util.Arrays;
import java.util.Base64;
import java.util.UUID;
import java.util.zip.Deflater;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

public final class NavLogStore {
    static final String DIR = "系统日志 MWEnhance（module=nav；循环缓冲，不保证长期保存）";
    private static final long VOLUME_BYTES = 128L * 1024 * 1024;
    private static final String PREFIX = "{\"drive_log\":1,";
    private static final ThreadLocal<String> EXPORT_SUMMARY = new ThreadLocal<String>();
    public static String exportHealth() {
        String result = EXPORT_SUMMARY.get(); EXPORT_SUMMARY.remove();
        return result == null ? "export_not_observed unknown" : result;
    }
    private final String session;
    private String identity, failure;
    private long written, failed, dropped, recovered, retryAt;
    private long savedBytes, paired, rotations, evictedBytes, lastSuccess;
    private DriveLine previousEnvironment;
    private volatile String status = summary("待写入");

    NavLogStore(String sessionId) {
        session = sessionId != null && sessionId.matches("[0-9a-f]{32}")
                ? sessionId : UUID.randomUUID().toString().replace("-", "");
    }
    synchronized String sessionId() { return session; }
    synchronized void append(String record) throws IOException {
        if (record == null) throw new IOException("sample_null");
        byte[] bytes = record.getBytes(StandardCharsets.UTF_8);
        if (bytes.length == 0 || bytes.length > NavSnapshot.MAX_BYTES) throw new IOException("sample_budget");
        int lineBytes = 0;
        for (byte value : bytes) {
            if (++lineBytes > 32768) throw new IOException("sample_line_budget");
            if (value == 10) lineBytes = 0;
        }
        if (lineBytes != 0) throw new IOException("sample_incomplete_line");
        if (!RoadTestLog.ssSystemLog(android.util.Log.INFO, "nav", "navcollect", record, null))
            throw new IOException("system_log_rejected");
    }

    String driveStatus() { return status; }
    synchronized String health() {
        return "written=" + written + " failed=" + failed + " dropped=" + dropped + " recovered=" + recovered
                + " last_success_ms=" + lastSuccess + " rotations=" + rotations + " evicted_bytes=" + evictedBytes
                + " detail_d=" + lastSuccess + " recovered_drops=" + recovered + " drop_full=" + evictedBytes;
    }

    public static int[] exportDrive(Context context, java.io.OutputStream output, long since, long now) throws IOException {
        String captureHealth = NavCollector.exportHealth();
        EXPORT_SUMMARY.set(captureHealth + " since=" + since + " now=" + now + " zero_reason=no_retained_directory");
        File directory = context.getExternalFilesDir("nav-drive");
        if (directory == null || !directory.exists()) return new int[3];
        if (!directory.isDirectory() || !directory.equals(directory.getCanonicalFile()))
            throw new IOException("drive_directory");
        int[] counts = new int[3];
        long scanned = 0, filtered = 0;
        try (FileChannel guard = open(checked(directory, ".sr-drive.lock")); FileLock lock = guard.lock()) {
        for (int index = 3; index >= 0; index--) {
            File file = checked(directory, "sr-drive-" + index + ".jsonl");
            if (!file.exists() || file.lastModified() < since) continue;
            try (FileChannel channel = FileChannel.open(file.toPath(), StandardOpenOption.READ, LinkOption.NOFOLLOW_LINKS)) {
                checkHeader(channel);
                long remaining = channel.size();
                channel.position(0);
                ByteBuffer block = ByteBuffer.allocate(65536);
                byte[] line = new byte[NavSnapshot.MAX_BYTES];
                byte[] previous = null;
                StringBuilder fragments = null;
                String fragmentId = null;
                int fragmentNext = 0, fragmentCount = 0;
                int length = 0;
                while (remaining > 0) {
                    if (Thread.currentThread().isInterrupted()) throw new java.io.InterruptedIOException();
                    block.clear();
                    block.limit((int) Math.min(remaining, block.capacity()));
                    int read = channel.read(block);
                    if (read <= 0) throw new IOException("drive_short_read");
                    remaining -= read;
                    block.flip();
                    while (block.hasRemaining()) {
                        byte value = block.get();
                        if (length < line.length) line[length] = value;
                        length++;
                        if (value != 10) continue;
                        try {
                            if (length > line.length) throw new IllegalArgumentException();
                            byte[] raw = Arrays.copyOf(line, length);
                            JSONObject row = new JSONObject(new String(raw, StandardCharsets.UTF_8));
                            if ("frame-fragment-v1".equals(row.optString("codec"))) {
                                int part = row.getInt("part"), parts = row.getInt("parts");
                                String id = row.getString("frame_key");
                                if (part == 0) {
                                    if (fragments != null) counts[2]++;
                                    fragments = new StringBuilder(); fragmentId = id; fragmentNext = 0; fragmentCount = parts;
                                }
                                if (fragments == null || !id.equals(fragmentId) || part != fragmentNext++
                                        || parts != fragmentCount || parts < 1 || parts > 256)
                                    throw new IllegalArgumentException();
                                fragments.append(row.getString("data"));
                                if (fragments.length() > NavSnapshot.MAX_FRAME_BYTES * 2) throw new IllegalArgumentException();
                                if (fragmentNext < parts) { length = 0; continue; }
                                raw = Base64.getDecoder().decode(fragments.toString());
                                fragments = null;
                                row = new JSONObject(new String(raw, StandardCharsets.UTF_8));
                            }
                            if (row.has("codec")) {
                                raw = unpack(row, previous);
                                row = new JSONObject(new String(raw, StandardCharsets.UTF_8));
                            }
                            JSONObject gear = row.getJSONObject("gear");
                            if (row.getInt("drive_log") != 1 || !row.getBoolean("drive_eligible")
                                    || !"drive".equals(gear.getString("state")) || gear.getInt("raw") != 8
                                    || gear.getInt("property_id") != 0x11400400 || row.getLong("drive_window") <= 0
                                    || !row.has("input") || !row.has("state") || !row.has("output")) throw new IllegalArgumentException();
                            boolean environment = "environment".equals(row.optString("kind"));
                            if (!environment && !row.has("environment_seq")) throw new IllegalArgumentException();
                            previous = environment ? raw : null;
                            long wall = row.getLong("wall_ms");
                            scanned++;
                            if (wall >= since && wall <= now) {
                                output.write(raw);
                                counts[environment ? 0 : 1]++;
                            } else filtered++;
                        } catch (JSONException | IllegalArgumentException | java.util.zip.DataFormatException invalid) {
                            counts[2]++;
                            previous = null;
                            fragments = null;
                        }
                        length = 0;
                    }
                }
                if (length != 0 || fragments != null) counts[2]++;
            }
        }
        }
        EXPORT_SUMMARY.set(captureHealth + " export_scanned=" + scanned + " export_filtered=" + filtered + " export_environment=" + counts[0]
                + " export_samples=" + counts[1] + " export_invalid=" + counts[2] + " since=" + since + " now=" + now
                + " zero_reason=" + (counts[0] + counts[1] > 0 ? "nonzero" : scanned > 0 ? "time_filter" : "no_retained_valid_frame_unknown_prior_history"));
        return counts;
    }

    private static byte[] unpack(JSONObject envelope, byte[] previous) throws JSONException, java.util.zip.DataFormatException {
        String codec = envelope.getString("codec");
        boolean linked = "zlib1-prev".equals(codec);
        if (linked ? previous == null : !"zlib1".equals(codec)) throw new IllegalArgumentException();
        java.util.zip.Inflater decoder = new java.util.zip.Inflater();
        try {
            decoder.setInput(Base64.getDecoder().decode(envelope.getString("data")));
            byte[] data = new byte[NavSnapshot.MAX_FRAME_BYTES + 1];
            int size = decoder.inflate(data);
            if (linked != decoder.needsDictionary()) throw new IllegalArgumentException();
            if (linked) {
                decoder.setDictionary(previous);
                size += decoder.inflate(data, size, data.length - size);
            }
            if (!decoder.finished() || decoder.getRemaining() != 0 || size < 2 || size >= data.length || data[size - 1] != 10)
                throw new IllegalArgumentException();
            return Arrays.copyOf(data, size);
        } finally { decoder.end(); }
    }

    private String summary(String state) {
        return "D挡 files/nav-drive/sr-drive-0…3.jsonl 4×128 MiB 写入" + written + " 失败" + failed
                + " 丢弃" + dropped + " 恢复" + recovered + " 去重配对" + paired
                + " 节省" + savedBytes / 1024 + " KiB " + state;
    }

    private boolean drop(String reason) {
        previousEnvironment = null;
        dropped++;
        status = summary(reason);
        return false;
    }

    boolean appendDrive(Context context, String record) {
        if (SystemClock.elapsedRealtime() < retryAt) return drop(failure + " 冷却中");
        try {
            if (record == null || record.length() > NavSnapshot.MAX_FRAME_BYTES || !record.startsWith("{")
                    || !record.endsWith("}\n") || record.indexOf('\n') != record.length() - 1
                    || record.indexOf('\r') >= 0) return drop("格式错误");
            JSONTokener json = new JSONTokener(record);
            JSONObject row = new JSONObject(json);
            if (json.nextClean() != 0) return drop("JSON尾部错误");
            if (!Boolean.TRUE.equals(row.opt("drive_eligible"))) return drop("非D挡");
            boolean sample = (!row.has("kind") || "sample".equals(row.opt("kind")))
                    && row.has("environment_seq") && row.has("input") && row.has("output") && row.has("state");
            if (!sample && !"environment".equals(row.opt("kind"))) return drop("记录类型错误");
            if (row.has("buildId") || row.has("versionProfile") || row.has("packageProfile")
                    || row.has("drive_log") || row.has("codec")) return drop("字段冲突");
            if (context == null) throw new IOException("no_context");
            if (identity == null) identity = readIdentity(context);
            byte[] bytes = (identity + record.substring(1)).getBytes(StandardCharsets.UTF_8);
            if (bytes.length > NavSnapshot.MAX_FRAME_BYTES) return drop("frame_budget_1MiB");
            DriveLine line = new DriveLine(bytes, row, record, sample, previousEnvironment);
            if (line.stored.length > NavSnapshot.MAX_BYTES) {
                line.standalone();
                line.stored = fragment(line.stored, row);
                line.linked = false;
            }
            boolean repaired = writeDrive(context, line, previousEnvironment);
            previousEnvironment = sample ? null : line;
            savedBytes += bytes.length - line.stored.length;
            if (line.linked) paired++;
            written++;
            lastSuccess = SystemClock.elapsedRealtime();
            boolean recovery = repaired || retryAt != 0;
            if (recovery) recovered++;
            retryAt = 0;
            status = summary((recovery ? "已恢复" : "已写入")
                    + (identity.contains("\"unknown\"") ? " 版本缺项" : ""));
            return true;
        } catch (JSONException invalid) {
            return drop("JSON错误");
        } catch (IOException | RuntimeException error) {
            failed++;
            retryAt = SystemClock.elapsedRealtime() + 30000L;
            failure = error.getMessage();
            if (failure == null || !failure.matches("[a-z_]{1,32}")) failure = error.getClass().getSimpleName();
            return drop(failure + " 冷却30秒");
        }
    }

    private static byte[] fragment(byte[] bytes, JSONObject row) throws JSONException {
        String encoded = Base64.getEncoder().encodeToString(bytes);
        int parts = (encoded.length() + 11999) / 12000;
        String key = row.optString("session") + ":" + row.optLong("generation") + ":"
                + row.optLong("drive_window") + ":" + row.optLong("seq");
        StringBuilder result = new StringBuilder(encoded.length() + parts * 256);
        for (int part = 0; part < parts; part++) {
            result.append(PREFIX).append(new JSONObject().put("codec", "frame-fragment-v1")
                    .put("frame_key", key).put("wall_ms", row.optLong("wall_ms"))
                    .put("part", part).put("parts", parts)
                    .put("data", encoded.substring(part * 12000, Math.min(encoded.length(), (part + 1) * 12000))).toString().substring(1)).append('\n');
        }
        return result.toString().getBytes(StandardCharsets.UTF_8);
    }

    private static final class DriveLine {
        final byte[] raw;
        final String key, input;
        byte[] stored;
        boolean linked;
        long end;

        DriveLine(byte[] bytes, JSONObject row, String record, boolean sample, DriveLine previous) {
            raw = bytes;
            long sequence = row.optLong(sample ? "environment_seq" : "seq", -1);
            long generation = row.optLong("generation", -1);
            long window = row.optLong("drive_window", -1);
            long callback = row.optLong("callback_ms", -1);
            String id = row.optString("session", "");
            key = sequence > 0 && generation >= 0 && window > 0 && callback >= 0 && !id.isEmpty()
                    ? id + ":" + generation + ":" + window + ":" + sequence + ":" + callback : null;
            int start = record.indexOf(",\"input\":{");
            int stop = start < 0 ? -1 : record.indexOf(sample ? ",\"output\":" : ",\"state\":", start);
            input = stop > start ? record.substring(start, stop) : null;
            if (sample && previous != null && key != null && key.equals(previous.key)
                    && input != null && input.equals(previous.input)) {
                stored = pack(bytes, previous.raw);
                linked = stored != raw;
            } else standalone();
        }

        void standalone() {
            stored = pack(raw, null);
            linked = false;
        }
    }

    private static byte[] pack(byte[] raw, byte[] dictionary) {
        Deflater deflater = new Deflater(Deflater.BEST_SPEED);
        try {
            if (dictionary != null) deflater.setDictionary(dictionary);
            deflater.setInput(raw);
            deflater.finish();
            byte[] compressed = new byte[raw.length];
            int count = deflater.deflate(compressed);
            if (!deflater.finished() || count == 0) return raw;
            String header = PREFIX + "\"codec\":\"" + (dictionary == null ? "zlib1" : "zlib1-prev") + "\",\"data\":\"";
            if (header.length() + 4 * ((count + 2) / 3) + 3 >= raw.length) return raw;
            String data = Base64.getEncoder().encodeToString(Arrays.copyOf(compressed, count));
            return (header + data + "\"}\n").getBytes(StandardCharsets.UTF_8);
        } finally {
            deflater.end();
        }
    }

    private static String field(JSONObject build, String key, int limit) {
        Object value = build.opt(key);
        return value instanceof String && ((String) value).length() <= limit
                && ((String) value).matches("[A-Za-z0-9][A-Za-z0-9._+-]*") ? (String) value : "unknown";
    }

    private static String readIdentity(Context context) {
        JSONObject build = new JSONObject();
        try (InputStream stream = context.getAssets().open("lyrics-build.json")) {
            byte[] buffer = new byte[8193];
            int size = 0;
            while (size < buffer.length) {
                int count = stream.read(buffer, size, buffer.length - size);
                if (count < 0) break;
                if (count == 0) throw new IOException("asset_read");
                size += count;
            }
            if (size < buffer.length) build = new JSONObject(new String(buffer, 0, size, StandardCharsets.UTF_8));
        } catch (Exception unavailable) {
            build = new JSONObject();
        }
        return PREFIX + "\"buildId\":\"" + field(build, "buildId", 128)
                + "\",\"versionProfile\":\"" + field(build, "versionProfile", 80)
                + "\",\"packageProfile\":\"" + field(build, "packageProfile", 80) + "\",";
    }

    private static File checked(File directory, String name) throws IOException {
        File file = new File(directory, name);
        try {
            StructStat stat = Os.lstat(file.getPath());
            if (!OsConstants.S_ISREG(stat.st_mode) || stat.st_nlink != 1 || stat.st_size > VOLUME_BYTES)
                throw new IOException("unsafe_target");
        } catch (ErrnoException error) {
            if (error.errno != OsConstants.ENOENT) throw new IOException(error);
        }
        return file;
    }

    private static FileChannel open(File file) throws IOException {
        return FileChannel.open(file.toPath(), StandardOpenOption.CREATE, StandardOpenOption.READ,
                StandardOpenOption.WRITE, LinkOption.NOFOLLOW_LINKS);
    }

    private static byte[] read(FileChannel channel, long offset, int count) throws IOException {
        ByteBuffer buffer = ByteBuffer.allocate(count);
        channel.position(offset);
        while (buffer.hasRemaining()) {
            if (channel.read(buffer) <= 0) throw new IOException("short_read");
        }
        return buffer.array();
    }

    private static void checkHeader(FileChannel channel) throws IOException {
        if (channel.size() != 0 && (channel.size() < PREFIX.length()
                || !PREFIX.equals(new String(read(channel, 0, PREFIX.length()), StandardCharsets.UTF_8))))
            throw new IOException("foreign_file");
    }

    private static boolean repairTail(FileChannel channel) throws IOException {
        long size = channel.size();
        if (size == 0 || read(channel, size - 1, 1)[0] == '\n') return false;
        int count = (int) Math.min(size, NavSnapshot.MAX_BYTES);
        byte[] tail = read(channel, size - count, count);
        int end = count;
        while (end > 0 && tail[end - 1] != '\n') end--;
        if (end == 0 && size > count) throw new IOException("bad_tail");
        channel.truncate(size - count + end);
        return true;
    }

    private boolean writeDrive(Context context, DriveLine line, DriveLine previous) throws IOException {
        File directory = context.getExternalFilesDir("nav-drive");
        if (directory == null || !"nav-drive".equals(directory.getName()) || !directory.isDirectory()
                || !directory.equals(directory.getCanonicalFile()))
            throw new IOException("drive_directory");
        try (FileChannel guard = open(checked(directory, ".sr-drive.lock")); FileLock lock = guard.tryLock()) {
            if (lock == null) throw new IOException("drive_busy");
            File active = checked(directory, "sr-drive-0.jsonl");
            boolean repaired;
            try (FileChannel channel = open(active)) {
                checkHeader(channel);
                repaired = repairTail(channel);
                long size = channel.size();
                if (line.linked && (repaired || previous.end != size || size + line.stored.length > VOLUME_BYTES
                        || !Arrays.equals(previous.stored, read(channel, size - previous.stored.length, previous.stored.length)))) {
                    line.standalone();
                }
                if (size + line.stored.length <= VOLUME_BYTES) {
                    writeLine(channel, line.stored);
                    line.end = size + line.stored.length;
                    return repaired;
                }
            }
            File[] volumes = {active, null, null, null};
            int last = 0;
            while (last < volumes.length - 1) {
                last++;
                File archive = checked(directory, "sr-drive-" + last + ".jsonl");
                volumes[last] = archive;
                if (!archive.exists()) break;
                try (FileChannel channel = FileChannel.open(archive.toPath(), StandardOpenOption.READ, LinkOption.NOFOLLOW_LINKS)) {
                    checkHeader(channel);
                    long size = channel.size();
                    if (size == 0 || read(channel, size - 1, 1)[0] != '\n') throw new IOException("bad_archive");
                }
            }
            for (int index = last; index > 0; index--) {
                if (index == 3 && volumes[index].exists()) evictedBytes += volumes[index].length();
                Files.move(volumes[index - 1].toPath(), volumes[index].toPath(), StandardCopyOption.REPLACE_EXISTING);
            }
            rotations++;
            try (FileChannel channel = FileChannel.open(active.toPath(), StandardOpenOption.CREATE_NEW, StandardOpenOption.WRITE)) {
                writeLine(channel, line.stored);
                line.end = line.stored.length;
            }
            return repaired;
        }
    }

    private static void writeLine(FileChannel channel, byte[] bytes) throws IOException {
        long offset = channel.size();
        channel.position(offset);
        try {
            ByteBuffer buffer = ByteBuffer.wrap(bytes);
            while (buffer.hasRemaining()) {
                if (channel.write(buffer) <= 0) throw new IOException("short_write");
            }
        } catch (IOException | RuntimeException error) {
            channel.truncate(offset);
            throw error;
        }
    }
}
