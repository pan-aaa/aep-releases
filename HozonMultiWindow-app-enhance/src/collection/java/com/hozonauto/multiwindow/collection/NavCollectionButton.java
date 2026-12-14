package com.hozonauto.multiwindow.collection;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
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
import com.hozonauto.multiwindow.roadtest.TurnDiagnostics;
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
                collection.setText("环境采集 · " + state[0] + "\n" + state[1]);
            }
            setTextColor("异常".equals(state[0]) ? 0xffffad66 : ("进行中".equals(state[0]) ? 0xff7fe0b0 : 0xff90bde6));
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
        panel.addView(countdown);
        collection = new Switch(host);
        collection.setOnClickListener(button -> {
            NavCollector.toggle();
            TrafficPanel.record("collection requested=" + NavCollector.collectionRequested());
            removeCallbacks(this);
            run();
        });
        panel.addView(collection);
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
        long request = android.os.SystemClock.elapsedRealtimeNanos();
        TrafficPanel.record("request=" + request + " export_requested");
        try {
            String[] state = NavCollector.status();
            String body = TrafficPanel.report() + "\n采集 " + state[0] + " " + state[1] + "\n" + state[2];
            Intent share = new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, body);
            getContext().startActivity(Intent.createChooser(share, "导出 SR 诊断"));
            TrafficPanel.record("request=" + request + " chooser_opened delivery=pending");
        } catch (RuntimeException failure) {
            TrafficPanel.record("request=" + request + " export_failed");
            Toast.makeText(getContext(), "诊断导出失败", Toast.LENGTH_SHORT).show();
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
                    .setMessage(status + "\n" + TurnDiagnostics.mapObservation())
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
