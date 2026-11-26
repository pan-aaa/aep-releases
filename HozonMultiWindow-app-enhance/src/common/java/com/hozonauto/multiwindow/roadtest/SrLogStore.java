package com.hozonauto.multiwindow.roadtest;

import java.io.*;
import java.nio.channels.FileLock;
import java.nio.channels.OverlappingFileLockException;
import java.text.SimpleDateFormat;
import java.util.*;

/** F1 仅管理 /storage/emulated/0/Download/zq-log/Mutwindown/ 内本通道日志，不修改车辆或渲染状态。 */
public final class SrLogStore {
    private static final String DIR = "/storage/emulated/0/Download/zq-log/Mutwindown";
    private static final long VOLUME = 10000000L;
    private static final int MAX_FILES = 5;
    private static final long AGE = 259200000L;
    private static final int MAX_CREATE_CONFLICTS = 32;
    private static long lockContentions;
    private static long cleanupDeletedFiles;
    private static long cleanupDeletedBytes;
    private static long cleanupFailures;
    private SrLogStore() { }

    private static void checkDirectory(File dir) throws IOException {
        if (!dir.getCanonicalFile().equals(dir.getAbsoluteFile()))
            throw new IOException("redirected_directory");
    }

    private static void checkPath(File dir, File file) throws IOException {
        checkDirectory(dir);
        File canonical = file.getCanonicalFile();
        if (!canonical.equals(file.getAbsoluteFile()) || !dir.getCanonicalFile().equals(canonical.getParentFile()))
            throw new IOException("redirected_file");
    }

    private static void receipt(String channel, String tag, String message) {
        try {
            if (RoadTestLog.ssTick(channel)) RoadTestLog.ssLog(tag, message);
        } catch (Throwable ignored) {
            // F10 失败只吞掉，不回调存储或再次记录失败。
        }
    }

    private static void deleteManaged(File dir, File file) throws IOException {
        boolean deleted = false;
        try {
            checkPath(dir, file);
            if (!owned(dir, file)) throw new IOException("unmanaged_delete_rejected");
            long size = file.length();
            if (!file.delete()) throw new IOException("managed_delete_failed");
            deleted = true;
            cleanupDeletedFiles++;
            cleanupDeletedBytes += size;
        } finally {
            if (!deleted) {
                cleanupFailures++;
                receipt("sr_cleanup_error", "sr_cleanup", "operation=delete result=failed path=" + file.getPath()
                        + " cleanup_failures=" + cleanupFailures + " sr_send_not_aborted=true");
            }
        }
    }

    private static void lockBusy() {
        lockContentions++;
        receipt("sr_lock_contention", "sr_lock", "operation=append result=skipped reason=lock_busy"
                + " lock_contentions=" + lockContentions + " sr_send_not_aborted=true");
    }

    private static boolean owned(File dir, File f) throws IOException {
        checkDirectory(dir);
        return f.isFile() && f.getName().matches("sr_full_log_[0-9_-]+\\.txt")
                && f.getCanonicalFile().equals(f.getAbsoluteFile())
                && f.getCanonicalFile().getParentFile().equals(dir.getCanonicalFile());
    }

    public static synchronized void append(String message) {
        if (!RoadTestReceiver.sSrFileLogOn || message == null) return;
        long deletedBefore = cleanupDeletedFiles;
        try {
            // 仅配置根允许 Android 存储别名；子文件仍须位于该规范根内。
            // 重查可拒绝已发生的重定向，但不保证检查与文件操作之间无替换竞态。
            File dir = new File(DIR).getCanonicalFile();
            checkDirectory(dir);
            if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("mkdir_failed");
            checkDirectory(dir);
            File lockPath = new File(dir, ".sr_full_log.lock");
            checkPath(dir, lockPath);
            try (RandomAccessFile lockFile = new RandomAccessFile(lockPath, "rw");
                 FileLock lock = lockFile.getChannel().tryLock()) {
                if (lock == null) {
                    lockBusy();
                    return;
                }
                String ts = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
                byte[] record = RoadTestLog.boundedLine(ts, "SR", message, (int)Math.min(262144L, VOLUME));
                long now = System.currentTimeMillis();
                List<File> files = new ArrayList<File>();
                File[] entries = dir.listFiles();
                if (entries == null) throw new IOException("list_failed");
                for (File f : entries) {
                    if (!owned(dir, f)) continue;
                    if (f.length() > VOLUME || now - f.lastModified() > AGE) {
                        deleteManaged(dir, f);
                    } else { files.add(f); }
                }
                Collections.sort(files, new Comparator<File>() {
                    public int compare(File a, File b) {
                        int c = Long.compare(a.lastModified(), b.lastModified());
                        return c == 0 ? a.getName().compareTo(b.getName()) : c;
                    }
                });
                // Include legacy managed names in the same five-file budget.
                while (files.size() > MAX_FILES) {
                    deleteManaged(dir, files.get(0));
                    files.remove(0);
                }
                File current = files.isEmpty() ? null : files.get(files.size() - 1);
                if (current == null || current.length() + record.length > VOLUME) {
                    // Make room before creating a volume; deletion failure aborts this append.
                    while (files.size() >= MAX_FILES) {
                        deleteManaged(dir, files.get(0));
                        files.remove(0);
                    }
                    int conflicts = 0;
                    while (true) {
                        String createdAt = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
                        String suffix = conflicts == 0 ? "" : "-" + String.format(Locale.US, "%02d", conflicts);
                        current = new File(dir, "sr_full_log_" + createdAt + suffix + ".txt");
                        checkPath(dir, current);
                        if (current.createNewFile()) break;
                        if (++conflicts >= MAX_CREATE_CONFLICTS)
                            throw new IOException("create_conflict_limit conflicts=" + conflicts);
                    }
                }
                checkPath(dir, current);
                try (FileOutputStream out = new FileOutputStream(current, true)) { out.write(record); }
                try {
                    RoadTestLog.ssLogSR(current.getPath(), current.length());
                } catch (Throwable ignored) {
                    // F10 失败不作为 SR 写入失败再次记录。
                }
            } catch (OverlappingFileLockException busy) {
                lockBusy();
            }
        } catch (Throwable failure) {
            receipt("sr_io_error", "sr_error", "operation=append result=failed type=" + failure.getClass().getName()
                    + " detail=" + String.valueOf(failure.getMessage()) + " sr_send_not_aborted=true");
        } finally {
            if (cleanupDeletedFiles != deletedBefore)
                receipt("sr_cleanup_success", "sr_cleanup", "operation=delete result=success"
                        + " deleted_files=" + cleanupDeletedFiles + " deleted_bytes=" + cleanupDeletedBytes
                        + " cleanup_failures=" + cleanupFailures);
        }
    }
}
