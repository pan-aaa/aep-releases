package com.hozonauto.multiwindow.roadtest;

import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.util.HashMap;
import java.util.Map;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * F10 统一滚动日志接缝（spec 决策 11 / 工单 10）。
 * 单一公共实现：/storage/emulated/0/Download/zq-log/Mutwindown/ 最多两份新格式卷，单份上限 10,000,000 B。
 * 仅创建时按本地分钟命名，恢复续写最新未满卷；新建前淘汰最旧受管卷。
 * 旧 mutwindown_1/2.log 不纳入轮转、不重命名或删除，其留存额外占用空间。
 * 行格式 = 毫秒时间戳 | 功能域标签 | 消息。消息最多32KiB，超长明确截断。
 * 日志失败不抛给宿主；进程内累计失败/丢弃，以1Hz后备报告并在恢复写入时附带计数。
 * 状态变化即时记录；相同状态按通道1Hz节流。
 */
public class RoadTestLog {
    private static final String DIR = "/storage/emulated/0/Download/zq-log/Mutwindown";
    private static final long MAX_BYTES = 10000000L;
    private static final int MAX_FILES = 2;
    private static final int MAX_CREATE_CONFLICTS = 32;
    private static final String HEADER =
            "# Mutwindown rolling log v1 | rotation=2 files | max_bytes=10000000 | line=timestamp | tag | params | output";

    private static final Map<String, Long> sTicks = new HashMap<String, Long>();
    private static String sGateLast;
    private static long sGateLoggedAtNs;
    private static String sSrLastPath = "";
    private static long sLogFailures;
    private static long sDiagnosticRotations;
    public static synchronized long[] ssDiagnosticCounters() {
        return new long[]{sLogFailures, sLogLockContentions, sDiagnosticRotations};
    }
    private static long sLogLockContentions;
    private static long sLogReportedFailures;
    private static String sLogLastFailure = "none";
    private static boolean sLogFallbackAttempted;
    private static long sLogFallbackAtNs;
    private static final StateObservation sPilotRaw = new StateObservation();
    private static final StateObservation sPilotNormalized = new StateObservation();
    private static final StateObservation sNnpRaw = new StateObservation();
    private static final StateObservation sNnpNormalized = new StateObservation();

    private static final class StateObservation {
        Integer value;
        String source = "unknown";
        long observedAtMs;
        long loggedAtNs;

        String snapshot(String name, boolean includeTime) {
            return " " + name + "=" + (value == null ? "unknown" : value)
                    + " " + name + "_source=" + source
                    + (includeTime ? " " + name + "_observed_at_ms="
                            + (value == null ? "unknown" : observedAtMs) : "");
        }
    }

    public static synchronized boolean ssTick(String domain) {
        long now = System.nanoTime();
        Long last = sTicks.get(domain);
        if (last != null && now - last.longValue() < 1000000000L) return false;
        sTicks.put(domain, Long.valueOf(now));
        return true;
    }

    public static synchronized void ssState(String source, int value) {
        try {
            StateObservation observation;
            String channel;
            if ("DrivingStatusHelper.updatePilotState.raw".equals(source)) {
                observation = sPilotRaw; channel = "pilot_raw";
            } else if ("DrivingStatusHelper.updatePilotState.normalized".equals(source)) {
                observation = sPilotNormalized; channel = "pilot_normalized";
            } else if ("DrivingStatusHelper.updateNnpState.raw".equals(source)) {
                observation = sNnpRaw; channel = "nnp_raw";
            } else if ("DrivingStatusHelper.updateNnpState.normalized".equals(source)) {
                observation = sNnpNormalized; channel = "nnp_normalized";
            } else {
                return;
            }
            long now = System.nanoTime();
            boolean changed = observation.value == null || observation.value.intValue() != value
                    || !source.equals(observation.source);
            observation.value = Integer.valueOf(value);
            observation.source = source;
            observation.observedAtMs = System.currentTimeMillis();
            if (!changed && now - observation.loggedAtNs < 1000000000L) return;
            observation.loggedAtNs = now;
            ssLog("state", "channel=" + channel + " source=" + source + " value=" + value
                    + " observed_at_ms=" + observation.observedAtMs
                    + " result=observation_recorded vehicle_truth=unknown" + snapshot());
        } catch (Throwable t) {
        }
    }

    private static synchronized String snapshot() {
        return snapshot(true);
    }

    private static synchronized String snapshot(boolean includeTime) {
        return " snapshot_source=RoadTestReceiver.static_cache snapshot_atomic=false vehicle_truth=unknown"
                + " state_domain=normalized state_authority=DrivingStatusHelper"
                + " normalized_enum=DrivingStatusHelper_0..4 active=2 paused=3"
                + " pilot=" + RoadTestReceiver.sPilotState + " nnp=" + RoadTestReceiver.sNnpState
                + sPilotRaw.snapshot("pilot_raw", includeTime)
                + sPilotNormalized.snapshot("pilot_normalized", includeTime)
                + sNnpRaw.snapshot("nnp_raw", includeTime)
                + sNnpNormalized.snapshot("nnp_normalized", includeTime)
                + " lcc=" + RoadTestReceiver.sLccBandOn + " nnpIcon=" + RoadTestReceiver.sNnpIconOn
                + " adas=" + RoadTestReceiver.sAdasAlwaysOn + " srlog=" + RoadTestReceiver.sSrFileLogOn
                + " naming=" + RoadTestReceiver.sNamingMode + " swap=" + RoadTestReceiver.sSwapSide;
    }

    public static synchronized void ssLog(String tag, String msg) {
        String stage = "directory_create";
        try {
            // 仅配置根允许 Android 存储别名；所有操作固定使用解析后的根。
            // 后续路径检查不等于目录句柄锁定，不能消除检查与打开之间的替换竞态。
            File dir = new File(DIR).getCanonicalFile();
            if (!dir.isDirectory() && !dir.mkdirs()) {
                logFailure(stage, null);
                return;
            }
            stage = "lock_path_check";
            File lockPath = new File(dir, ".mutwindown.lock");
            if (!dir.getCanonicalFile().equals(dir)
                    || !lockPath.getCanonicalFile().equals(lockPath.getAbsoluteFile())
                    || !dir.equals(lockPath.getCanonicalFile().getParentFile())) {
                logFailure("lock_path_redirect", null);
                return;
            }
            stage = "lock_open";
            try (RandomAccessFile lockFile = new RandomAccessFile(lockPath, "rw")) {
            stage = "lock_acquire";
            try (FileLock lock = lockFile.getChannel().tryLock()) {
            if (lock == null) {
                logFailure("lock_contention", null);
                return;
            }
            stage = "log_path_check";
            checkPath(dir, lockPath);
            stage = "log_prepare";
            byte[] header = (HEADER + "\n").getBytes(StandardCharsets.UTF_8);
            String ts = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
            int budget = (int)Math.min(32768L, MAX_BYTES - header.length);
            byte[] summary = (sLogFailures != sLogReportedFailures
                    ? " [ssLog_recovered failures=" + sLogFailures
                            + " lock_contentions=" + sLogLockContentions
                            + " last=" + sLogLastFailure + "]" : "").getBytes(StandardCharsets.UTF_8);
            byte[] line = boundedLine(ts, tag, msg, budget - summary.length);
            if (summary.length != 0) {
                // 为摘要预留预算，替换行尾换行，确保截断消息不会丢掉诊断。
                byte[] recovered = new byte[line.length + summary.length];
                System.arraycopy(line, 0, recovered, 0, line.length - 1);
                System.arraycopy(summary, 0, recovered, line.length - 1, summary.length);
                recovered[recovered.length - 1] = '\n';
                line = recovered;
            }
            stage = "log_rotate";
            File[] files = dir.listFiles();
            if (files == null) throw new java.io.IOException("list_failed");
            int count = 0;
            for (File file : files) {
                if (!owned(dir, file)) continue;
                if (file.length() > MAX_BYTES) {
                    deleteManaged(dir, file);
                } else {
                    files[count++] = file;
                }
            }
            // 原地手工排序，不引入匿名 Comparator 生成类。
            for (int i = 0; i < count; i++) {
                int oldest = i;
                for (int j = i + 1; j < count; j++) {
                    if (compareVolumes(files[j], files[oldest]) < 0) oldest = j;
                }
                File swap = files[i];
                files[i] = files[oldest];
                files[oldest] = swap;
            }
            int first = 0;
            while (count - first > MAX_FILES) deleteManaged(dir, files[first++]);
            File cur = null;
            for (int i = count - 1; i >= first; i--) {
                long size = files[i].length();
                if (size + line.length + (size == 0L ? header.length : 0L) <= MAX_BYTES) {
                    cur = files[i];
                    break;
                }
            }
            if (cur == null) {
                // 淘汰必须成功后才能创建，旧固定文件永远不属于 owned 白名单。
                while (count - first >= MAX_FILES) deleteManaged(dir, files[first++]);
                int conflicts = 0;
                while (true) {
                    String createdAt = new SimpleDateFormat("yyyyMMdd-HHmm", Locale.US).format(new Date());
                    String suffix = conflicts == 0 ? "" : "-" + String.format(Locale.US, "%02d", conflicts);
                    cur = new File(dir, "mutwindown-" + createdAt + suffix + ".log");
                    checkPath(dir, cur);
                    if (cur.createNewFile()) { sDiagnosticRotations++; break; }
                    if (++conflicts >= MAX_CREATE_CONFLICTS)
                        throw new java.io.IOException("create_conflict_limit conflicts=" + conflicts);
                }
            }
            stage = "log_write";
            checkPath(dir, cur);
            if (!owned(dir, cur)) throw new java.io.IOException("unmanaged_append_rejected");
            boolean empty = cur.length() == 0L;
            try (FileOutputStream w = new FileOutputStream(cur, true)) {
                if (empty) w.write(header);
                w.write(line);
            }
            stage = "lock_release";
            }
            stage = "lock_close";
            }
            sLogReportedFailures = sLogFailures;
        } catch (Throwable t) {
            logFailure(t instanceof java.nio.channels.OverlappingFileLockException
                    ? "lock_contention" : stage, t);
        }
    }

    private static void checkPath(File dir, File file) throws java.io.IOException {
        File canonical = file.getCanonicalFile();
        if (!dir.getCanonicalFile().equals(dir)
                || !canonical.equals(file.getAbsoluteFile())
                || !dir.equals(canonical.getParentFile()))
            throw new java.io.IOException("log_path_redirect");
    }

    private static boolean owned(File dir, File file) throws java.io.IOException {
        if (!file.getName().matches("mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]+))?\\.log"))
            return false;
        checkPath(dir, file);
        return file.isFile();
    }

    private static int compareVolumes(File a, File b) {
        int c = Long.compare(a.lastModified(), b.lastModified());
        return c == 0 ? a.getName().compareTo(b.getName()) : c;
    }

    private static void deleteManaged(File dir, File file) throws java.io.IOException {
        checkPath(dir, file);
        if (!owned(dir, file)) throw new java.io.IOException("unmanaged_delete_rejected");
        if (!file.delete()) throw new java.io.IOException("managed_delete_failed");
    }

    private static void logFailure(String reason, Throwable error) {
        sLogFailures++;
        if ("lock_contention".equals(reason)) sLogLockContentions++;
        sLogLastFailure = reason;
        try {
            long now = System.nanoTime();
            if (sLogFallbackAttempted && now - sLogFallbackAtNs < 1000000000L) return;
            sLogFallbackAttempted = true;
            sLogFallbackAtNs = now;
            String ts = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US).format(new Date());
            // 后备链只调用 Android 日志；即使后备失败，也绝不回调 ssLog。
            android.util.Log.w("RoadTestLog", ts + " | ssLog | reason=" + reason
                    + " failures=" + sLogFailures + " lock_contentions=" + sLogLockContentions
                    + " error=" + (error == null ? "none" : error.getClass().getName()));
        } catch (Throwable ignored) {
        }
    }

    static byte[] boundedLine(String ts, String tag, String msg, int budget) {
        String safeTag = tag == null ? "unknown" : tag;
        String safeMsg = msg == null ? "unknown" : msg;
        // Bound the copy before UTF-8 encoding. Do not allocate a second full input.
        boolean cut = safeTag.length() > 128 || safeMsg.length() > budget;
        safeTag = safeTag.substring(0, Math.min(128, safeTag.length()));
        safeMsg = safeMsg.substring(0, Math.min(budget, safeMsg.length()));
        String prefix = ts + " | " + safeTag.replace('\n', ' ').replace('\r', ' ') + " | ";
        String suffix = " [truncated]\n";
        String text = prefix + safeMsg.replace('\n', ' ').replace('\r', ' ');
        byte[] bytes = (text + (cut ? suffix : "\n")).getBytes(StandardCharsets.UTF_8);
        if (bytes.length <= budget) return bytes;
        int available = budget - suffix.getBytes(StandardCharsets.UTF_8).length;
        int end = Math.max(0, available);
        // Do not split an encoded code point.
        while (end > 0 && (bytes[end] & 0xc0) == 0x80) end--;
        byte[] tail = suffix.getBytes(StandardCharsets.UTF_8);
        byte[] result = new byte[end + tail.length];
        System.arraycopy(bytes, 0, result, 0, end);
        System.arraycopy(tail, 0, result, end, tail.length);
        return result;
    }

    public static void ssLogSwitch(String name, boolean v) {
        ssLog("switch", "key=" + name + " requested=" + v + " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown" + snapshot());
    }

    public static void ssLogSwitchInt(String name, int v) {
        ssLog("switch", "key=" + name + " requested=" + v + " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown" + snapshot());
    }

    public static void ssLogBroadcast(String cmd) {
        ssLog("bc", "cmd=" + (cmd == null ? "unknown" : cmd)
                + " source=RoadTestReceiver.onReceive phase=received result=pending" + snapshot());
    }

    public static void ssLogBroadcastResult(String cmd) {
        boolean known = "swap".equals(cmd) || "adas_off".equals(cmd) || "adas_on".equals(cmd)
                || "lcc_off".equals(cmd) || "lcc_on".equals(cmd) || "srlog_off".equals(cmd)
                || "srlog_on".equals(cmd) || "naming_next".equals(cmd);
        ssLog("bc", "cmd=" + (cmd == null ? "unknown" : cmd)
                + " source=RoadTestReceiver.onReceive phase=return_reached result="
                + (cmd == null ? "ignored_missing_command" : known ? "handler_returned" : "ignored_unknown_command")
                + " effect_applied=unknown rendered=unknown" + snapshot());
    }

    public static void ssLogSwap(boolean side) {
        ssLog("swap", "side=" + side + " source=ssApplySwap action=hozon.intent.action.setBounds level=3 result=sendBroadcast_returned bounds_applied=unknown" + snapshot());
    }

    public static void ssLogNaming(int mode) {
        ssLog("naming", "mode=" + mode + " name=" + RoadTestReceiver.ssModeName(mode)
                + " source=ssNextNamingMode result=ssRefresh_returned rendered=unknown" + snapshot());
    }

    public static void ssLogIcons(boolean on) {
        ssLog("icons", "requested_adas=" + on + " hide7types_requested=" + !on
                + " phase=refresh_returned visible_actual=unknown consumer=unknown" + snapshot());
    }

    /** 状态或输出变化即时记录；时间刷新不算变化，相同状态按单调时钟1Hz采样。 */
    public static synchronized void ssLogGate(String out) {
        if (out == null) {
            return;
        }
        try {
            String observed = out + snapshot(false);
            boolean chg = !observed.equals(sGateLast);
            long now = System.nanoTime();
            if (!chg && now - sGateLoggedAtNs < 1000000000L) return;
            sGateLast = observed;
            sGateLoggedAtNs = now;
            int nnp = RoadTestReceiver.sNnpState;
            int pilot = RoadTestReceiver.sPilotState;
            boolean lcc = RoadTestReceiver.sLccBandOn;
            boolean icon = RoadTestReceiver.sNnpIconOn;
            String rule;
            if (nnp == 2) {
                rule = "r1";
            } else if (pilot == 2 && lcc) {
                rule = "r2";
            } else if (nnp == 3 && icon) {
                rule = "r3";
            } else if (pilot == 3 && lcc && icon) {
                rule = "r4";
            } else {
                rule = "none";
            }
            ssLog("gate", "pilot=" + pilot + " lcc=" + lcc + " nnp=" + nnp + " nnpIcon=" + icon
                    + " -> " + rule + " override=" + out + " phase=pre_send consumer=unknown" + snapshot());
        } catch (Throwable t) {
        }
    }

    /** Volume changes are events; unchanged volume size uses monotonic 1Hz sampling. */
    public static void ssLogSR(String path, long bytes) {
        if (path == null) {
            return;
        }
        try {
            if (!path.equals(sSrLastPath)) {
                sSrLastPath = path;
                ssLog("srfile", "volume path=" + path + " bytes=" + bytes);
                return;
            }
            if (ssTick("srfile")) {
                ssLog("srfile", "path=" + path + " bytes=" + bytes
                        + " gate=" + RoadTestReceiver.sSrFileLogOn);
            }
        } catch (Throwable t) {
        }
    }
}
