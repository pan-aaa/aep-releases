package com.hozonauto.multiwindow.collection;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;

/** Only the controller's single writer calls this class. No maintenance while disabled. */
final class NavLogStore {
    static final String DIR = "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection";
    static final long VOLUME_BYTES = 10000000L, AGE_MS = 259200000L;
    static final int MAX_FILES = 5;
    private final String session;
    private long volume;
    private boolean lowSpace;
    private File current;

    NavLogStore(String sessionId) { session = sessionId; }

    private static void checked(File root, File path) throws IOException {
        if (!root.getCanonicalFile().equals(root) || !path.getCanonicalFile().equals(path.getAbsoluteFile())
                || !root.equals(path.getCanonicalFile().getParentFile())) throw new IOException("path_changed");
    }

    private static boolean owned(File root, File path) throws IOException {
        if (!path.getName().matches("navcollect-[0-9a-f]{32}-[0-9]{8}\\.jsonl")) return false;
        checked(root, path);
        return path.isFile();
    }

    void append(String record) throws IOException {
        byte[] bytes = record.getBytes(StandardCharsets.UTF_8);
        if (bytes.length > NavSnapshot.MAX_BYTES || bytes.length == 0) throw new IOException("sample_budget");
        File configured = new File(DIR);
        File parent = configured.getParentFile().getCanonicalFile();
        File root = new File(parent, configured.getName());
        if (!root.getCanonicalFile().equals(root)) throw new IOException("directory_redirected");
        if (!root.isDirectory() && !root.mkdirs()) throw new IOException("directory_unavailable");
        long available = root.getUsableSpace();
        if (available < 100000000L || (lowSpace && available < 150000000L)) {
            lowSpace = true; throw new IOException("low_space");
        }
        lowSpace = false;
        File lockPath = new File(root, ".navcollect.lock");
        checked(root, lockPath);
        try (RandomAccessFile lockFile = new RandomAccessFile(lockPath, "rw")) {
            FileLock lock = lockFile.getChannel().tryLock();
            if (lock == null) throw new IOException("writer_busy");
            try {
                File[] entries = root.listFiles();
                if (entries == null) throw new IOException("directory_unreadable");
                ArrayList<File> volumes = new ArrayList<File>();
                long now = System.currentTimeMillis();
                for (File file : entries) if (owned(root, file)) {
                    if (now > file.lastModified() && now - file.lastModified() > AGE_MS) {
                        if (!file.delete()) throw new IOException("retention_failed");
                    } else volumes.add(file);
                }
                Collections.sort(volumes, new Comparator<File>() {
                    public int compare(File a, File b) {
                        int time = Long.compare(a.lastModified(), b.lastModified());
                        return time != 0 ? time : a.getName().compareTo(b.getName());
                    }
                });
                if (current != null && (!current.isFile() || current.length() + bytes.length > VOLUME_BYTES)) current = null;
                // A failed partial append is never extended; the next append uses a fresh volume.
                int keep = current == null ? MAX_FILES - 1 : MAX_FILES;
                while (volumes.size() > keep) {
                    File old = volumes.remove(0);
                    checked(root, old);
                    if (old.equals(current)) { current = null; keep = MAX_FILES - 1; }
                    if (!old.delete()) throw new IOException("rotation_failed");
                }
                if (current == null) {
                    for (int conflict = 0; conflict < 32; conflict++) {
                        if (++volume > 99999999L) throw new IOException("volume_exhausted");
                        File file = new File(root, String.format(java.util.Locale.ROOT,
                            "navcollect-%s-%08d.jsonl", session, volume));
                        checked(root, file);
                        if (file.createNewFile()) { current = file; break; }
                    }
                    if (current == null) throw new IOException("name_conflict");
                }
                checked(root, current);
                if (current.length() + bytes.length > VOLUME_BYTES) throw new IOException("volume_budget");
                try (FileOutputStream out = new FileOutputStream(current, true)) {
                    out.write(bytes);
                    out.flush();
                    out.getFD().sync();
                } catch (IOException failure) { current = null; throw failure; }
            } finally { lock.release(); }
        }
    }
}
