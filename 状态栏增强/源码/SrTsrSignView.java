package com.hozonauto.systemui.sr;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;

/** New opt-in two-end transport extension; not an OEM131 SystemUI message. */
public final class SrTsrSignView extends ImageView {
    private int code = -1;
    private boolean drawPending;
    private Context visual;
    public SrTsrSignView(Context context) { super(context); setVisibility(GONE); }

    public boolean applySnapshot(String status, int number, Boolean visible) {
        if (number != -1 || visible == null || status == null || !status.matches("tsr1;v=[u0-8]")) return false;
        int value = status.charAt(7) == 'u' ? -1 : status.charAt(7) - '0';
        if (visible.booleanValue() != (value > 0)) return false;
        if (code != value) {
            code = value;
            render();
        }
        drawPending = code > 0;
        projectVisibility();
        return true;
    }

    public void reload(Context context) {
        // Preserve original vector/theme variants, never substitute another vehicle sign.
        for (int i = 1; i <= 8; i++) drawable(context, i);
        visual = context;
        render();
        projectVisibility();
    }

    private static Drawable drawable(Context context, int value) {
        int id = context.getResources().getIdentifier("sr131_tsr_" + value, "drawable", context.getPackageName());
        if (id == 0) throw new IllegalStateException("missing owned TSR drawable " + value);
        return context.getDrawable(id);
    }

    private void render() {
        setImageDrawable(code > 0 && visual != null ? drawable(visual, code) : null);
        drawPending = code > 0;
    }

    int signCode() { return code; }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (drawPending) {
            drawPending = false;
            SrStatusBarViews.signDrawn(this, "prohibit", code);
        }
    }

    public void projectVisibility() {
        boolean landscape = getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
        setVisibility(landscape && code > 0 ? VISIBLE : GONE);
    }
}
