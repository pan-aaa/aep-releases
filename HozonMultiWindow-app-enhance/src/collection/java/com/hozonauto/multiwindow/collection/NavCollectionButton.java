package com.hozonauto.multiwindow.collection;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.ContentValues;
import android.os.Environment;
import android.os.storage.StorageVolume;
import android.provider.MediaStore;
import android.net.Uri;
import android.widget.Button;
import android.widget.Spinner;
import java.io.*;
import java.security.MessageDigest;
import com.hozonauto.multiwindow.roadtest.RoadTestLog.Archive;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import com.hozonauto.multiwindow.roadtest.RoadTestLog;
import com.hozonauto.multiwindow.roadtest.TrafficPanel;
import java.lang.ref.WeakReference;

/** A visible, measured entry in the existing fault-card button row. Hidden when no safe slot fits. */
public final class NavCollectionButton extends TextView implements Runnable, View.OnClickListener,
        View.OnLongClickListener {
    private static WeakReference<NavCollectionButton> bound = new WeakReference<NavCollectionButton>(null);
    private final FrameLayout container;
    private boolean running;
    private AlertDialog previewDialog;
    private AlertDialog settingsDialog;
    private Switch collection;
    private static final java.util.concurrent.ThreadPoolExecutor SAVES = new java.util.concurrent.ThreadPoolExecutor(
            0, 1, 30, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.ArrayBlockingQueue<Runnable>(16));

    private NavCollectionButton(Activity activity, FrameLayout parent) {
        super(activity);
        container = parent;
        setTextSize(TypedValue.COMPLEX_UNIT_PX, 18);
        setGravity(Gravity.CENTER);
        setIncludeFontPadding(false);
        setPadding(2, 0, 2, 0);
        setBackgroundColor(Color.TRANSPARENT);
        setMaxLines(2);
        setOnClickListener(this);
        setOnLongClickListener(this);
        setVisibility(INVISIBLE);
        FrameLayout.LayoutParams layout = new FrameLayout.LayoutParams(64, 50);
        layout.leftMargin = 510; layout.topMargin = 560;
        setLayoutParams(layout);
    }

    public static void bind(Activity activity, FrameLayout parent) {
        try {
            NavCollector.initialize(activity);
            NavCollectionButton old = bound.get();
            if (old != null && old.container == parent) return;
            if (old != null) old.remove();
            if (parent == null) return;
            NavCollectionButton button = new NavCollectionButton(activity, parent);
            bound = new WeakReference<NavCollectionButton>(button);
            parent.addView(button);
        } catch (Throwable failure) { try { com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(android.util.Log.WARN, "nav", "NavCollection", "button_bind_failed", failure); } catch (Throwable ignored) { } }
    }

    public static void detach(Activity activity) {
        try {
            NavCollectionButton button = bound.get();
            if (button != null && button.getContext() == activity) {
                button.remove(); bound.clear();
            }
        } catch (Throwable failure) { try { com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(android.util.Log.WARN, "nav", "NavCollection", "button_detach_failed", failure); } catch (Throwable ignored) { } }
    }

    private void remove() {
        NavCollector.entryAvailable(false);
        running = false; removeCallbacks(this);
        if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
        setOnClickListener(null); setOnLongClickListener(null);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow(); running = true; post(this);
    }

    @Override protected void onDetachedFromWindow() {
        if (settingsDialog != null) settingsDialog.dismiss();
        if (previewDialog != null) {
            try { previewDialog.dismiss(); } catch (RuntimeException ignored) { }
            previewDialog = null;
        }
        NavCollector.entryAvailable(false);
        running = false; removeCallbacks(this); super.onDetachedFromWindow();
    }

    public void run() {
        if (!running) return;
        try {
            String[] state = NavCollector.status();
            setText("设置");
            setContentDescription("SR 设置，红绿灯与环境采集，仅驻车操作");
            if (collection != null) {
                collection.setChecked(NavCollector.collectionRequested());
                collection.setText("环境采集 · " + state[3] + " · " + state[0] + "\n" + state[1]);
            }
            setTextColor("异常".equals(state[0]) || "已暂停".equals(state[0]) ? 0xffffad66 : ("采集中".equals(state[0]) ? 0xff7fe0b0 : 0xff90bde6));
            boolean fits = locate(false);
            NavCollector.entryAvailable(fits);
            boolean visible = fits && locate(true);
            setVisibility(visible ? VISIBLE : INVISIBLE);
            setEnabled(visible);
        } catch (Throwable failure) {
            NavCollector.entryAvailable(false); setVisibility(INVISIBLE); setEnabled(false);
        }
        if (running) postDelayed(this, 1000);
    }

    private boolean locate(boolean visibleRequired) {
        if (container.getVisibility() != VISIBLE || (visibleRequired && !container.isShown()) || getPaint().measureText("进行中") > 60
                || (getPaint().getFontMetrics().bottom - getPaint().getFontMetrics().top) * 2 > 50) return false;
        int[][] slots = {{510, 560}, {12, 560}, {510, 500}, {12, 500}};
        int[] origin = new int[2]; container.getLocationOnScreen(origin);
        Rect visible = new Rect();
        if (visibleRequired && !container.getGlobalVisibleRect(visible)) return false;
        for (int[] slot : slots) {
            Rect area = new Rect(origin[0] + slot[0], origin[1] + slot[1], origin[0] + slot[0] + 64, origin[1] + slot[1] + 50);
            if (slot[0] + 64 > container.getWidth() || slot[1] + 50 > container.getHeight()
                    || (visibleRequired && !visible.contains(area))) continue;
            if (overlaps(container, area, visibleRequired)) continue;
            boolean covered = false;
            View child = container;
            for (ViewParent p = child.getParent(); visibleRequired && p instanceof ViewGroup; p = child.getParent()) {
                ViewGroup group = (ViewGroup) p;
                // Later siblings are drawn above this branch in the stock hierarchy.
                for (int i = group.indexOfChild(child) + 1; i < group.getChildCount(); i++) {
                    if (overlaps(group.getChildAt(i), area, true)) { covered = true; break; }
                }
                if (covered) break;
                child = group;
            }
            if (covered) continue;
            FrameLayout.LayoutParams layout = (FrameLayout.LayoutParams) getLayoutParams();
            if (layout.leftMargin != slot[0] || layout.topMargin != slot[1]) {
                layout.leftMargin = slot[0]; layout.topMargin = slot[1]; setLayoutParams(layout);
            }
            return true;
        }
        return false;
    }

    private boolean overlaps(View view, Rect area, boolean visibleRequired) {
        if (view == this || view.getVisibility() != VISIBLE) return false;
        Rect rect = new Rect();
        if (visibleRequired) {
            if (!view.getGlobalVisibleRect(rect)) return false;
        } else {
            int[] position = new int[2]; view.getLocationOnScreen(position);
            rect.set(position[0], position[1], position[0] + view.getWidth(), position[1] + view.getHeight());
        }
        if (!Rect.intersects(area, rect)) return false;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            if (view != container && (view.isClickable() || view.isLongClickable())) return true;
            for (int i = 0; i < group.getChildCount(); i++) if (overlaps(group.getChildAt(i), area, visibleRequired)) return true;
            // Empty transparent layout/scroll wrappers contain no painted safety information.
            return view.isClickable() && !(view instanceof FrameLayout) && group.getChildCount() == 0;
        }
        return view.getClass() != View.class || view.getBackground() != null || view.isClickable()
            || view.getContentDescription() != null;
    }

    public void onClick(View view) {
        if (!locate(true) || settingsDialog != null) return;
        Activity host = (Activity) getContext();
        if (host.isFinishing() || host.isDestroyed()) return;
        SharedPreferences store = TrafficPanel.settings(host);
        ScrollView scroll = new ScrollView(host);
        LinearLayout panel = new LinearLayout(host);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setPadding(32, 8, 32, 8);
        scroll.addView(panel);
        RadioGroup choices = new RadioGroup(host);
        String[] modes = {"地图优先", "原车优先", "仅地图", "仅原车"};
        for (String name : modes) {
            RadioButton item = new RadioButton(host);
            item.setId(View.generateViewId());
            item.setText(name);
            choices.addView(item);
        }
        int mode = store.getInt("mode", 0);
        choices.check(choices.getChildAt(mode >= 0 && mode < 4 ? mode : 0).getId());
        choices.setOnCheckedChangeListener((group, id) -> {
            int selected = group.indexOfChild(group.findViewById(id));
            if (selected >= 0) save(store.edit().putInt("mode", selected), "mode=" + selected);
        });
        panel.addView(choices);
        Switch countdown = new Switch(host);
        countdown.setText("显示读秒");
        countdown.setChecked(store.getBoolean("seconds", true));
        countdown.setOnClickListener(button -> save(store.edit().putBoolean("seconds", countdown.isChecked()),
                "seconds=" + countdown.isChecked()));
        addSwitchRow(panel, countdown);
        Switch lcc = new Switch(host);
        lcc.setText("LCC 可切换 NNP（仅换标）");
        lcc.setChecked(com.hozonauto.multiwindow.roadtest.SrNamingMode.enabled());
        lcc.setOnClickListener(button -> com.hozonauto.multiwindow.roadtest.SrNamingMode.setEnabled(host, lcc.isChecked()));
        addSwitchRow(panel, lcc);
        collection = new Switch(host);
        collection.setOnClickListener(button -> {
            NavCollector.toggle();
            TrafficPanel.record("collection requested=" + NavCollector.collectionRequested());
            removeCallbacks(this);
            run();
        });
        addSwitchRow(panel, collection);
        TextView preview = new TextView(host);
        preview.setText("驻车后长按查看轨迹预览");
        preview.setPadding(0, 20, 0, 20);
        preview.setOnLongClickListener(this);
        panel.addView(preview);
        removeCallbacks(this);
        run();
        TrafficPanel.record("open mode=" + mode + " seconds=" + countdown.isChecked() + " collection=" + collection.isChecked());
        settingsDialog = new AlertDialog.Builder(host).setTitle("SR 设置 · 红绿灯来源")
                .setView(scroll).setPositiveButton("关闭", null)
                .setNeutralButton("导出诊断", (dialog, which) -> exportReport()).create();
        settingsDialog.setOnDismissListener(dialog -> { settingsDialog = null; collection = null; });
        try { settingsDialog.show(); }
        catch (RuntimeException failure) { settingsDialog = null; collection = null; TrafficPanel.record("settings_failed"); }
    }

    private static void addSwitchRow(LinearLayout panel, Switch control) {
        float density = panel.getResources().getDisplayMetrics().density;
        int margin = Math.round(4 * density);
        control.setMinimumHeight(Math.max(control.getMinimumHeight(), Math.round(48 * density)));
        LinearLayout.LayoutParams row = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        row.setMargins(0, margin, 0, margin);
        panel.addView(control, row);
    }

    private void save(SharedPreferences.Editor editor, String value) {
        long request = android.os.SystemClock.elapsedRealtimeNanos();
        TrafficPanel.record("request=" + request + " change=" + value);
        try {
            SAVES.execute(() -> {
                boolean saved;
                try { saved = editor.commit(); }
                catch (RuntimeException failure) { saved = false; }
                TrafficPanel.record("request=" + request + " saved=" + saved);
                if (!saved) post(() -> Toast.makeText(getContext(), "红绿灯偏好保存失败", Toast.LENGTH_SHORT).show());
            });
        } catch (java.util.concurrent.RejectedExecutionException busy) {
            TrafficPanel.record("request=" + request + " rejected=busy");
            Toast.makeText(getContext(), "保存繁忙，请重新选择", Toast.LENGTH_SHORT).show();
        }
    }

    private void exportReport() {
        try { new ExportSheet((Activity) getContext()).show(); }
        catch (RuntimeException failure) { TrafficPanel.record("export_panel_failed"); }
    }

    private static final class ExportSheet {
        private static final String DIRECTORY = "Download/哪吒桌面诊断/";
        private static final java.util.concurrent.atomic.AtomicBoolean writing = new java.util.concurrent.atomic.AtomicBoolean();
        private final Activity host;
        private final LinearLayout body;
        private final Spinner scope, period;
        private final RadioButton local, usb;
        private final Button action, depth, open;
        private final TextView status;
        private AlertDialog dialog;
        private volatile Thread worker;
        private String volume, savedVolume;

        ExportSheet(Activity activity) {
            host = activity;
            RoadTestLog.ssInitializeIdentity(activity);
            body = new LinearLayout(host);
            body.setOrientation(LinearLayout.VERTICAL);
            body.setPadding(32, 12, 32, 12);
            scope = options("诊断范围", "全部功能", "SR 辅助驾驶", "红绿灯与读秒", "音乐与歌词");
            period = options("保留时间", "最近 30 分钟", "最近 2 小时", "全部保留记录");
            RadioGroup storage = new RadioGroup(host);
            storage.setOrientation(LinearLayout.HORIZONTAL);
            local = new RadioButton(host); local.setText("本机下载目录");
            usb = new RadioButton(host); usb.setText("U 盘");
            storage.addView(local); storage.addView(usb); local.setChecked(true);
            body.addView(storage);
            depth = button("深度诊断", view -> { Archive.deep(Archive.remaining() == 0); refresh(); });
            status = new TextView(host);
            status.setText("普通模式持续记录关键状态与结果；深度模式30分钟增采细节，可提前停止，进程重启恢复普通。两种模式均受采样和容量限制，不改变环境采集。可选最近30分钟、2小时或最多24小时的保留功能日志，较早记录可能因容量提前淘汰。导出为一个ZIP文件。");
            body.addView(status);
            action = button("开始导出", view -> { if (worker == null) start(); else worker.interrupt(); });
            open = button("打开目录", view -> {
                try {
                    Uri uri = android.provider.DocumentsContract.buildDocumentUri("com.android.externalstorage.documents",
                            savedVolume + ":" + DIRECTORY.substring(0, DIRECTORY.length() - 1));
                    host.startActivity(new Intent(Intent.ACTION_VIEW).setDataAndType(uri, "vnd.android.document/directory"));
                } catch (RuntimeException unavailable) { Toast.makeText(host, "请用文件管理器查看保存目录", Toast.LENGTH_LONG).show(); }
            });
            open.setVisibility(View.GONE);
        }

        private Button button(String title, View.OnClickListener click) {
            Button item = new Button(host); item.setText(title); item.setOnClickListener(click); body.addView(item); return item;
        }

        private Spinner options(String title, String... items) {
            TextView label = new TextView(host); label.setText(title); body.addView(label);
            Spinner menu = new Spinner(host);
            menu.setAdapter(new android.widget.ArrayAdapter<String>(host, android.R.layout.simple_spinner_dropdown_item, items));
            body.addView(menu); return menu;
        }

        void show() {
            ScrollView scroll = new ScrollView(host); scroll.addView(body);
            dialog = new AlertDialog.Builder(host).setTitle("导出诊断").setView(scroll).setNegativeButton("关闭", null).show();
            dialog.setOnDismissListener(ignored -> { if (worker != null) worker.interrupt(); });
            refresh();
        }

        private final Runnable tick = this::refresh;
        private void refresh() {
            body.removeCallbacks(tick);
            if (!dialog.isShowing()) return;
            long seconds = (Archive.remaining() + 999) / 1000;
            depth.setText(seconds == 0 ? "开启深度诊断 · 30 分钟" : String.format(java.util.Locale.ROOT, "停止深度诊断 · %02d:%02d", seconds / 60, seconds % 60));
            if (worker == null) {
                volume = null;
                try {
                    for (StorageVolume disk : host.getSystemService(android.os.storage.StorageManager.class).getStorageVolumes()) {
                        if (disk.isRemovable() && Environment.MEDIA_MOUNTED.equals(disk.getState()) && disk.getUuid() != null) {
                            volume = disk.getUuid(); break;
                        }
                    }
                } catch (RuntimeException unavailable) { volume = null; }
                usb.setEnabled(volume != null);
                usb.setText(volume == null ? "U 盘未就绪" : "U 盘");
                action.setEnabled(local.isChecked() || volume != null);
            }
            body.postDelayed(tick, 1000);
        }

        private void start() {
            boolean removable = usb.isChecked();
            String selected = removable ? volume : "primary";
            if (selected == null) return;
            if (!writing.compareAndSet(false, true)) { status.setText("已有导出正在进行"); return; }
            long request = android.os.SystemClock.elapsedRealtimeNanos();
            int kind = scope.getSelectedItemPosition(), time = period.getSelectedItemPosition();
            String state = NavCollector.status()[0];
            String collection = "采集中".equals(state) ? "active" : "异常".equals(state) ? "failed" : "已停止".equals(state) ? "off" : "waiting";
            RoadTestLog.ssLog("nav_collection", "request=" + request + " collection=" + collection);
            DriveGearProbe.diagnostic("export_snapshot", request);
            RoadTestLog.ssLog("diagnostic_export", "request=" + request + " phase=export_start result=requested mode="
                    + (Archive.remaining() > 0 ? "deep" : "normal") + " scope=" + kind + " period=" + time);
            TrafficPanel.record("request=" + request + " export_requested scope=" + kind + " period=" + time + " usb=" + removable);
            status.setText("正在写入，请保持存储设备连接");
            action.setText("取消导出"); open.setVisibility(View.GONE);
            scope.setEnabled(false); period.setEnabled(false); local.setEnabled(false); usb.setEnabled(false);
            worker = new Thread(() -> {
                try {
                    String version = RoadTestLog.srIdentity();
                    String prefix = version.contains("versionProfile=1.2.1 ") ? "L-121" : version.contains("versionProfile=1.3.1 ") ? "L-131" : "L-unknown";
                    String file = prefix + new java.text.SimpleDateFormat("'-'yyyyMMdd-HHmmss-SSS'.zip'", java.util.Locale.ROOT).format(new java.util.Date());
                    long size = save(selected, file, kind, time, request);
                    finish(request, selected, "已回读校验 · " + size + " 字节\n" + (removable ? "U 盘 / " : "本机 / ") + DIRECTORY + file);
                } catch (Exception problem) {
                    finish(request, null, Thread.currentThread().isInterrupted() || problem instanceof InterruptedIOException || problem instanceof InterruptedException ? "已取消导出" :
                            (removable ? "U 盘导出或校验失败，请重新插入后重试，或改选本机。" : "导出或校验失败，请检查存储权限和空间后重试。"));
                } finally { writing.set(false); }
            }, "desktop-export");
            worker.start();
        }

        private void finish(long request, String disk, String text) {
            RoadTestLog.ssLog("diagnostic_export", "request=" + request + " phase=export_terminal result="
                    + (disk != null ? "verified" : text.startsWith("已取消") ? "cancelled" : "failed")
                    + " reason=" + (disk != null ? "sha256_readback" : text.startsWith("已取消") ? "interrupted" : "storage_or_verify"));
            TrafficPanel.record("request=" + request + (disk != null ? " export_verified" : text.startsWith("已取消") ? " export_cancelled" : " export_failed"));
            host.runOnUiThread(() -> {
                worker = null;
                if (!dialog.isShowing()) return;
                savedVolume = disk;
                status.setText(text); open.setVisibility(disk == null ? View.GONE : View.VISIBLE);
                scope.setEnabled(true); period.setEnabled(true); local.setEnabled(true);
                action.setText(disk == null ? "重新导出" : "再次导出"); refresh();
            });
        }

        private long save(String disk, String name, int kind, int time, long request) throws Exception {
            boolean primary = disk.equals("primary");
            android.content.ContentResolver resolver = host.getContentResolver();
            Uri pending = null;
            File temp = null, target = null;
            boolean done = false;
            try {
                if (android.os.Build.VERSION.SDK_INT >= 29) {
                    String id = primary ? MediaStore.VOLUME_EXTERNAL_PRIMARY : disk.toLowerCase(java.util.Locale.ROOT);
                    if (!MediaStore.getExternalVolumeNames(host).contains(id)) throw new IOException();
                    ContentValues values = new ContentValues();
                    values.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
                    values.put(MediaStore.MediaColumns.MIME_TYPE, "application/zip");
                    values.put(MediaStore.MediaColumns.RELATIVE_PATH, DIRECTORY);
                    values.put(MediaStore.MediaColumns.IS_PENDING, 1);
                    pending = resolver.insert(MediaStore.Downloads.getContentUri(id), values);
                    if (pending == null) throw new IOException();
                } else {
                    File root = primary ? Environment.getExternalStorageDirectory() : new File("/storage", disk);
                    File dir = new File(root, DIRECTORY);
                    if (!root.isDirectory() || !dir.isDirectory() && !dir.mkdirs()) throw new IOException();
                    target = new File(dir, name);
                    temp = File.createTempFile(".export-", ".part", dir);
                }
                MessageDigest expected = MessageDigest.getInstance("SHA-256");
                try (OutputStream output = pending == null ? new FileOutputStream(temp) : resolver.openOutputStream(pending)) {
                    if (output == null) throw new IOException();
                    Archive.pack(new java.security.DigestOutputStream(output, expected), kind, time, request);
                }
                host.runOnUiThread(() -> status.setText("正在回读校验 ZIP"));
                MessageDigest actual = MessageDigest.getInstance("SHA-256");
                long size = 0;
                try (InputStream input = pending == null ? new FileInputStream(temp) : resolver.openInputStream(pending)) {
                    byte[] buffer = new byte[32768];
                    int count;
                    while ((count = input.read(buffer)) != -1) {
                        if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException();
                        actual.update(buffer, 0, count); size += count;
                    }
                }
                if (size == 0 || !MessageDigest.isEqual(expected.digest(), actual.digest())) throw new IOException();
                if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException();
                if (pending != null) {
                    ContentValues publish = new ContentValues(); publish.put(MediaStore.MediaColumns.IS_PENDING, 0);
                    if (resolver.update(pending, publish, null, null) != 1) throw new IOException();
                } else if (target.exists() || !temp.renameTo(target)) throw new IOException();
                done = true;
                return size;
            } finally {
                if (!done && pending != null) resolver.delete(pending, null, null);
                if (!done && temp != null && temp.exists() && !temp.delete()) TrafficPanel.record("request=" + request + " cleanup_failed");
            }
        }
    }

    public boolean onLongClick(View view) {
        String[] state = NavCollector.status();
        String status = "采集" + state[0] + "：" + state[1] + "\n" + state[2];
        long request = android.os.SystemClock.elapsedRealtimeNanos();
        try {
            if (previewDialog != null && previewDialog.isShowing()) return true;
            Activity host = (Activity) getContext();
            if (host.isFinishing() || host.isDestroyed() || !isAttachedToWindow()) return true;
            RibbonPreview preview = new RibbonPreview(host, request, NavCollector.preview());
            TrafficPanel.record("request=" + request + " preview=" + preview.source);
            RoadTestLog.ssLog("sr_preview", "v=1 request=" + request + " phase=open source=" + preview.source);
            previewDialog = new AlertDialog.Builder(host).setTitle("采集详情 · 驻车预览")
                    .setMessage(status + "\n" + TrafficPanel.mapObservation())
                    .setView(preview).setPositiveButton("关闭", null).show();
        } catch (Throwable failure) {
            RoadTestLog.ssLog("sr_preview", "v=1 request=" + request + " phase=failed source=unknown");
            Toast.makeText(getContext(), status, Toast.LENGTH_LONG).show();
        }
        return true;
    }

    private static final class RibbonPreview extends View {
        final long request;
        final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        final int[] colors = {0xffff3939, 0xffff8a22, 0xffffdd19, 0xff28db61, 0xff13dbe3, 0xff3472ff, 0xff9e54ff};
        final float[] forward = new float[64], lateral = new float[64], distance = new float[64];
        final String source;
        boolean logged;

        RibbonPreview(Activity activity, long id, String output) {
            super(activity);
            request = id;
            boolean actual = load(output);
            source = actual ? "sample" : "illustration";
            if (!actual) {
                for (int index = 0; index < 64; index++) {
                    forward[index] = distance[index] = index;
                    lateral[index] = 2.2f * index * index / (63f * 63f);
                }
            }
            setBackgroundColor(0xff172130);
            setMinimumHeight(246);
            setContentDescription("左转、直行、右转读秒位置及彩虹色带预览，非道路指示");
        }

        boolean load(String output) {
            if (output == null) return false;
            try {
                org.json.JSONArray rows = new org.json.JSONObject(output).getJSONArray("rows");
                if (rows.length() != 64) return false;
                for (int index = 0; index < 64; index++) {
                    org.json.JSONArray point = rows.getJSONArray(index);
                    forward[index] = (float) point.getDouble(0);
                    lateral[index] = (float) point.getDouble(1);
                    if (!(Math.abs(lateral[index]) < 1000 && Math.abs(forward[index]) < 1000)) return false;
                    if (index == 0) continue;
                    float step = forward[index] - forward[index - 1];
                    if (step <= 0) return false;
                    distance[index] = distance[index - 1] + (float) Math.hypot(step, lateral[index] - lateral[index - 1]);
                }
                return distance[63] > 0;
            } catch (org.json.JSONException ignored) { return false; }
        }

        @Override protected void onMeasure(int width, int height) {
            setMeasuredDimension(resolveSize(540, width), resolveSize(246, height));
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float width = getWidth(), height = getHeight();
            if (width < 1 || height < 1) return;
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(Math.min(18f, width / 23f));
            paint.setColor(0xffe3ecf6);
            canvas.drawText("左转  —", width / 6, 28, paint);
            canvas.drawText("直行  —", width / 2, 28, paint);
            canvas.drawText("右转  —", width * 5 / 6, 28, paint);
            canvas.drawText("sample".equals(source) ? "最近 30 秒内的轨迹快照 · 非行车指示" : "彩虹色带示意 · 暂无近期有效轨迹", width / 2, height - 13, paint);
            float extent = 3;
            for (float offset : lateral) extent = Math.max(extent, Math.abs(offset - lateral[0]));
            float priorX = width / 2, priorY = height - 50;
            paint.setStrokeCap(Paint.Cap.ROUND);
            for (int index = 1; index < 64; index++) {
                float fraction = distance[index] / distance[63];
                float position = (distance[index] - distance[1]) / Math.max(0.0001f, distance[63] - distance[1]) * 6;
                int band = Math.min(5, (int) position);
                int start = colors[band], end = colors[band + 1];
                float mix = position - band;
                paint.setColor(Color.rgb(Math.round(Color.red(start) * (1 - mix) + Color.red(end) * mix),
                        Math.round(Color.green(start) * (1 - mix) + Color.green(end) * mix),
                        Math.round(Color.blue(start) * (1 - mix) + Color.blue(end) * mix)));
                paint.setStrokeWidth(28f - fraction * 19f);
                float nextX = width / 2 + width * 0.22f * (lateral[index] - lateral[0]) / extent;
                float nextY = height - 50 - (height - 100) * fraction;
                canvas.drawLine(priorX, priorY, nextX, nextY, paint);
                priorX = nextX;
                priorY = nextY;
            }
            if (!logged) {
                logged = true;
                RoadTestLog.ssLog("sr_preview", "v=1 request=" + request + " phase=draw source=" + source);
            }
        }
    }
}
