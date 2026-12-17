package com.hozonauto.systemui.sr;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;

/** Owned four-field snapshot consumer. Unknown is a third state, never a cached true or false. */
public final class SrSpeedLimitView extends ImageView {
    int limitSpeed = -1;
    int camera = -1, exceed = -1;
    boolean requestedVisible;
    private boolean drawPending;
    private final Paint digits = new Paint(Paint.ANTI_ALIAS_FLAG);
    private AnimationDrawable frames;
    private Drawable normal, cameraOverlay;

    public SrSpeedLimitView(Context context) {
        super(context);
        setScaleType(ScaleType.FIT_CENTER);
        setVisibility(isLandscape() ? INVISIBLE : GONE);
        setClickable(false);
        setFocusable(false);
        digits.setTextAlign(Paint.Align.CENTER);
        digits.setColor(0xff000000);
        // The system hozon-num family is not verified on 121. Do not replace any OEM font.
        digits.setTypeface(Typeface.DEFAULT_BOLD);
    }

    boolean applySnapshot(String status, int speed, Boolean visible) {
        // Validate the whole code1 snapshot before changing any field. No partial/guessed update.
        if (status == null || !status.matches("sl1;c=[01u];e=[01u]")
                || speed < -1 || visible == null) return false;
        int nextCamera = flag(status.charAt(6)), nextExceed = flag(status.charAt(10));
        if (speed >= 0) limitSpeed = speed; // -1 means no digit update, including after an initial unknown.
        camera = nextCamera;
        exceed = nextExceed;
        requestedVisible = visible.booleanValue();
        drawPending = requestedVisible && limitSpeed > 0;
        projectVisibility();
        invalidate();
        return true;
    }

    private static int flag(char value) { return value == 'u' ? -1 : value - '0'; }

    boolean isLandscape() {
        return getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
    }

    // Projection does not clear or rewrite any valid same-generation snapshot field.
    void projectVisibility() {
        boolean landscape = isLandscape();
        setVisibility(landscape ? (requestedVisible && limitSpeed > 0 ? VISIBLE : INVISIBLE) : GONE);
        syncAnimation();
    }

    void reload(Context visualContext) {
        if (frames != null) frames.stop();
        normal = SrStatusBarViews.visualDrawable(visualContext, "sr131_speed_limit");
        cameraOverlay = SrStatusBarViews.visualDrawable(visualContext, "sr131_speed_camera");
        frames = (AnimationDrawable) SrStatusBarViews.visualDrawable(visualContext, "sr131_speed_exceed");
        if (frames.getNumberOfFrames() != 47 || frames.isOneShot())
            throw new IllegalStateException("invalid speed animation closure");
        for (int index = 0; index < 47; index++)
            if (frames.getDuration(index) != 33) throw new IllegalStateException("invalid speed frame duration");
        setImageDrawable(null);
        drawPending = requestedVisible && limitSpeed > 0;
        projectVisibility();
        invalidate();
    }

    void stopAnimation() { if (frames != null) frames.stop(); }

    void syncAnimation() {
        if (frames == null) return; // Construction happens before resource validation/install.
        boolean animate = isLandscape() && exceed == 1 && requestedVisible && limitSpeed > 0
                && isShown() && isAttachedToWindow();
        Drawable target = animate ? frames : normal;
        if (!animate) frames.stop(); // Unknown immediately stops the old true decoration.
        if (getDrawable() != target) setImageDrawable(target);
        if (animate && !frames.isRunning()) frames.start();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (limitSpeed <= 0) return;
        float side = Math.min(getWidth(), getHeight());
        if (side <= 0) return;
        float scale = side / 54f;
        int saved = canvas.save();
        try {
            canvas.translate((getWidth() - side) / 2f, (getHeight() - side) / 2f);
            canvas.scale(scale, scale);
            digits.setTextSize(19.2f);
            canvas.drawText(Integer.toString(limitSpeed), 26.5f, camera == 1 ? 37f : 34f, digits);
            if (camera == 1 && cameraOverlay != null) {
                cameraOverlay.setBounds(0, 0, 54, 54);
                cameraOverlay.draw(canvas);
            }
        } finally { canvas.restoreToCount(saved); }
        if (drawPending) {
            drawPending = false;
            SrStatusBarViews.signDrawn(this, "speedlimit", limitSpeed);
        }
    }

    @Override protected void onVisibilityChanged(android.view.View changed, int visibility) {
        super.onVisibilityChanged(changed, visibility);
        syncAnimation();
    }
    @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); syncAnimation(); }
    @Override protected void onDetachedFromWindow() {
        stopAnimation();
        super.onDetachedFromWindow();
    }
}
