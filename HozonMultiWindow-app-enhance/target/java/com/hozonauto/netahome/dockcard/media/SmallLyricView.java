package com.hozonauto.netahome.dockcard.media;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;
import java.util.Collections;
import java.util.List;

/** Noninteractive overlay: three rows on the small card, measured odd row count on the big card. */
public final class SmallLyricView extends View implements Runnable {
    private final TextPaint current = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint normal = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private List<String> lines = Collections.emptyList();
    private int index = -1;
    private long epoch = -1, durationMs = 8000, anchorMs, elapsedMs;
    private String currentText = "";
    private String statusText = "";
    private String statusPreview = "";
    private boolean playing, big;
    private OfflineMusicDiagnostics.Trace diagnosticTrace;
    private java.lang.ref.WeakReference<LyricHost> healthOwner;
    private long healthRevision;
    long healthRevision() { return healthRevision; }
    void setHealthOwner(LyricHost owner) {
        healthOwner=owner==null?null:new java.lang.ref.WeakReference<LyricHost>(owner);
    }
    void setDiagnosticTrace(OfflineMusicDiagnostics.Trace trace) { diagnosticTrace=trace; }

    public SmallLyricView(Context context) {
        super(context);
        setClickable(false); setFocusable(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        current.setFakeBoldText(true);
    }

    void setFrame(List<String> text, int row, long duration, long elapsed,
                  boolean active, long generation, boolean large) {
        long now = SystemClock.uptimeMillis();
        String line = text.get(row);
        boolean changed = !statusText.isEmpty() || generation != epoch || row != index || !line.equals(currentText);
        if((changed || lines!=text) && healthRevision<Long.MAX_VALUE) healthRevision++;
        long effectiveElapsed = elapsedMs + (playing ? Math.max(0, now - anchorMs) : 0);
        boolean corrected = Math.abs(effectiveElapsed - elapsed) > 250;
        if (changed || corrected || active != playing) {
            elapsedMs = Math.max(0, elapsed); anchorMs = now;
        }
        boolean redraw = changed || corrected || active != playing || large != big || lines != text
                || duration != durationMs;
        lines = text; index = row; epoch = generation; big = large;
        durationMs = Math.max(2500L, Math.min(30000L, duration)); playing = active;
        currentText = line; statusText = ""; statusPreview = "";
        if (redraw) invalidate();
    }

    void clear() {
        boolean hadText = index >= 0 || !statusText.isEmpty();
        removeCallbacks(this);
        lines = Collections.emptyList(); index = -1; epoch = -1;
        currentText = ""; statusText = ""; statusPreview = ""; playing = false; elapsedMs = 0;
        if (hadText) invalidate();
    }

    /** UI status has no lyric epoch and never acknowledges a lyric frame. */
    void setStatus(String text) {
        setStatus(text, "");
    }

    /** A future first row is a normal-color preview, never a current lyric frame. */
    void setStatus(String text, String preview) {
        if (text.equals(statusText) && preview.equals(statusPreview) && index < 0) return;
        clear(); statusText = text; statusPreview = preview; invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        removeCallbacks(this);
        if (!drawableNow()) return;
        if (!statusText.isEmpty()) {
            float previewLineHeight = Math.min(48f, getHeight() / 3f);
            normal.setTextSize(statusPreview.isEmpty() ? 28f : Math.min(28f, previewLineHeight * 0.60f));
            String text = TextUtils.ellipsize(statusText, normal, Math.max(0, getWidth() - 24f),
                    TextUtils.TruncateAt.END).toString();
            float baseline = getHeight() / 2f - (normal.ascent() + normal.descent()) / 2f;
            canvas.drawText(text, (getWidth() - normal.measureText(text)) / 2f, baseline, normal);
            if (!statusPreview.isEmpty()) {
                String preview = TextUtils.ellipsize(statusPreview, normal, Math.max(0, getWidth() - 24f),
                        TextUtils.TruncateAt.END).toString();
                canvas.drawText(preview, (getWidth() - normal.measureText(preview)) / 2f,
                        baseline + previewLineHeight, normal);
            }
            return;
        }
        if (index < 0 || index >= lines.size()) return;
        float lineHeight = Math.min(48f, getHeight() / 3f);
        current.setTextSize(Math.min(34f, lineHeight * 0.72f));
        normal.setTextSize(Math.min(28f, lineHeight * 0.60f));
        int half = big ? Math.max(1, (Math.min(5, (int) (getHeight() / lineHeight)) - 1) / 2) : 1;
        float baseline = getHeight() / 2f - (current.ascent() + current.descent()) / 2f;
        float edge = 12f, width = Math.max(0, getWidth() - edge * 2);
        for (int delta = -half; delta <= half; delta++) {
            int row = index + delta;
            if (row < 0 || row >= lines.size()) continue;
            String text = lines.get(row);
            float y = baseline + delta * lineHeight;
            if (delta == 0) {
                float measured = current.measureText(text);
                if (measured <= width) canvas.drawText(text, (getWidth() - measured) / 2f, y, current);
                else {
                    long elapsed = elapsedMs + (playing ? Math.max(0, SystemClock.uptimeMillis() - anchorMs) : 0);
                    float fraction = Math.min(1f, elapsed / (float) durationMs);
                    int save = canvas.save();
                    canvas.clipRect(edge, y + current.ascent(), getWidth() - edge, y + current.descent() + 2);
                    canvas.drawText(text, edge - (measured - width) * fraction, y, current);
                    canvas.restoreToCount(save);
                    if (playing && fraction < 1f) postDelayed(this, 32L);
                }
            } else {
                String clipped = TextUtils.ellipsize(text, normal, width, TextUtils.TruncateAt.END).toString();
                canvas.drawText(clipped, (getWidth() - normal.measureText(clipped)) / 2f, y, normal);
            }
        }
        LyricDiagnostics.record(LyricDiagnostics.VIEW_DRAW, diagnosticTrace);
        ExternalLyrics.frameDrawn(epoch);
        try { LyricHost owner=healthOwner==null?null:healthOwner.get();
            if(owner!=null) owner.health.drawn(healthRevision);
        } catch(Throwable ignored) { }
    }

    // OverlayViewGroup has no normal parent chain, so isShown() is false here.
    // LyricHost checks the real host and its bounds before supplying a frame;
    // Android dispatches overlay drawing with that host. Keep local/window gates.
    private boolean drawableNow() {
        return isAttachedToWindow() && getVisibility() == VISIBLE
                && getWindowVisibility() == VISIBLE;
    }

    // Use the same resolved theme/state colors as the visible OEM metadata.
    void setTextColors(int currentColor, int normalColor) {
        if (current.getColor() == currentColor && normal.getColor() == normalColor) return;
        current.setColor(currentColor);
        normal.setColor(normalColor);
        invalidate();
    }
    @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); invalidate(); }
    @Override protected void onDetachedFromWindow() {
        removeCallbacks(this); playing = false; super.onDetachedFromWindow();
    }
    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        try { LyricHost owner=healthOwner==null?null:healthOwner.get();
            if(owner!=null) owner.health.window(owner,visibility);
        } catch(Throwable ignored) { }
        if (visibility != VISIBLE) removeCallbacks(this); else invalidate();
    }
    @Override public void run() { if (drawableNow()) invalidate(); }
}
