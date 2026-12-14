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

public final class RibbonOption extends TextView implements View.OnClickListener, View.OnLongClickListener {
    private final GradientDrawable ring = new GradientDrawable();
    private final int option;
    private final String label;
    private boolean drawn;

    public RibbonOption(Context context, AttributeSet attributes) {
        super(context, attributes);
        option = "nnp".equals(getTag()) ? RibbonDisplay.NNP : "hold".equals(getTag()) ? RibbonDisplay.HOLD
                : "lcc".equals(getTag()) ? RibbonDisplay.LCC : RibbonDisplay.SAMPLE;
        label = option == RibbonDisplay.NNP ? "NNP 轨迹增强" : option == RibbonDisplay.HOLD ? "暂停保持"
                : option == RibbonDisplay.LCC ? "LCC 色带" : "SR 环境采集";
        ring.setShape(GradientDrawable.OVAL);
        setBackground(ring);
        setGravity(Gravity.CENTER);
        setTypeface(Typeface.DEFAULT_BOLD);
        setMaxLines(option == RibbonDisplay.NNP || option == RibbonDisplay.LCC ? 2 : 1);
        setIncludeFontPadding(false);
        setPadding(0, 0, 0, 0);
        setFocusable(true);
        setOnClickListener(this);
        if (option == RibbonDisplay.SAMPLE) setOnLongClickListener(this);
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
        setContentDescription(label + (enabled ? "已开启" : "已关闭")
                + (option == RibbonDisplay.SAMPLE ? "，长按查看详情和导出诊断" : ""));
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
        String message;
        try {
            Diagnostic.option(option, RibbonDisplay.options(), Diagnostic.Result.requested);
            int options = RibbonDisplay.toggle(getContext(), option);
            refresh();
            Diagnostic.option(option, options, Diagnostic.Result.observed);
            message = label + (isSelected() ? "已开启" : "已关闭");
            if (option == RibbonDisplay.SAMPLE) message += "，长按可预览和导出诊断";
            if (option == RibbonDisplay.HOLD && isSelected()) message += "，仅适用于已开启的轨迹";
        } catch (RuntimeException failure) {
            Diagnostic.option(option, -1, Diagnostic.Result.failed);
            message = "设置保存失败";
        }
        Toast.makeText(getContext(), message, Toast.LENGTH_SHORT).show();
    }

    @Override public boolean onLongClick(View view) {
        if (!isShown() || option != RibbonDisplay.SAMPLE) return false;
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
