package com.hozonauto.multiwindow.fresh;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;
import android.content.SharedPreferences;
import android.os.SystemClock;

public final class RibbonOption extends TextView implements View.OnClickListener, View.OnLongClickListener {
    private final GradientDrawable ring = new GradientDrawable();
    private final int option;
    private final String label;
    private boolean drawn;
    private final boolean sampleOption;
    private android.app.AlertDialog settingsDialog;
    private static final java.util.concurrent.Executor WRITER = new java.util.concurrent.ThreadPoolExecutor(0, 1,
            15L, java.util.concurrent.TimeUnit.SECONDS, new java.util.concurrent.ArrayBlockingQueue<Runnable>(12));

    public RibbonOption(Context context, AttributeSet attributes) {
        super(context, attributes);
        option = "nnp".equals(getTag()) ? RibbonDisplay.NNP : "hold".equals(getTag()) ? RibbonDisplay.HOLD
                : "lcc".equals(getTag()) ? RibbonDisplay.LCC : RibbonDisplay.SAMPLE;
        sampleOption = option == RibbonDisplay.SAMPLE;
        label = option == RibbonDisplay.NNP ? "NNP 轨迹增强" : option == RibbonDisplay.HOLD ? "暂停保持"
                : option == RibbonDisplay.LCC ? "LCC 色带" : "SR 设置";
        ring.setShape(GradientDrawable.OVAL);
        setBackground(ring);
        setGravity(Gravity.CENTER);
        setTypeface(Typeface.DEFAULT_BOLD);
        setMaxLines(option == RibbonDisplay.NNP || option == RibbonDisplay.LCC ? 2 : 1);
        setIncludeFontPadding(false);
        setPadding(0, 0, 0, 0);
        setFocusable(true);
        setOnClickListener(this);
        if (sampleOption) setOnLongClickListener(this);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Diagnostic.initialize(getContext());
        refresh();
    }

    @Override protected void onSizeChanged(int width, int height, int oldWidth, int oldHeight) {
        super.onSizeChanged(width, height, oldWidth, oldHeight);
        setTextSize(TypedValue.COMPLEX_UNIT_PX, Math.min(width, height) * (getMaxLines() == 2 ? 0.23f : 0.27f));
        refresh();
    }

    private void refresh() {
        boolean enabled = RibbonDisplay.enabled(option);
        int color = enabled ? 0xff349bff : 0xffb1bcc9;
        ring.setStroke(Math.max(1, getWidth() / 32), color);
        ring.setColor(enabled ? 0xff102844 : 0xff1c2733);
        setTextColor(color);
        setSelected(enabled);
        if (sampleOption) setText("设置");
        setContentDescription(sampleOption ? "SR 设置，红绿灯与环境采集，长按查看驻车预览"
                : label + (enabled ? "已开启" : "已关闭"));
        drawn = false;
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!drawn) {
            drawn = true;
            Diagnostic.buttonDraw(this, false, option, isSelected() ? 1 : 0, -1);
        }
    }

    @Override public void onClick(View view) {
        if (!isShown() || !isAttachedToWindow()) return;
        if (sampleOption) { showSettings(); return; }
        String message;
        try {
            Diagnostic.option(option, RibbonDisplay.options(), Diagnostic.Result.requested);
            int options = RibbonDisplay.toggle(getContext(), option);
            refresh();
            Diagnostic.option(option, options, Diagnostic.Result.observed);
            message = label + (isSelected() ? "已开启" : "已关闭");
            if (option == RibbonDisplay.HOLD && isSelected()) message += "，仅适用于已开启的轨迹";
        } catch (RuntimeException failure) {
            Diagnostic.option(option, -1, Diagnostic.Result.failed);
            message = "设置保存失败";
        }
        Toast.makeText(getContext(), message, Toast.LENGTH_SHORT).show();
    }

    @Override public boolean onLongClick(View view) {
        if (!isShown() || !sampleOption) return false;
        float[] lane = RibbonDisplay.recentLane();
        String status = !RibbonDisplay.enabled(option) ? "采集已关闭" : lane == null ? "最近 5 秒没有有效车道" : "最近一次车道采样";
        AlertDialog.Builder dialog = new AlertDialog.Builder(getContext()).setTitle("SR 环境采集")
                .setMessage(status + "。开启后每秒最多记录一次车道摘要。彩虹仅作预览，请驻车操作。")
                .setPositiveButton("关闭", null)
                .setNeutralButton("导出诊断", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialog, int which) { Diagnostic.export(getContext()); }
                });
        if (lane != null) dialog.setView(new LanePreview(getContext(), lane));
        try { dialog.show(); }
        catch (android.view.WindowManager.BadTokenException failure) {
            Diagnostic.option(option, -1, Diagnostic.Result.skipped);
        }
        return true;
    }

    @Override protected void onDetachedFromWindow() {
        if (settingsDialog != null) settingsDialog.dismiss();
        super.onDetachedFromWindow();
    }

    private void showSettings() {
        if (settingsDialog != null && settingsDialog.isShowing()) return;
        SharedPreferences preferences = IntersectionStrip.options(getContext());
        android.widget.LinearLayout panel = new android.widget.LinearLayout(getContext());
        panel.setOrientation(android.widget.LinearLayout.VERTICAL);
        panel.setPadding(24, 0, 24, 0);
        int switchHeight = Math.round(48 * getResources().getDisplayMetrics().density);
        int switchGap = Math.round(4 * getResources().getDisplayMetrics().density);
        android.widget.RadioGroup source = new android.widget.RadioGroup(getContext());
        String[] modes = {"地图优先", "原车优先", "仅地图", "仅原车"};
        for (String name : modes) {
            android.widget.RadioButton button = new android.widget.RadioButton(getContext());
            button.setId(View.generateViewId());
            button.setText(name);
            source.addView(button);
        }
        source.check(source.getChildAt(Math.min(3, Math.max(0, preferences.getInt("priority", 0)))).getId());
        source.setOnCheckedChangeListener(new android.widget.RadioGroup.OnCheckedChangeListener() {
            public void onCheckedChanged(android.widget.RadioGroup group, int selected) {
                int mode = group.indexOfChild(group.findViewById(selected));
                if (mode >= 0) saveLights(preferences, mode, null);
            }
        });
        panel.addView(source);
        android.widget.Switch lccNnp = new android.widget.Switch(getContext());
        lccNnp.setText("LCC 可切换 NNP");
        lccNnp.setChecked(SrNaming.lccNnpEnabled(getContext()));
        lccNnp.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(android.widget.CompoundButton button, boolean enabled) {
                SrNaming.setLccNnpEnabled(getContext(), enabled);
            }
        });
        android.widget.Switch countdown = new android.widget.Switch(getContext());
        countdown.setText("显示读秒");
        countdown.setChecked(preferences.getBoolean("clock", true));
        countdown.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(android.widget.CompoundButton button, boolean enabled) {
                saveLights(preferences, -1, enabled);
            }
        });
        android.widget.LinearLayout.LayoutParams countdownParams = new android.widget.LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT, android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        countdown.setMinimumHeight(switchHeight);
        countdownParams.topMargin = switchGap;
        countdownParams.bottomMargin = switchGap;
        panel.addView(countdown, countdownParams);
        android.widget.LinearLayout.LayoutParams lccNnpParams = new android.widget.LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT, android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        lccNnp.setMinimumHeight(switchHeight);
        lccNnpParams.topMargin = switchGap;
        lccNnpParams.bottomMargin = switchGap;
        panel.addView(lccNnp, lccNnpParams);
        android.widget.Switch collection = new android.widget.Switch(getContext());
        collection.setText(RibbonDisplay.collectionLabel());
        collection.setChecked(RibbonDisplay.enabled(option));
        collection.setOnClickListener(new OnClickListener() {
            public void onClick(View button) {
                try {
                    Diagnostic.option(option, RibbonDisplay.options(), Diagnostic.Result.requested);
                    int flags = RibbonDisplay.toggle(getContext(), option);
                    Diagnostic.option(option, flags, Diagnostic.Result.observed);
                } catch (RuntimeException failure) { Diagnostic.option(option, -1, Diagnostic.Result.failed); }
                refresh();
                collection.setChecked(RibbonDisplay.enabled(option));
                collection.setText(RibbonDisplay.collectionLabel());
            }
        });
        android.widget.LinearLayout.LayoutParams collectionParams = new android.widget.LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT, android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        collection.setMinimumHeight(switchHeight);
        collectionParams.topMargin = switchGap;
        collectionParams.bottomMargin = switchGap;
        panel.addView(collection, collectionParams);
        TextView preview = new TextView(getContext());
        preview.setText("仅确认 D 挡时采集。长按查看最近车道采样");
        preview.setPadding(0, 18, 0, 18);
        preview.setOnLongClickListener(this);
        panel.addView(preview);
        android.widget.ScrollView scroll = new android.widget.ScrollView(getContext());
        scroll.addView(panel);
        Diagnostic.lamp(Diagnostic.Event.lamp_setting, Diagnostic.Result.observed, Diagnostic.Reason.none,
                SystemClock.elapsedRealtimeNanos(), preferences.getInt("priority", 0), countdown.isChecked() ? 1 : 0,
                collection.isChecked() ? 1 : 0);
        android.app.AlertDialog dialog = new android.app.AlertDialog.Builder(getContext())
                .setTitle("SR 设置 · 红绿灯与显示").setView(scroll).setPositiveButton("关闭", null)
                .setNeutralButton("导出诊断", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialog, int which) { Diagnostic.export(getContext()); }
                }).create();
        settingsDialog = dialog;
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            public void onDismiss(DialogInterface dismissed) { settingsDialog = null; }
        });
        try { dialog.show(); } catch (android.view.WindowManager.BadTokenException failure) {
            settingsDialog = null;
            Diagnostic.lamp(Diagnostic.Event.lamp_setting, Diagnostic.Result.failed,
                    Diagnostic.Reason.no_activity, SystemClock.elapsedRealtimeNanos());
        }
    }

    private void saveLights(SharedPreferences preferences, int priority, Boolean clock) {
        long id = SystemClock.elapsedRealtimeNanos();
        int digit = clock == null ? -1 : clock ? 1 : 0;
        Diagnostic.lamp(Diagnostic.Event.lamp_setting, Diagnostic.Result.requested, Diagnostic.Reason.none,
                id, priority, digit);
        try {
            WRITER.execute(new Runnable() {
                public void run() {
                    boolean saved;
                    try {
                        SharedPreferences.Editor editor = preferences.edit();
                        if (clock == null) editor.putInt("priority", priority);
                        else editor.putBoolean("clock", clock);
                        saved = editor.commit();
                    } catch (RuntimeException failure) { saved = false; }
                    Diagnostic.lamp(Diagnostic.Event.lamp_setting, saved ? Diagnostic.Result.saved : Diagnostic.Result.failed,
                            saved ? Diagnostic.Reason.none : Diagnostic.Reason.storage_failure, id, priority, digit);
                    if (!saved) post(new Runnable() {
                        public void run() { Toast.makeText(getContext(), "设置保存失败", Toast.LENGTH_SHORT).show(); }
                    });
                }
            });
        } catch (java.util.concurrent.RejectedExecutionException busy) {
            Diagnostic.lamp(Diagnostic.Event.lamp_setting, Diagnostic.Result.failed, Diagnostic.Reason.queue_full, id);
            Toast.makeText(getContext(), "保存繁忙，请重试", Toast.LENGTH_SHORT).show();
        }
    }

    private static final class LanePreview extends View {
        private final float[] coefficients;
        private final Path path = new Path();
        private final Paint band = new Paint(Paint.ANTI_ALIAS_FLAG);

        LanePreview(Context context, float[] lane) {
            super(context);
            coefficients = lane;
            setMinimumHeight(Math.round(160 * getResources().getDisplayMetrics().density));
            setBackgroundColor(0xff101d30);
            band.setStyle(Paint.Style.STROKE);
            band.setStrokeCap(Paint.Cap.ROUND);
        }

        @Override protected void onMeasure(int widthSpec, int heightSpec) {
            setMeasuredDimension(MeasureSpec.getSize(widthSpec), resolveSize(getMinimumHeight(), heightSpec));
        }

        @Override protected void onSizeChanged(int width, int height, int oldWidth, int oldHeight) {
            if (width <= 0 || height <= 0) return;
            band.setStrokeWidth(height * 0.08f);
            band.setShader(new LinearGradient(0, height, 0, 0,
                    new int[] { 0xff635aff, 0xff329bff, 0xff35e6ca, 0xffddae43, 0xfff26770 }, null, Shader.TileMode.CLAMP));
            path.reset();
            for (int index = 0; index < 64; index++) {
                double distance = index * 0.5;
                double lateral = coefficients[0] + distance * (coefficients[1]
                        + distance * (coefficients[2] + distance * coefficients[3]));
                float horizontal = width * (0.5f - (float) Math.max(-0.45, Math.min(0.45, lateral / 20)));
                float vertical = height * (0.9f - 0.8f * index / 63);
                if (index == 0) path.moveTo(horizontal, vertical); else path.lineTo(horizontal, vertical);
            }
        }

        @Override protected void onDraw(Canvas canvas) { canvas.drawPath(path, band); }
    }
}
