package com.hozonauto.multiwindow.fresh;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.os.Build;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import com.hozonauto.multiwindow.fresh.Diagnostic.Event;
import com.hozonauto.multiwindow.fresh.Diagnostic.Reason;
import com.hozonauto.multiwindow.fresh.Diagnostic.Result;

public final class IntersectionStrip extends ViewGroup implements Runnable, ViewTreeObserver.OnGlobalLayoutListener,
        SharedPreferences.OnSharedPreferenceChangeListener {
    public interface Display { void showSignals(int left, int ahead, int right, boolean reverse); }
    private static final String CHANNEL = "io.github.netamade.HMI_TRAFFIC_LIGHT";
    private final LinearLayout owner;
    private final SharedPreferences options;
    private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path arrow = new Path();
    private final int diameter, separation, line;
    private final int pairWidth, tripleWidth;
    private final int[] offsets = new int[4];
    private final int[] digits = new int[4];
    private int[] output = new int[4];
    private int span, extent, baseHeight, iconTop;
    private boolean listening, wrapping, conflict, showing;
    private long operation, drawn, sessionStart;
    private Junction junction = new Junction();

    static SharedPreferences options(Context context) {
        return context.getSharedPreferences("ep41_intersection", Context.MODE_PRIVATE);
    }

    public IntersectionStrip(LinearLayout parent) {
        super(parent.getContext());
        owner = parent;
        options = options(getContext());
        MarginLayoutParams metrics = (MarginLayoutParams) parent.getChildAt(0).getLayoutParams();
        diameter = metrics.width;
        separation = Math.max(1, metrics.leftMargin);
        ink.setTextSize(diameter * .48f);
        ink.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        ink.setTextAlign(Paint.Align.CENTER);
        float advance = 0;
        for (char numeral = '0'; numeral <= '9'; numeral++)
            advance = Math.max(advance, ink.measureText(String.valueOf(numeral)));
        pairWidth = (int) Math.ceil(advance * 2) + 2;
        tripleWidth = (int) Math.ceil(advance * 3) + 2;
        line = (int) Math.ceil(ink.descent() - ink.ascent()) + 2;
        arrow.moveTo(70, 78);
        arrow.lineTo(70, 43);
        arrow.cubicTo(70, 14, 31, 14, 31, 43);
        arrow.lineTo(31, 66);
        arrow.moveTo(16, 51);
        arrow.lineTo(31, 66);
        arrow.lineTo(46, 51);
        for (int index = 0; index < 3; index++) {
            View icon = parent.getChildAt(0);
            parent.removeViewAt(0);
            addView(icon, diameter, diameter);
        }
        parent.addView(this, -2, -2);
    }

    private final BroadcastReceiver receiver = new BroadcastReceiver() {
        @Override public void onReceive(Context context, Intent intent) {
            if (!listening || !CHANNEL.equals(intent.getAction()) || !checkSession()) return;
            long id = SystemClock.elapsedRealtimeNanos();
            try {
                if (intent.getIntExtra("KEY_TYPE", 0) != 60073 || Build.VERSION.SDK_INT >= 34
                        && getSentFromPackage() != null && !"com.hozonauto.launcher".equals(getSentFromPackage())) {
                    Diagnostic.lamp(Event.lamp_input, Result.skipped, Reason.contract_pending, id);
                    return;
                }
                long stamp = intent.getLongExtra("timestamp", -1);
                if (stamp < sessionStart) {
                    Diagnostic.lamp(Event.lamp_input, Result.skipped, Reason.stale_card, id);
                    return;
                }
                long wall = System.currentTimeMillis();
                boolean flush = intent.getBooleanExtra("EXTRA_CLEAR_LIGHTS", false) || intent.getBooleanExtra("clearLights", false);
                boolean accepted = junction.publish(stamp, wall, SystemClock.elapsedRealtime(),
                        intent.getBooleanExtra("navigating", false), intent.getDoubleExtra("lon", 0), intent.getDoubleExtra("lat", 0),
                        flush, intent.getIntExtra("lightsCount", -1), intent.getStringExtra("lightsData"));
                Diagnostic.lamp(Event.lamp_input, accepted ? Result.observed : Result.skipped,
                        accepted ? Reason.none : Reason.invalid_saved_value, id, 1, junction.outcome, (int) (wall - stamp));
                if (accepted) update(id);
            } catch (RuntimeException failure) { Diagnostic.lamp(Event.lamp_input, Result.failed, Reason.remote_exception, id); }
        }
    };

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (baseHeight == 0) baseHeight = Math.max(diameter, owner.getLayoutParams().height);
        sessionStart = System.currentTimeMillis();
        Diagnostic.initialize(getContext());
        options.registerOnSharedPreferenceChangeListener(this);
        getViewTreeObserver().addOnGlobalLayoutListener(this);
        long id = SystemClock.elapsedRealtimeNanos();
        try {
            IntentFilter actions = new IntentFilter(CHANNEL);
            if (Build.VERSION.SDK_INT < 33) getContext().registerReceiver(receiver, actions);
            else getContext().registerReceiver(receiver, actions, Context.RECEIVER_EXPORTED);
            listening = true;
            Diagnostic.lamp(Event.lamp_input, Result.observed, Reason.none, id, 2);
        } catch (RuntimeException failure) { Diagnostic.lamp(Event.lamp_input, Result.failed, Reason.permission_denied, id); }
        update(id);
    }

    @Override protected void onDetachedFromWindow() {
        removeCallbacks(this);
        getViewTreeObserver().removeOnGlobalLayoutListener(this);
        options.unregisterOnSharedPreferenceChangeListener(this);
        if (listening) try {
            getContext().unregisterReceiver(receiver);
            Diagnostic.lamp(Event.lamp_input, Result.observed, Reason.none, operation, 3);
        } catch (RuntimeException failure) { Diagnostic.lamp(Event.lamp_input, Result.failed, Reason.stale_card, operation); }
        listening = false;
        junction = new Junction();
        super.onDetachedFromWindow();
    }

    public void alarm(int type, int state) {
        if (!checkSession()) return;
        long id = SystemClock.elapsedRealtimeNanos();
        junction.detect(type, state, SystemClock.elapsedRealtime());
        Diagnostic.lamp(Event.lamp_input, Result.observed, Reason.none, id, 0, type, state);
        update(id);
    }

    private boolean available() {
        return isAttachedToWindow() && getWindowVisibility() == VISIBLE && owner.getParent() instanceof View
                && ((View) owner.getParent()).isShown();
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences preferences, String key) {
        if (checkSession()) run();
    }
    @Override public void run() { update(SystemClock.elapsedRealtimeNanos()); }

    private static int hue(int lamp) { return lamp < 0 ? -lamp : lamp / 1000; }

    private void update(long id) {
        operation = id;
        removeCallbacks(this);
        showing = available();
        if (!showing) junction = new Junction();
        long now = SystemClock.elapsedRealtime();
        int policy = options.getInt("priority", 0);
        boolean seconds = options.getBoolean("clock", true);
        output = junction.read(now, policy, seconds);
        ((Display) owner).showSignals(hue(output[1]), hue(output[2]), hue(output[3]), output[0] != 0);
        long wait = junction.nextTick(now);
        if (wait > 0) postDelayed(this, wait);
        int[] source = junction.read(now, 2, true);
        int[] local = junction.read(now, 3, false);
        Diagnostic.lamp(Event.lamp_input, Result.observed, Reason.none, id, 4, policy, seconds ? 1 : 0,
                source[0], source[1], source[2], source[3], local[1], local[2], local[3],
                junction.mapReasons(now), junction.carReasons(now));
        Diagnostic.lamp(Event.lamp_submit, Result.requested, Reason.submitted_unobserved, id, output);
        sizeStrip();
        if (!owner.isShown() || conflict) Diagnostic.lamp(Event.lamp_draw, Result.skipped,
                conflict ? Reason.layout_capacity : Reason.not_visible, id, output);
        invalidate();
    }

    private boolean checkSession() {
        boolean visible = available();
        if (showing != visible) {
            sessionStart = System.currentTimeMillis();
            junction = new Junction();
            run();
        }
        return visible;
    }

    @Override public void onGlobalLayout() {
        if (!checkSession() || !owner.isShown()) return;
        boolean wasBlocked = conflict;
        sizeStrip();
        if (!wasBlocked && conflict) {
            Diagnostic.lamp(Event.lamp_draw, Result.skipped, Reason.layout_capacity, operation,
                    output[0], output[1], output[2], output[3], wrapping ? 1 : 0, span, extent);
        }
    }

    private boolean clear(int width, int height) {
        ViewGroup lane = (ViewGroup) owner.getParent();
        int left = (lane.getWidth() - width) / 2;
        int top = lane.getPaddingTop() + ((MarginLayoutParams) owner.getLayoutParams()).topMargin;
        if (left < lane.getPaddingLeft() || left + width > lane.getWidth() - lane.getPaddingRight()
                || top + height > lane.getHeight() - lane.getPaddingBottom()) return false;
        Rect other = new Rect();
        for (int index = 0; index < lane.getChildCount(); index++) {
            View sibling = lane.getChildAt(index);
            if (sibling == owner || !sibling.isShown() || sibling.getAlpha() <= 0) continue;
            sibling.getHitRect(other);
            if (!other.isEmpty() && other.intersects(left, top, left + width, top + height)) return false;
        }
        return true;
    }

    private void sizeStrip() {
        if (!(owner.getParent() instanceof ViewGroup)) return;
        int first = output[0] == 0 ? 1 : 0;
        for (int index = first; index < 4; index++) {
            int seconds = output[index] % 1000;
            digits[index] = seconds <= 0 ? 0 : seconds > 99 ? tripleWidth : pairWidth;
        }
        int compact = Junction.measure(first, diameter, separation, digits, true);
        int horizontal = Junction.measure(first, diameter, separation, digits, false);
        wrapping = horizontal > compact && !clear(horizontal, baseHeight);
        int width = wrapping ? compact : horizontal;
        int height = wrapping ? Math.max(baseHeight, diameter + line) : baseHeight;
        iconTop = (height - diameter - (wrapping ? line : 0)) / 2;
        boolean wasBlocked = conflict;
        conflict = !clear(width, height);
        owner.setAlpha(conflict ? 0 : 1);
        int cursor = separation;
        boolean changed = span != width || extent != height || wasBlocked != conflict;
        for (int index = first; index < 4; index++) {
            int cell = wrapping ? Math.max(diameter, digits[index]) : diameter + digits[index];
            int start = wrapping ? cursor + (cell - diameter) / 2 : cursor;
            changed |= start != offsets[index];
            offsets[index] = start;
            cursor += cell + separation;
        }
        span = width;
        extent = height;
        if (owner.getLayoutParams().height != height) {
            owner.getLayoutParams().height = height;
            owner.requestLayout();
        }
        if (changed) { drawn = 0; requestLayout(); invalidate(); }
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        int exact = MeasureSpec.makeMeasureSpec(diameter, MeasureSpec.EXACTLY);
        for (int index = 0; index < 3; index++) getChildAt(index).measure(exact, exact);
        setMeasuredDimension(resolveSize(span, widthSpec), resolveSize(extent, heightSpec));
    }

    @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        for (int slot = 1; slot <= 3; slot++)
            getChildAt(slot - 1).layout(offsets[slot], iconTop, offsets[slot] + diameter, iconTop + diameter);
    }

    @Override protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        for (int index = 0; index < 4; index++) {
            int color = hue(output[index]);
            if (color == 0) continue;
            int tint = color == 1 ? 0xffff4141 : color == 2 ? 0xffffbe12 : 0xff2cde59;
            if (index == 0) {
                int save = canvas.save();
                canvas.translate(offsets[0], iconTop);
                canvas.scale(diameter / 100f, diameter / 100f);
                ink.setStyle(Paint.Style.FILL);
                ink.setColor(tint);
                canvas.drawCircle(50, 50, 44, ink);
                ink.setStyle(Paint.Style.STROKE);
                ink.setStrokeWidth(10);
                ink.setColor(0xff050505);
                canvas.drawPath(arrow, ink);
                canvas.restoreToCount(save);
            }
            if (digits[index] == 0) continue;
            ink.setStyle(Paint.Style.FILL);
            ink.setColor(tint);
            float center = offsets[index] + (wrapping ? diameter * .5f : diameter + digits[index] * .5f);
            float baseline = iconTop + (wrapping ? diameter + line * .5f : diameter * .5f) - (ink.descent() + ink.ascent()) / 2;
            canvas.drawText(Integer.toString(output[index] % 1000), center, baseline, ink);
        }
        if (drawn != operation) {
            drawn = operation;
            Rect bounds = new Rect();
            boolean fits = getGlobalVisibleRect(bounds) && bounds.width() >= span && bounds.height() >= extent;
            Diagnostic.lamp(Event.lamp_draw, fits ? Result.observed : Result.skipped, fits ? Reason.none : Reason.clipped,
                    operation, output[0], output[1], output[2], output[3], wrapping ? 1 : 0, bounds.left, bounds.top, bounds.width(), bounds.height());
        }
    }
}
