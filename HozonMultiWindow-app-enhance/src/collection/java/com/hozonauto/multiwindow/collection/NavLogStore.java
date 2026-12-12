package com.hozonauto.multiwindow.collection;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;

/** Existing collector boundary. No file, owner sidecar, scan, checkpoint or file lock. */
final class NavLogStore {
    static final String DIR = "系统日志 MWEnhance（module=nav；循环缓冲，不保证长期保存）";
    private final String session;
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
        // The original 1 Hz sample gate and property-probe admission remain upstream.
        if (!RoadTestLog.ssSystemLog(android.util.Log.INFO, "nav", "navcollect", record, null))
            throw new IOException("system_log_rejected");
    }
}
