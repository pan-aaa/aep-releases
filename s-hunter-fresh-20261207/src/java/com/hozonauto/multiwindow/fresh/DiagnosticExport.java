package com.hozonauto.multiwindow.fresh;

import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.SystemClock;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.view.View;
import android.widget.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONObject;

final class DiagnosticExport implements View.OnClickListener, Runnable, DialogInterface.OnDismissListener {
    private static final String[] TOPICS = {"全部功能", "SR 辅助驾驶", "红绿灯与读秒", "音乐与歌词"};
    private static final String[] TIME = {"最近 30 分钟", "最近 2 小时", "全部保留记录"};
    private static final String PATH = "Download/哪吒桌面诊断";
    private static final AtomicBoolean occupied = new AtomicBoolean();
    private final Context context;
    private final AlertDialog window;
    private final RadioGroup topic, range;
    private final CheckBox removable;
    private final Button detail, submit, browse;
    private final TextView message;
    private Thread task;
    private String attached, saved;

    DiagnosticExport(Context host) {
        context = host;
        LinearLayout form = new LinearLayout(host);
        form.setOrientation(LinearLayout.VERTICAL);
        form.setPadding(28, 8, 28, 16);
        topic = choices(form, TOPICS);
        range = choices(form, TIME);
        removable = new CheckBox(host);
        form.addView(removable);
        detail = control(form, "深度诊断");
        message = new TextView(host);
        message.setText("默认保存到本机下载目录。普通模式持续记录关键状态与结果；深度30分钟增采细节，可提前停止，进程重启恢复普通。两模式均受采样和容量限制，不改变环境采集。功能日志最多回溯24小时，容量轮转可能提前淘汰。");
        form.addView(message);
        submit = control(form, "开始导出");
        browse = control(form, "打开目录");
        browse.setVisibility(View.GONE);
        ScrollView scroll = new ScrollView(host);
        scroll.addView(form);
        window = new AlertDialog.Builder(host).setTitle("导出诊断").setView(scroll).setNegativeButton("关闭", null).create();
        window.setOnDismissListener(this);
    }

    private RadioGroup choices(LinearLayout parent, String[] names) {
        RadioGroup row = new RadioGroup(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        for (String name : names) {
            RadioButton button = new RadioButton(context);
            button.setText(name);
            button.setId(View.generateViewId());
            row.addView(button, new RadioGroup.LayoutParams(0, -2, 1));
        }
        row.check(row.getChildAt(0).getId());
        parent.addView(row);
        return row;
    }

    private Button control(LinearLayout form, String label) {
        Button item = new Button(context);
        item.setText(label);
        item.setOnClickListener(this);
        form.addView(item);
        return item;
    }

    void show() { window.show(); run(); }

    public void onDismiss(DialogInterface ignored) {
        message.removeCallbacks(this);
        if (task != null) task.interrupt();
    }

    public void run() {
        message.removeCallbacks(this);
        if (!window.isShowing()) return;
        long left = (Diagnostic.remaining() + 999) / 1000;
        detail.setText(left == 0 ? "开启深度诊断 · 30 分钟" : String.format(Locale.ROOT, "停止深度诊断 · %02d:%02d", left / 60, left % 60));
        if (task == null) {
            attached = null;
            try {
                StorageManager manager = context.getSystemService(StorageManager.class);
                for (StorageVolume volume : manager.getStorageVolumes()) {
                    if (!volume.isPrimary() && volume.isRemovable() && Environment.MEDIA_MOUNTED.equals(volume.getState())
                            && volume.getUuid() != null) { attached = volume.getUuid(); break; }
                }
            } catch (RuntimeException unavailable) { attached = null; }
            removable.setText(attached == null ? "U 盘未连接，取消勾选可保存到本机" : "保存到 U 盘（不勾选则保存到本机）");
            removable.setEnabled(attached != null || removable.isChecked());
            submit.setEnabled(attached != null || !removable.isChecked());
        }
        message.postDelayed(this, 1000);
    }

    private void editing(boolean enabled) {
        for (RadioGroup row : new RadioGroup[]{topic, range}) {
            for (int index = 0; index < row.getChildCount(); index++) row.getChildAt(index).setEnabled(enabled);
        }
        removable.setEnabled(enabled);
    }

    public void onClick(View view) {
        if (view == detail) { Diagnostic.detail(Diagnostic.remaining() == 0); run(); return; }
        if (view == browse) {
            Uri directory = DocumentsContract.buildDocumentUri("com.android.externalstorage.documents", saved + ":" + PATH);
            try { context.startActivity(new Intent(Intent.ACTION_VIEW).setDataAndType(directory, DocumentsContract.Document.MIME_TYPE_DIR)); }
            catch (RuntimeException missing) { Toast.makeText(context, "请在文件管理器中查看保存目录", Toast.LENGTH_LONG).show(); }
            return;
        }
        if (task != null) { task.interrupt(); return; }
        final String destination = removable.isChecked() ? attached : "primary";
        if (destination == null) { run(); return; }
        if (!occupied.compareAndSet(false, true)) { message.setText("请等待当前导出结束"); return; }
        final int selection = topic.indexOfChild(topic.findViewById(topic.getCheckedRadioButtonId()));
        final int interval = range.indexOfChild(range.findViewById(range.getCheckedRadioButtonId()));
        final long request = SystemClock.elapsedRealtimeNanos();
        editing(false);
        browse.setVisibility(View.GONE);
        message.setText("正在整理记录并写入 ZIP，请保持设备连接");
        submit.setText("取消导出");
        task = new Thread(new Runnable() {
            public void run() {
                Diagnostic.transfer(Diagnostic.Event.export_start, Diagnostic.Result.requested, Diagnostic.Reason.none, request);
                try {
                    String result = deliver(destination, selection, interval, request);
                    Diagnostic.transfer(Diagnostic.Event.export_end, Diagnostic.Result.saved, Diagnostic.Reason.none, request);
                    complete(destination, result);
                } catch (Exception failure) {
                    boolean cancelled = failure instanceof InterruptedIOException || failure instanceof InterruptedException || Thread.currentThread().isInterrupted();
                    Diagnostic.transfer(Diagnostic.Event.export_end, cancelled ? Diagnostic.Result.skipped : Diagnostic.Result.failed,
                            cancelled ? Diagnostic.Reason.superseded : Diagnostic.Reason.storage_failure, request);
                    complete(null, cancelled ? "已取消，原记录保留" : "导出或回读校验失败。请检查空间、权限和 U 盘连接后重试，也可改选本机。");
                } finally { occupied.set(false); }
            }
        }, "s-diagnostic-export");
        task.start();
    }

    private void complete(final String disk, final String text) {
        message.post(new Runnable() {
            public void run() {
                task = null;
                if (!window.isShowing()) return;
                saved = disk;
                message.setText(text);
                submit.setText(disk == null ? "重新导出" : "再次导出");
                browse.setVisibility(disk == null ? View.GONE : View.VISIBLE);
                editing(true);
                DiagnosticExport.this.run();
            }
        });
    }

    private static void check() throws InterruptedIOException {
        if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException();
    }

    private String deliver(String disk, int selection, int interval, long request) throws Exception {
        Diagnostic.flushPending();
        boolean driveFlushed = selection != 0 && selection != 1 || DriveStore.flush();
        if (!driveFlushed) throw new IOException("drive_flush_timeout");
        boolean local = "primary".equals(disk);
        String filename = "S-100-" + new java.text.SimpleDateFormat("yyyyMMdd-HHmmss-SSS", Locale.US).format(new java.util.Date()) + ".zip";
        ContentResolver provider = context.getContentResolver();
        Uri row = null;
        File partial = null;
        boolean published = false;
        try {
            if (Build.VERSION.SDK_INT < 29) {
                File root = local ? Environment.getExternalStorageDirectory() : new File("/storage", disk);
                File folder = new File(root, PATH);
                if (!root.isDirectory() || (!folder.isDirectory() && !folder.mkdirs())) throw new IOException();
                partial = File.createTempFile(".diag", ".part", folder);
            } else {
                String volume = local ? MediaStore.VOLUME_EXTERNAL_PRIMARY : disk.toLowerCase(Locale.US);
                if (!MediaStore.getExternalVolumeNames(context).contains(volume)) throw new IOException();
                ContentValues metadata = new ContentValues();
                metadata.put(MediaStore.Downloads.IS_PENDING, 1);
                metadata.put(MediaStore.Downloads.MIME_TYPE, "application/zip");
                metadata.put(MediaStore.Downloads.DISPLAY_NAME, filename);
                metadata.put(MediaStore.Downloads.RELATIVE_PATH, PATH + "/");
                row = provider.insert(MediaStore.Downloads.getContentUri(volume), metadata);
                if (row == null) throw new IOException();
            }
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            try (OutputStream output = partial != null ? new FileOutputStream(partial) : provider.openOutputStream(row)) {
                if (output == null) throw new IOException();
                File[] inputs = Diagnostic.beginExport();
                try {
                    assemble(inputs, new java.security.DigestOutputStream(output, digest), selection,
                            interval, request, System.currentTimeMillis(), Diagnostic.buildIdentity(), Diagnostic.health());
                } finally { Diagnostic.endExport(); }
            }
            message.post(new Runnable() { public void run() { message.setText("正在校验诊断包"); }});
            long length;
            try (InputStream input = partial != null ? new FileInputStream(partial) : provider.openInputStream(row)) {
                length = verify(input, digest.digest());
            }
            check();
            if (partial != null) {
                File finished = new File(partial.getParentFile(), filename);
                if (finished.exists() || !partial.renameTo(finished)) throw new IOException();
            } else {
                ContentValues update = new ContentValues();
                update.put(MediaStore.Downloads.IS_PENDING, 0);
                if (provider.update(row, update, null, null) != 1) throw new IOException();
            }
            published = true;
            return "已校验 · " + length + " 字节\n" + (local ? "本机" : "U 盘") + " / " + PATH + "/" + filename;
        } finally {
            if (!published && row != null) provider.delete(row, null, null);
            if (!published && partial != null && partial.exists() && !partial.delete()) throw new IOException();
        }
    }

    static long verify(InputStream input, byte[] expected) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        long length = 0;
        byte[] block = new byte[16384];
        int read;
        while ((read = input.read(block)) >= 0) {
            check();
            digest.update(block, 0, read);
            length += read;
        }
        if (length == 0 || !MessageDigest.isEqual(expected, digest.digest())) throw new IOException();
        return length;
    }

    private static int classify(JSONObject frame) {
        if (frame.optString("event").startsWith("lamp_")) return 2;
        if (frame.optString("feature").equals("diagnostic")) return 0;
        return frame.optString("module").startsWith("sr_") ? 1 : 3;
    }

    static void assemble(File[] sources, OutputStream stream, int selected, int period, long request,
                         long now, String build, String health) throws Exception {
        long cutoff = now - new long[]{1800000L, 7200000L, 86400000L}[period];
        String[] labels = {"完整性", "SR与采集", "红绿灯与读秒", "音乐与歌词", "设置", "异常", "旧版无日期"};
        int damaged = 0;
        long repeated = 0, limited = 0, oversized = 0, outputFailed = 0, fileDropped = 0, fileFailed = 0;
        StringBuilder entries = new StringBuilder();
        int currentFiles = 0, legacyFiles = 0;
        for (File source : sources) {
            if (source.getParentFile().getName().equals("s-feature-diag")) legacyFiles++; else currentFiles++;
        }
        entries.append("保留源目录 desktop-diagnostic：").append(currentFiles).append(" 文件；兼容 s-feature-diag：")
                .append(legacyFiles).append(" 文件；合计 ").append(sources.length)
                .append("。正常保留合计最多10文件（含活动文件）、每文件2MiB、24小时淘汰；导出期间延后淘汰，后续常规写入收敛。普通与深度共用同一池；仅新目录写入，不迁移或改写旧行。\n");
        try (ZipOutputStream zip = new ZipOutputStream(new BufferedOutputStream(stream))) {
            for (int part = 0; part < labels.length; part++) {
                if (part >= 1 && part <= 3 && selected != 0 && part != selected || part == 6 && period != 2) continue;
                String entry = labels[part] + ".jsonl";
                zip.putNextEntry(new ZipEntry(entry));
                int rows = 0;
                for (int index = sources.length - 1; index >= 0; index--) {
                    File file = sources[index];
                    if (file.lastModified() < cutoff - 2000) continue;
                    try (BufferedReader input = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8))) {
                        String line;
                        while ((line = input.readLine()) != null) {
                            check();
                            JSONObject frame;
                            try { frame = new JSONObject(line); }
                            catch (org.json.JSONException malformed) { if (part == 0) damaged++; continue; }
                            long timestamp = frame.optLong("wall_ms", -1);
                            if (timestamp < 0 ? part != 6 : part == 6 || timestamp < cutoff || timestamp > now) continue;
                            int category = classify(frame);
                            if (selected != 0 && category != 0 && selected != category) continue;
                            String event = frame.optString("event");
                            if (part <= 3 && part != category) continue;
                            if (part == 4 && !event.startsWith("preference_") && !event.equals("lamp_setting") && !event.equals("sr_option")) continue;
                            if (part == 5 && !frame.optString("result").equals("failed") && !event.equals("drop_summary")) continue;
                            if (part <= 3 && event.equals("drop_summary")) {
                                repeated += frame.optLong("repeated", 0); limited += frame.optLong("limited", 0);
                                oversized += frame.optLong("oversized", 0); outputFailed += frame.optLong("output_failed", 0);
                                fileDropped += frame.optLong("file_dropped", 0); fileFailed += frame.optLong("file_failed", 0);
                            }
                            zip.write(line.getBytes(StandardCharsets.UTF_8)); zip.write(10); rows++;
                        }
                    }
                }
                entries.append(entry).append("  ").append(rows).append(" 条\n");
            }
            if (selected == 0 || selected == 1) {
                String driveCaptureHealth = DriveObservation.healthSnapshot();
                zip.putNextEntry(new ZipEntry("DRIVE.jsonl"));
                long driveSince = period == 2 ? 0 : cutoff;
                long[] drive = DriveStore.export(zip, driveSince, now);
                entries.append("DRIVE.jsonl  ").append(drive[2]).append(" 帧；物理行 ").append(drive[0])
                        .append("；复原帧 ").append(drive[1]).append("；时段排除 ").append(drive[3])
                        .append("；损坏 ").append(drive[4]).append("；起点 ").append(driveSince).append('\n')
                        .append("独立原始池4×128MiB，最长时段覆盖仍保留四卷，不受普通24h限制；逐帧独立压缩，无包外引用，导出不清卷。\n")
                        .append("原始池 ").append(DriveStore.exportHealth()).append("\n资格/采样 ").append(driveCaptureHealth).append('\n');
            }
            put(zip, "版本.txt", "S 猎装 EP41 1.0.0\n" + build);
            put(zip, "清单.txt", entries + "版本.txt\n诊断摘要.txt\n清单.txt\n");
            put(zip, "诊断摘要.txt", "S 猎装 EP41 1.0.0  " + build + "\n请求 " + request + "\n" + TOPICS[selected] + " · " + TIME[period]
                    + "\n时间(ms) " + cutoff + " 至 " + now + "\n" + entries + "损坏行 " + damaged + "\n" + health
                    + "\n所选保留记录中的历史汇总：重复 " + repeated + "，限流 " + limited + "，超长拒绝 " + oversized
                    + "，logcat失败 " + outputFailed + "，文件队列丢弃 " + fileDropped + "，文件写失败 " + fileFailed
                    + "\n历史汇总可能跨筛选边界；未汇总余量为0不代表历史无抑制。已轮转、未产生或未进入记录器的事件不可恢复。"
                    + "\n普通保留关键生命周期、终态、失败和状态变化；深度30分钟增采频率并减少重复抑制，可提前停止，进程重启回普通。不是全量无损抓取。"
                    + "\n本地单文件2MiB、目标最多10文件、功能日志按行筛选最近24小时，容量可能先淘汰。logcat用于实时系统关联，本地JSONL按build/session/seq保留同一事件。"
                    + "\n设置和异常可与分类重叠。零条仅表示没有保留记录。旧版无日期记录仅在全部时段列出。绘制记录不代表屏幕实测。");
        }
    }

    private static void put(ZipOutputStream zip, String title, String text) throws IOException {
        zip.putNextEntry(new ZipEntry(title));
        zip.write(text.getBytes(StandardCharsets.UTF_8));
    }
}
