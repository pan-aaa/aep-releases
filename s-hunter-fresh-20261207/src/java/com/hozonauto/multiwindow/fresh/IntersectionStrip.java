package com.hozonauto.multiwindow.fresh;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Build;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.ArrayList;
import com.hozonauto.multiwindow.fresh.Diagnostic.Event;
import com.hozonauto.multiwindow.fresh.Diagnostic.Reason;
import com.hozonauto.multiwindow.fresh.Diagnostic.Result;

public final class IntersectionStrip extends ViewGroup implements Runnable, ViewTreeObserver.OnGlobalLayoutListener,
        ViewTreeObserver.OnPreDrawListener,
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
    private final ArrayList<Obstacle> obstacles = new ArrayList<>();
    private final Point laneOrigin = new Point();
    private final Rect laneClip = new Rect();
    private int[] output = new int[4];
    private int span, extent, baseHeight, iconTop;
    private int baseTop, placedTop, visited, layoutRevision, visibilityRevision = -1, drawnRevision = -1;
    private int layoutSignature;
    private int searchBlocker, searchFailure;
    private boolean obstacleOverflow;
    private boolean listening, wrapping, conflict, showing;
    private long operation, drawn, sessionStart, visibilityOperation = -1;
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
        getViewTreeObserver().addOnPreDrawListener(this);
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
        getViewTreeObserver().removeOnPreDrawListener(this);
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
        if (!owner.isShown()) {
            int signal = (output[0] | output[1] | output[2] | output[3]) == 0 ? 0 : 1;
            Diagnostic.lamp(Event.lamp_draw, Result.skipped, Reason.not_visible, id,
                    output[0], output[1], output[2], output[3], signal, owner.getVisibility(),
                    owner.getWindowVisibility(), showing ? 1 : 0, conflict ? 1 : 0);
        } else if (conflict) {
            Diagnostic.lamp(Event.lamp_draw, Result.skipped, Reason.layout_capacity, id, output);
        }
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

    private static final class Obstacle {
        final Rect bounds;
        final int id, parentId, kind, depth, alpha;
        Obstacle(View view, Rect area, int type, int level) {
            bounds = area;
            id = view.getId() == NO_ID ? -1 : view.getId() & 0xffff;
            parentId = view.getParent() instanceof View ? ((View) view.getParent()).getId() : NO_ID;
            kind = type;
            depth = level;
            alpha = effectiveAlpha(view);
        }
    }

    private static int effectiveAlpha(View view) {
        float alpha = 1;
        while (view != null) {
            if (view.getVisibility() != VISIBLE) return 0;
            alpha *= view.getAlpha();
            view = view.getParent() instanceof View ? (View) view.getParent() : null;
        }
        return Math.round(alpha * 1000);
    }

    private void collectObstacle(View view, int depth) {
        if (!view.isShown() || effectiveAlpha(view) == 0 || view.getWidth() <= 0 || view.getHeight() <= 0) return;
        if (++visited > 128 || depth > 12) { obstacleOverflow = true; return; }
        Rect area = new Rect();
        if (!view.getGlobalVisibleRect(area)) return;
        area.offset(-laneOrigin.x, -laneOrigin.y);
        if (!area.intersect(laneClip)) return;
        boolean backdrop = view.getBackground() != null && view.getBackground().getAlpha() > 0
                || view.getForeground() != null && view.getForeground().getAlpha() > 0;
        if (view instanceof ViewGroup && !backdrop && view.willNotDraw()) {
            ViewGroup group = (ViewGroup) view;
            for (int index = 0; index < group.getChildCount() && !obstacleOverflow; index++)
                collectObstacle(group.getChildAt(index), depth + 1);
            return;
        }
        if (!backdrop && view instanceof TextView && ((TextView) view).getText().length() == 0) return;
        if (!backdrop && view instanceof ImageView && ((ImageView) view).getDrawable() == null) return;
        obstacles.add(new Obstacle(view, area, backdrop ? 1 : view instanceof ViewGroup ? 2 : 3, depth));
    }

    private int position(ViewGroup lane, int width, int height) {
        searchBlocker = -1;
        searchFailure = 0;
        if (obstacleOverflow || width <= 0 || height <= 0) { searchFailure = 4; return -1; }
        int left = (lane.getWidth() - width) / 2;
        if (left < laneClip.left || left + width > laneClip.right) { searchFailure = 1; return -1; }
        int top = Math.max(baseTop, laneClip.top);
        int gap = Math.max(1, Math.round(getResources().getDisplayMetrics().density * 4));
        for (int attempt = 0; attempt <= obstacles.size(); attempt++) {
            if (top + height > laneClip.bottom) { searchFailure = 2; return -1; }
            int next = top;
            for (int index = 0; index < obstacles.size(); index++) {
                Rect area = obstacles.get(index).bounds;
                if (left < area.right + gap && left + width > area.left - gap
                        && top < area.bottom + gap && top + height > area.top - gap && area.bottom + gap > next) {
                    next = Math.max(next, area.bottom + gap);
                    searchBlocker = index;
                }
            }
            if (next == top) return top;
            top = next;
        }
        searchFailure = 3;
        return -1;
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
        ViewGroup lane = (ViewGroup) owner.getParent();
        baseTop = lane.getPaddingTop() + ((MarginLayoutParams) owner.getLayoutParams()).topMargin;
        obstacles.clear();
        visited = 0;
        obstacleOverflow = !lane.getGlobalVisibleRect(laneClip, laneOrigin);
        laneClip.offset(-laneOrigin.x, -laneOrigin.y);
        if (!laneClip.intersect(lane.getPaddingLeft(), lane.getPaddingTop(),
                lane.getWidth() - lane.getPaddingRight(), lane.getHeight() - lane.getPaddingBottom()))
            obstacleOverflow = true;
        for (int index = 0; index < lane.getChildCount() && !obstacleOverflow; index++)
            if (lane.getChildAt(index) != owner) collectObstacle(lane.getChildAt(index), 0);
        int horizontalTop = position(lane, horizontal, baseHeight);
        int horizontalBlocker = searchBlocker, horizontalFailure = searchFailure;
        int compactHeight = Math.max(baseHeight, diameter + line);
        int compactTop = horizontal > compact ? position(lane, compact, compactHeight) : -1;
        int compactBlocker = horizontal > compact ? searchBlocker : -1;
        int compactFailure = horizontal > compact ? searchFailure : 0;
        wrapping = horizontal > compact && compactTop >= 0 && (horizontalTop < 0 || compactTop < horizontalTop);
        int width = wrapping ? compact : horizontal;
        int height = wrapping ? Math.max(baseHeight, diameter + line) : baseHeight;
        iconTop = (height - diameter - (wrapping ? line : 0)) / 2;
        boolean wasBlocked = conflict;
        int target = wrapping ? compactTop : horizontalTop;
        conflict = target < 0;
        placedTop = conflict ? baseTop : target;
        float translation = placedTop - owner.getTop();
        if (owner.getTranslationY() != translation) owner.setTranslationY(translation);
        owner.setAlpha(conflict ? 0 : 1);
        int signature = width * 31 + height;
        signature = signature * 31 + baseTop;
        signature = signature * 31 + placedTop;
        signature = signature * 31 + (conflict ? 1 : 0);
        signature = signature * 31 + laneClip.hashCode();
        for (Obstacle obstacle : obstacles) signature = signature * 31 + obstacle.bounds.hashCode() + obstacle.id;
        if (signature != layoutSignature) {
            layoutSignature = signature;
            layoutRevision++;
            Diagnostic.lamp(Event.lamp_draw, Result.requested, Reason.submitted_unobserved, operation,
                    71, baseTop, placedTop, width, height, wrapping ? 1 : 0, conflict ? 1 : 0,
                    obstacles.size(), obstacleOverflow ? 1 : 0, lane.getWidth(), lane.getHeight(), Math.max(0, obstacles.size() - 8));
            Diagnostic.lamp(Event.lamp_draw, Result.requested, Reason.submitted_unobserved, operation,
                    73, horizontalTop, compactTop, horizontalBlocker, compactBlocker, horizontalFailure, compactFailure,
                    laneClip.left, laneClip.top, laneClip.right, laneClip.bottom);
            for (int index = 0; index < obstacles.size(); index++) {
                if (index >= 6 && index != horizontalBlocker && index != compactBlocker) continue;
                Obstacle obstacle = obstacles.get(index);
                Rect area = obstacle.bounds;
                Diagnostic.lamp(Event.lamp_draw, Result.requested, Reason.submitted_unobserved, operation,
                        70, obstacle.kind, obstacle.id, area.left, area.top, area.right, area.bottom,
                        obstacle.parentId == NO_ID ? -1 : obstacle.parentId & 0xffff, obstacle.alpha, obstacle.depth, index);
            }
        }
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

    @Override public boolean onPreDraw() {
        if (visibilityOperation == operation && visibilityRevision == layoutRevision) return true;
        visibilityOperation = operation;
        visibilityRevision = layoutRevision;
        int alpha = effectiveAlpha(owner);
        boolean pending = owner.isLayoutRequested() || isLayoutRequested();
        Reason reason = !owner.isShown() || alpha == 0 && !conflict ? Reason.not_visible
                : conflict ? Reason.layout_capacity : pending ? Reason.submitted_unobserved : Reason.none;
        Diagnostic.lamp(Event.lamp_draw, reason == Reason.none ? Result.requested : Result.skipped, reason, operation,
                72, baseTop, placedTop, owner.getTop(), Math.round(owner.getTranslationY()), alpha,
                owner.getVisibility(), owner.getWidth(), owner.getHeight(), owner.isShown() ? 1 : 0,
                conflict ? 1 : 0, pending ? 1 : 0);
        return true;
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
        if (drawn != operation || drawnRevision != layoutRevision) {
            drawn = operation;
            drawnRevision = layoutRevision;
            Rect bounds = new Rect();
            int alpha = effectiveAlpha(owner);
            boolean fits = getGlobalVisibleRect(bounds) && bounds.width() >= span && bounds.height() >= extent;
            Reason reason = conflict ? Reason.layout_capacity : !owner.isShown() || alpha == 0 ? Reason.not_visible
                    : !fits ? Reason.clipped : owner.isLayoutRequested() || isLayoutRequested() ? Reason.submitted_unobserved : Reason.none;
            Diagnostic.lamp(Event.lamp_draw, reason == Reason.none ? Result.observed : Result.skipped, reason,
                    operation, output[0], output[1], output[2], output[3], wrapping ? 1 : 0, bounds.left, bounds.top,
                    bounds.width(), bounds.height(), alpha, conflict ? 1 : 0, layoutRevision);
        }
    }
}
