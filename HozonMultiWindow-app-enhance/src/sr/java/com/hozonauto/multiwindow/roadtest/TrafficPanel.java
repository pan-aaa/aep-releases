package com.hozonauto.multiwindow.roadtest;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.ImageView;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;

public final class TrafficPanel extends BroadcastReceiver implements View.OnAttachStateChangeListener,
        SharedPreferences.OnSharedPreferenceChangeListener, ViewTreeObserver.OnGlobalLayoutListener,
        ViewTreeObserver.OnPreDrawListener, Runnable {
    public interface Host {
        void paintLight(int direction, int color);
        void finishLights(boolean turnBack);
    }

    private static final String ACTION = "io.github.netamade.HMI_TRAFFIC_LIGHT";
    private static final int[] COLORS = {0, 0xffff4848, 0xffffbf22, 0xff27db56};
    private static final ArrayDeque<String> RECENT = new ArrayDeque<>();
    private static WeakReference<TrafficPanel> current = new WeakReference<>(null);
    private static int discarded;
    private final LinearLayout row;
    private final LinearLayout[] cells = new LinearLayout[4];
    private final TextView[] labels = new TextView[4];
    private final int side, gap;
    private final float digitWidth;
    private final BackArrow turn;
    private final SharedPreferences prefs;
    private TrafficSignals signals = new TrafficSignals();
    private VehicleSource vehicleSource;
    private int[] selected = new int[4];
    private boolean registered, active, below, blocked;
    private long request, session, opened, observed;
    private float baseTranslation, appliedShift, writtenTranslation = Float.NaN;
    private float baseAlpha = 1, writtenAlpha = Float.NaN;
    private long layoutRevision, layoutLoggedAt;
    private long navigationReadAt;
    private int inspected, coalesced;
    private boolean contentLimit, layoutPending;
    private final Rect layoutClip = new Rect();
    private final Rect placedBounds = new Rect();
    private int placedTop, baselineTop;
    private long observedRevision = -1;
    private long preDrawLoggedAt;
    private String preDrawState = "";
    private String layoutState = "", layoutReason = "pending";
    private String navigationSnapshot = "nav=unknown";
    private final Runnable layoutCheck = new Runnable() {
        @Override public void run() {
            layoutPending = false;
            if (registered && active) arrange();
        }
    };

    public static String mapObservation() {
        TrafficPanel panel = current.get();
        if (panel == null || !panel.registered) return "地图增强灯态 · 未监听";
        if (!panel.visibleCard()) return "地图增强灯态 · 卡片未显示";
        return panel.signals.mapObservation(SystemClock.elapsedRealtime());
    }

    public static SharedPreferences settings(Context context) {
        return context.getSharedPreferences("sr_lights", Context.MODE_PRIVATE);
    }

    public static synchronized void record(String message) {
        try {
            String line = SystemClock.elapsedRealtime() + " " + message;
            if (RECENT.size() >= 160) { RECENT.removeFirst(); discarded++; }
            RECENT.addLast(line);
            RoadTestLog.ssLog("sr_lights", line);
        } catch (RuntimeException ignored) { }
    }

    public static synchronized String report() {
        StringBuilder text = new StringBuilder("SR lights EP32 " + RoadTestLog.srIdentity() + " discarded=" + discarded + "\n");
        for (String entry : RECENT) text.append(entry).append('\n');
        return text.toString();
    }

    public TrafficPanel(LinearLayout host) {
        row = host;
        Context context = host.getContext();
        prefs = settings(context);
        View[] lamps = {new BackArrow(context), row.getChildAt(0), row.getChildAt(1), row.getChildAt(2)};
        turn = (BackArrow) lamps[0];
        side = lamps[1].getLayoutParams().width;
        gap = ((LinearLayout.LayoutParams) lamps[1].getLayoutParams()).leftMargin;
        row.removeAllViews();
        for (int slot = 0; slot < 4; slot++) {
            LinearLayout cell = cells[slot] = new LinearLayout(context);
            cell.setGravity(Gravity.CENTER);
            cell.addView(lamps[slot], new LinearLayout.LayoutParams(side, side));
            TextView label = labels[slot] = new TextView(context);
            label.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, side * 0.48f);
            label.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            label.setGravity(Gravity.CENTER);
            label.setIncludeFontPadding(false);
            label.setSingleLine(true);
            label.setVisibility(View.GONE);
            cell.addView(label, -2, -2);
            row.addView(cell, -2, -2);
        }
        cells[0].setVisibility(View.GONE);
        Paint font = labels[0].getPaint();
        float widest = 0;
        for (int digit = 0; digit <= 9; digit++) widest = Math.max(widest, font.measureText(Integer.toString(digit)));
        digitWidth = widest;
        row.addOnAttachStateChangeListener(this);
    }

    @Override public void onViewAttachedToWindow(View view) {
        session = SystemClock.elapsedRealtimeNanos();
        RoadTestLog.ssInitializeIdentity(row.getContext());
        opened = System.currentTimeMillis();
        prefs.registerOnSharedPreferenceChangeListener(this);
        row.getViewTreeObserver().addOnGlobalLayoutListener(this);
        row.getViewTreeObserver().addOnPreDrawListener(this);
        try {
            IntentFilter filter = new IntentFilter(ACTION);
            if (Build.VERSION.SDK_INT >= 33) row.getContext().registerReceiver(this, filter, Context.RECEIVER_EXPORTED);
            else row.getContext().registerReceiver(this, filter);
            registered = true;
        } catch (RuntimeException failure) { record("register_failed"); }
        refresh("attach registered=" + registered);
        vehicleSource = new VehicleSource();
        vehicleSource.start();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        if (vehicleSource != null) vehicleSource.close();
        vehicleSource = null;
        prefs.unregisterOnSharedPreferenceChangeListener(this);
        row.getViewTreeObserver().removeOnGlobalLayoutListener(this);
        row.getViewTreeObserver().removeOnPreDrawListener(this);
        row.removeCallbacks(this);
        row.removeCallbacks(layoutCheck);
        layoutPending = false;
        if (Float.compare(row.getTranslationY(), writtenTranslation) == 0) row.setTranslationY(baseTranslation);
        if (Float.compare(row.getAlpha(), writtenAlpha) == 0) row.setAlpha(baseAlpha);
        appliedShift = 0;
        writtenTranslation = Float.NaN;
        writtenAlpha = Float.NaN;
        layoutState = "";
        if (registered) try { row.getContext().unregisterReceiver(this); }
        catch (RuntimeException failure) { record("unregister_failed"); }
        registered = active = false;
        if (current.get() == this) current.clear();
        signals = new TrafficSignals();
        record("session=" + session + " detach");
    }

    private boolean visibleCard() {
        return row.isAttachedToWindow() && row.getWindowVisibility() == View.VISIBLE
                && row.getParent() instanceof View && ((View) row.getParent()).isShown();
    }

    private boolean syncCard() {
        boolean visible = visibleCard();
        if (active != visible) {
            opened = System.currentTimeMillis();
            session = SystemClock.elapsedRealtimeNanos();
            signals.clearMap();
            refresh("card_reset");
            if (visible && vehicleSource != null) vehicleSource.restore("card_return");
        }
        return visible;
    }

    @Override public void onGlobalLayout() {
        if (syncCard() && row.getVisibility() == View.VISIBLE) arrange();
    }

    @Override public boolean onPreDraw() {
        if (syncCard() && row.getVisibility() == View.VISIBLE) arrange();
        preDrawTrace();
        return true;
    }

    @Override public void onReceive(Context context, Intent intent) {
        if (!registered || !ACTION.equals(intent.getAction()) || !syncCard()) return;
        try {
            if (intent.getIntExtra("KEY_TYPE", -1) != 60073) { record("reject=type"); return; }
            if (Build.VERSION.SDK_INT >= 34 && getSentFromPackage() != null
                    && !"com.hozonauto.launcher".equals(getSentFromPackage())) { record("reject=sender"); return; }
            long stamp = intent.getLongExtra("timestamp", 0);
            if (stamp < opened) { record("reject=prior_session"); return; }
            long wall = System.currentTimeMillis();
            boolean clear = intent.getBooleanExtra("clearLights", false) || intent.getBooleanExtra("EXTRA_CLEAR_LIGHTS", false);
            if (!signals.receive(intent.getStringExtra("lightsData"), intent.getIntExtra("lightsCount", -1), clear,
                    intent.getBooleanExtra("navigating", false), intent.getDoubleExtra("lon", 0), intent.getDoubleExtra("lat", 0),
                    stamp, wall, SystemClock.elapsedRealtime())) { record("reject=" + signals.reason); return; }
            refresh(signals.reason + " age=" + (wall - stamp));
        } catch (RuntimeException failure) { record("receive_failed"); }
    }

    public void vehicle(int direction, int color) {
        if (!row.isAttachedToWindow()) return;
        if (vehicleSource != null && vehicleSource.watching()) return;
        syncCard();
        signals.vehicle(direction, color, SystemClock.elapsedRealtime());
        refresh("car=" + direction + "/" + color + " input=oem_bridge");
    }

    private void property(int direction, int color, String reason) {
        syncCard();
        if (color < 0) signals.unavailable(direction);
        else signals.vehicle(direction, color, SystemClock.elapsedRealtime());
        refresh("car=" + direction + "/" + color + " input=property state=" + reason);
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences store, String key) {
        if (syncCard()) refresh("setting");
    }
    @Override public void run() { refresh("timer"); }

    private void refresh(String source) {
        row.removeCallbacks(this);
        active = visibleCard();
        if (active && current.get() != this) current = new WeakReference<>(this);
        if (!active) { signals.clearMap(); opened = System.currentTimeMillis(); }
        long now = SystemClock.elapsedRealtime();
        int mode = prefs.getInt("mode", 0);
        boolean seconds = prefs.getBoolean("seconds", true);
        selected = active ? signals.display(mode, seconds, now) : new int[4];
        long wait = signals.delay(now);
        if (wait > 0) row.postDelayed(this, wait);
        Host host = (Host) row;
        for (int slot = 0; slot < 4; slot++) {
            int value = selected[slot];
            int color = value < 0 ? -value : value / 1000;
            int number = Math.max(0, value % 1000);
            if (slot == 0) {
                turn.color = COLORS[color];
                turn.invalidate();
                cells[0].setVisibility(color == 0 ? View.GONE : View.VISIBLE);
            } else host.paintLight(slot == 3 ? 3 : 3 - slot, color);
            TextView label = labels[slot];
            label.setVisibility(number == 0 ? View.GONE : View.VISIBLE);
            if (number > 0) {
                label.setTextColor(COLORS[color]);
                label.setText(Integer.toString(number));
                int width = (int) Math.ceil(digitWidth * (number >= 100 ? 3 : 2)) + 2;
                label.setWidth(width);
            }
        }
        host.finishLights(selected[0] != 0);
        final long id = ++request;
        arrange();
        record("session=" + session + " id=" + id + " " + source + " mode=" + mode + " seconds=" + seconds
                + " map=" + Arrays.toString(signals.display(2, true, now)) + " car=" + Arrays.toString(signals.display(3, false, now))
                + " submit=" + Arrays.toString(selected) + " layout=" + layoutRevision + signals.decision(now));
        if (!row.isShown() || blocked) {
            boolean empty = selected[0] == 0 && selected[1] == 0 && selected[2] == 0 && selected[3] == 0;
            String cause = !active ? "card" : empty ? "empty" : !row.isShown() ? "host" : layoutReason;
            record("session=" + session + " id=" + id + " hidden=" + cause + " visibility=" + row.getVisibility()
                    + " window=" + row.getWindowVisibility() + " conflict=" + blocked);
        }
        row.invalidate();
    }

    public void drawn() {
        if (observed == request && observedRevision == layoutRevision) return;
        Rect rect = new Rect();
        boolean complete = row.getGlobalVisibleRect(rect) && rect.width() >= row.getWidth() && rect.height() >= row.getHeight();
        int alpha = effectiveAlpha(row);
        boolean pending = pendingLayout();
        boolean drawn = row.isShown() && !blocked && alpha > 0 && complete && !pending;
        observed = request;
        observedRevision = layoutRevision;
        StringBuilder fields = new StringBuilder();
        for (int slot = 0; slot < cells.length; slot++) {
            if (cells[slot].getVisibility() != View.VISIBLE) continue;
            fields.append(slot).append('=').append(selected[slot]).append('/');
            if (labels[slot].isShown()) fields.append(labels[slot].getText());
            fields.append(' ');
        }
        record("session=" + session + " id=" + request + " layout=" + layoutRevision + " draw=" + fields + " below=" + below
                + " complete=" + complete + " bounds=" + rect.toShortString() + " owner=" + ownerState()
                + " effectiveAlpha=" + alpha + " conflict=" + blocked + " pending=" + pending
                + " callback=dispatchDraw clip=" + layoutClip.toShortString()
                + " visibleWidth=" + rect.width() + " visibleHeight=" + rect.height()
                + " geometry=" + (drawn ? "observed" : "skipped") + " pixels=pending");
    }

    private static final class Obstacle {
        final View view;
        final Rect bounds;
        final int kind, depth, alpha;
        Obstacle(View content, Rect area, int contentKind, int level) {
            view = content; bounds = area; kind = contentKind; depth = level; alpha = effectiveAlpha(content);
        }
    }

    private static final class Placement {
        final Rect baseline;
        final Rect bounds;
        final ArrayList<Obstacle> steps = new ArrayList<>();
        int shift;
        int blocker = -1, failure = 4;
        String reason = "parent_boundary";
        boolean fits;
        Placement(Rect area) { baseline = new Rect(area); bounds = area; }
    }

    private boolean draws(Drawable drawable) {
        return drawable != null && drawable.isVisible() && drawable.getAlpha() > 0
                && drawable.getOpacity() != PixelFormat.TRANSPARENT;
    }

    private boolean draws(View view) {
        if (draws(view.getBackground()) || draws(view.getForeground())) return true;
        if (view instanceof ImageView) return draws(((ImageView) view).getDrawable());
        if (view instanceof TextView) {
            TextView text = (TextView) view;
            if (text.getText().length() > 0) return true;
            for (Drawable drawable : text.getCompoundDrawables()) if (draws(drawable)) return true;
            return false;
        }
        return view.getClass() != View.class && !view.willNotDraw();
    }

    private Rect contentBounds(View view, ViewGroup parent, boolean padding) {
        RectF area = padding
                ? new RectF(view.getPaddingLeft(), view.getPaddingTop(), view.getWidth() - view.getPaddingRight(),
                        view.getHeight() - view.getPaddingBottom())
                : new RectF(0, 0, view.getWidth(), view.getHeight());
        Rect clipping = view.getClipBounds();
        if (clipping != null && !area.intersect(new RectF(clipping))) return new Rect();
        View node = view;
        while (node != parent) {
            node.getMatrix().mapRect(area);
            if (!(node.getParent() instanceof View)) { contentLimit = true; return new Rect(); }
            View container = (View) node.getParent();
            area.offset(node.getLeft() - container.getScrollX(), node.getTop() - container.getScrollY());
            node = container;
        }
        Rect result = new Rect();
        if (Float.isNaN(area.left) || Float.isNaN(area.top) || Float.isNaN(area.right) || Float.isNaN(area.bottom)
                || Float.isInfinite(area.left) || Float.isInfinite(area.top)
                || Float.isInfinite(area.right) || Float.isInfinite(area.bottom)) contentLimit = true;
        else area.roundOut(result);
        return result;
    }

    private void collect(View view, ViewGroup parent, Rect clip, ArrayList<Obstacle> obstacles, int depth) {
        if (view == row || view.getVisibility() != View.VISIBLE || view.getAlpha() <= 0
                || view.getWidth() <= 0 || view.getHeight() <= 0 || clip.isEmpty()) return;
        if (++inspected > 128 || depth > 12) { contentLimit = true; return; }
        Rect bounds = contentBounds(view, parent, false);
        Rect visible = new Rect(bounds);
        if (visible.intersect(clip) && draws(view)) {
            int kind = draws(view.getBackground()) || draws(view.getForeground()) ? 1 : view instanceof ViewGroup ? 2 : 3;
            obstacles.add(new Obstacle(view, visible, kind, depth));
        }
        if (!(view instanceof ViewGroup)) return;
        ViewGroup group = (ViewGroup) view;
        Rect childClip = new Rect(clip);
        if ((group.getClipChildren() || group.getClipBounds() != null) && !childClip.intersect(bounds)) return;
        if (group.getClipToPadding() && !childClip.intersect(contentBounds(group, parent, true))) return;
        for (int index = 0; index < group.getChildCount() && !contentLimit; index++) {
            collect(group.getChildAt(index), parent, childClip, obstacles, depth + 1);
        }
    }

    private Placement findPosition(int width, int height, ViewGroup parent, Rect usable, ArrayList<Obstacle> obstacles) {
        ViewGroup.MarginLayoutParams params = (ViewGroup.MarginLayoutParams) row.getLayoutParams();
        RectF shape = new RectF(0, 0, width, height);
        row.getMatrix().mapRect(shape);
        int innerWidth = parent.getWidth() - parent.getPaddingLeft() - parent.getPaddingRight();
        shape.offset(parent.getPaddingLeft() + (innerWidth - width) / 2f - parent.getScrollX(),
                parent.getPaddingTop() + params.topMargin - parent.getScrollY() - appliedShift);
        Rect area = new Rect();
        shape.roundOut(area);
        Placement result = new Placement(area);
        if (contentLimit || usable.isEmpty() || area.isEmpty()) { result.reason = "geometry_unknown"; return result; }
        if (area.left < usable.left || area.right > usable.right) { result.failure = 1; result.reason = "width_boundary"; return result; }
        int origin = area.top;
        if (area.top < usable.top) area.offset(0, usable.top - area.top);
        for (int attempt = 0; attempt <= obstacles.size(); attempt++) {
            if (area.bottom > usable.bottom) { result.shift = area.top - origin; result.failure = 2; return result; }
            Obstacle collision = null;
            for (Obstacle obstacle : obstacles) {
                Rect reserved = new Rect(obstacle.bounds);
                reserved.inset(-Math.max(1, gap), -Math.max(1, gap));
                if (Rect.intersects(area, reserved)) { collision = obstacle; break; }
            }
            if (collision == null) {
                result.shift = area.top - origin;
                result.reason = result.shift == 0 ? "baseline" : "content_below";
                result.fits = true;
                result.failure = 0;
                return result;
            }
            result.blocker = obstacles.indexOf(collision);
            result.steps.add(collision);
            area.offset(0, collision.bounds.bottom + Math.max(1, gap) - area.top);
        }
        result.reason = "search_limit";
        result.failure = 3;
        return result;
    }

    private static int entryId(View view) {
        return view.getId() == View.NO_ID ? -1 : view.getId() & 0xffff;
    }

    private String buildIdentity() {
        String identity = RoadTestLog.srIdentity();
        return identity == null ? "unknown" : identity.substring(0, Math.min(512, identity.length()));
    }

    private static int effectiveAlpha(View view) {
        float alpha = 1;
        View node = view;
        while (true) {
            alpha *= node.getAlpha();
            if (!(node.getParent() instanceof View)) break;
            node = (View) node.getParent();
        }
        return Math.round(Math.max(0, Math.min(1, alpha)) * 1000);
    }

    private boolean pendingLayout() {
        return layoutPending || row.isLayoutRequested() || row.getParent() instanceof View
                && ((View) row.getParent()).isLayoutRequested();
    }

    private void preDrawTrace() {
        Rect rect = new Rect();
        boolean complete = row.getGlobalVisibleRect(rect) && rect.width() >= row.getWidth() && rect.height() >= row.getHeight();
        int alpha = effectiveAlpha(row);
        boolean pending = pendingLayout();
        String state = "baseTop=" + baselineTop + " placedTop=" + placedTop + " ownerTop=" + row.getTop()
                + " translationY=" + Math.round(row.getTranslationY()) + " effectiveAlpha=" + alpha
                + " visibility=" + row.getVisibility() + " width=" + row.getWidth() + " height=" + row.getHeight()
                + " isShown=" + row.isShown() + " conflict=" + blocked + " pending=" + pending
                + " complete=" + complete + " clip=" + layoutClip.toShortString() + " owner=" + ownerState();
        if (state.equals(preDrawState)) return;
        long now = SystemClock.elapsedRealtime();
        if (now - preDrawLoggedAt < 250) { coalesced++; return; }
        preDrawLoggedAt = now;
        preDrawState = state;
        String reason = blocked ? layoutReason : !row.isShown() ? "host_hidden" : alpha == 0 ? "alpha_hidden"
                : pending ? "layout_pending" : !complete ? "clipped" : "await_draw";
        record("session=" + session + " id=" + request + " layout=" + layoutRevision + " lamp_pre_draw schema=72 build="
                + buildIdentity() + " " + state + " status=" + (reason.equals("await_draw") ? "requested" : "skipped")
                + " reason=" + reason + " pixels=pending");
    }

    private String identity(View view) {
        String name = Integer.toHexString(view.getId());
        try { if (view.getId() != View.NO_ID) name = view.getResources().getResourceEntryName(view.getId()); }
        catch (android.content.res.Resources.NotFoundException ignored) { }
        String type = view.getClass().getSimpleName();
        return name.substring(0, Math.min(64, name.length())) + "/" + type.substring(0, Math.min(64, type.length()));
    }

    private String ownerState() {
        StringBuilder state = new StringBuilder();
        View node = row;
        for (int depth = 0; depth < 8; depth++) {
            state.append(depth).append(':').append(node.getVisibility()).append('/').append(node.getAlpha()).append(';');
            if (!(node.getParent() instanceof View)) break;
            node = (View) node.getParent();
        }
        return state.toString();
    }

    private String navigationState() {
        long now = SystemClock.elapsedRealtime();
        if (now - navigationReadAt < 250) return navigationSnapshot;
        navigationReadAt = now;
        try {
            Class<?> manager = Class.forName("com.hozonauto.maplibs.navi.manager.CardShowManager", false, row.getClass().getClassLoader());
            Object instance = manager.getMethod("getInstance").invoke(null);
            navigationSnapshot = "small=" + manager.getMethod("isSmallCard").invoke(instance)
                    + " tbt=" + manager.getMethod("isTbtShow").invoke(instance);
        } catch (ReflectiveOperationException | RuntimeException | LinkageError failure) { navigationSnapshot = "nav=unknown"; }
        return navigationSnapshot;
    }

    private void layoutTrace(ViewGroup parent, Rect usable, ArrayList<Obstacle> obstacles, Placement horizontal, Placement vertical, Placement chosen) {
        StringBuilder state = new StringBuilder("margin=").append(((ViewGroup.MarginLayoutParams) row.getLayoutParams()).topMargin)
                .append(' ').append(navigationState())
                .append(" baseTranslation=").append(baseTranslation).append(" usable=").append(usable.toShortString())
                .append(" candidate=").append(chosen.bounds.toShortString()).append(" shift=").append(appliedShift)
                .append(" below=").append(below).append(" reason=").append(layoutReason).append(" owner=").append(ownerState())
                .append(" contentLimit=").append(contentLimit);
        for (Obstacle obstacle : obstacles) state.append('|').append(identity(obstacle.view)).append(obstacle.bounds.toShortString());
        String signature = state.toString();
        if (signature.equals(layoutState)) return;
        long now = SystemClock.elapsedRealtime();
        if (now - layoutLoggedAt < 250) {
            coalesced++;
            if (!layoutPending) { layoutPending = true; row.postDelayed(layoutCheck, 250); }
            return;
        }
        layoutState = signature;
        layoutLoggedAt = now;
        observed = 0;
        String prefix = "session=" + session + " id=" + request + " layout=" + (++layoutRevision) + " lamp_layout ";
        int omitted = 0;
        for (int index = 0; index < obstacles.size(); index++) {
            if (index >= 6 && index != horizontal.blocker && (vertical == null || index != vertical.blocker)) omitted++;
        }
        record(prefix + "schema=71 build=" + buildIdentity() + " " + navigationState()
                + " margin=" + ((ViewGroup.MarginLayoutParams) row.getLayoutParams()).topMargin
                + " baseTranslation=" + baseTranslation + " usable=" + usable.toShortString()
                + " baseline=" + chosen.baseline.toShortString() + " candidate=" + chosen.bounds.toShortString()
                + " offset=" + appliedShift + " below=" + below
                + " baseTop=" + baselineTop + " placedTop=" + (blocked ? -1 : placedTop)
                + " width=" + chosen.bounds.width() + " height=" + chosen.bounds.height()
                + " wrapping=" + below + " conflict=" + blocked + " obstacleCount=" + obstacles.size()
                + " overflow=" + contentLimit + " laneWidth=" + parent.getWidth() + " laneHeight=" + parent.getHeight()
                + " omittedLowerBound=" + omitted
                + " result=" + (blocked ? "hidden_no_space" : appliedShift == 0 ? "baseline_restored" : "moved_below")
                + " reason=" + layoutReason + " contentLimit=" + contentLimit + " inspected=" + inspected
                + " coalesced=" + coalesced + " owner=" + ownerState() + " pixels=pending");
        coalesced = 0;
        record(prefix + "schema=73 horizontalTop=" + (horizontal.fits ? horizontal.bounds.top : -1)
                + " compactTop=" + (vertical != null && vertical.fits ? vertical.bounds.top : -1)
                + " horizontalBlocker=" + horizontal.blocker + " compactBlocker=" + (vertical == null ? -1 : vertical.blocker)
                + " horizontalFailure=" + horizontal.failure + " compactFailure=" + (vertical == null ? 0 : vertical.failure)
                + " clipLeft=" + usable.left + " clipTop=" + usable.top + " clipRight=" + usable.right + " clipBottom=" + usable.bottom);
        for (int index = 0; index < obstacles.size(); index++) {
            if (index >= 6 && index != horizontal.blocker && (vertical == null || index != vertical.blocker)) continue;
            Obstacle obstacle = obstacles.get(index);
            View container = obstacle.view.getParent() instanceof View ? (View) obstacle.view.getParent() : parent;
            record(prefix + "schema=70 kind=" + obstacle.kind + " entry=" + entryId(obstacle.view)
                    + " left=" + obstacle.bounds.left + " top=" + obstacle.bounds.top
                    + " right=" + obstacle.bounds.right + " bottom=" + obstacle.bounds.bottom
                    + " parentId=" + entryId(container) + " effectiveAlpha=" + obstacle.alpha
                    + " depth=" + obstacle.depth + " index=" + index + " content=" + identity(obstacle.view)
                    + " parent=" + identity(container) + " visibility=" + obstacle.view.getVisibility());
        }
        Placement[] candidates = vertical == null ? new Placement[]{horizontal} : new Placement[]{horizontal, vertical};
        for (int candidate = 0; candidate < candidates.length; candidate++) {
            Placement placement = candidates[candidate];
            record(prefix + "trial=" + candidate + " fits=" + placement.fits + " baseline=" + placement.baseline.toShortString()
                    + " bounds=" + placement.bounds.toShortString()
                    + " shift=" + placement.shift + " reason=" + placement.reason);
            int stepCount = placement.steps.size();
            record(prefix + "trial=" + candidate + " stepCount=" + stepCount + " omittedSteps=" + Math.max(0, stepCount - 7));
            for (int step = 0; step < stepCount; step++) {
                if (step >= 6 && step != stepCount - 1) continue;
                Obstacle obstacle = placement.steps.get(step);
                record(prefix + "trial=" + candidate + " step=" + step + " move_below=" + identity(obstacle.view)
                        + " blocker=" + obstacles.indexOf(obstacle) + " bounds=" + obstacle.bounds.toShortString()
                        + " clearance=" + Math.max(1, gap));
            }
        }
        row.invalidate();
    }

    private void arrange() {
        if (!(row.getParent() instanceof ViewGroup) || !(row.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) return;
        ViewGroup parent = (ViewGroup) row.getParent();
        if (Float.compare(row.getTranslationY(), writtenTranslation) != 0) {
            baseTranslation = row.getTranslationY();
            appliedShift = 0;
        }
        if (Float.compare(row.getAlpha(), writtenAlpha) != 0) baseAlpha = row.getAlpha();
        Rect usable = new Rect(parent.getPaddingLeft(), parent.getPaddingTop(),
                parent.getWidth() - parent.getPaddingRight(), parent.getHeight() - parent.getPaddingBottom());
        ArrayList<Obstacle> obstacles = new ArrayList<>();
        inspected = 0;
        contentLimit = false;
        Rect visibleParent = new Rect();
        if (!parent.getLocalVisibleRect(visibleParent)) { usable.setEmpty(); contentLimit = true; }
        else {
            visibleParent.offset(-parent.getScrollX(), -parent.getScrollY());
            if (!usable.intersect(visibleParent)) { usable.setEmpty(); contentLimit = true; }
        }
        layoutClip.set(usable);
        for (int index = 0; index < parent.getChildCount() && !contentLimit; index++) {
            collect(parent.getChildAt(index), parent, usable, obstacles, 0);
        }
        int start = selected[0] == 0 ? 1 : 0;
        int[] widths = new int[4];
        int extra = 0;
        for (int slot = start; slot < 4; slot++) {
            TextView label = labels[slot];
            if (label.getVisibility() == View.VISIBLE) {
                label.measure(0, 0);
                widths[slot] = label.getMeasuredWidth();
                extra = Math.max(extra, label.getMeasuredHeight());
            }
        }
        int single = TrafficSignals.span(side, gap, start == 0, widths, false);
        int stacked = TrafficSignals.span(side, gap, start == 0, widths, true);
        Placement horizontal = findPosition(single, side, parent, usable, obstacles);
        Placement vertical = extra == 0 ? null : findPosition(stacked, side + extra, parent, usable, obstacles);
        below = vertical != null && vertical.fits && (!horizontal.fits || vertical.shift < horizontal.shift);
        Placement chosen = below ? vertical : horizontal;
        baselineTop = chosen.baseline.top;
        placedTop = chosen.bounds.top;
        placedBounds.set(chosen.bounds);
        int height = side + (below ? extra : 0);
        blocked = !chosen.fits;
        layoutReason = chosen.reason;
        appliedShift = blocked ? 0 : chosen.shift;
        writtenTranslation = baseTranslation + appliedShift;
        if (Float.compare(row.getTranslationY(), writtenTranslation) != 0) row.setTranslationY(writtenTranslation);
        writtenAlpha = blocked ? 0 : baseAlpha;
        if (Float.compare(row.getAlpha(), writtenAlpha) != 0) row.setAlpha(writtenAlpha);
        for (int slot = start; slot < 4; slot++) {
            LinearLayout cell = cells[slot];
            cell.setOrientation(below ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams params = (LinearLayout.LayoutParams) cell.getLayoutParams();
            int trailing = slot == 3 ? gap : 0;
            if (params.leftMargin != gap || params.rightMargin != trailing) {
                params.leftMargin = gap;
                params.rightMargin = trailing;
                cell.setLayoutParams(params);
            }
        }
        ViewGroup.LayoutParams params = row.getLayoutParams();
        if (params.height != height) { params.height = height; row.setLayoutParams(params); }
        layoutTrace(parent, usable, obstacles, horizontal, vertical, chosen);
    }

    private final class VehicleSource implements InvocationHandler, Runnable {
        private static final int STRAIGHT = 0x21400816, TURN = 0x26400817;
        private final long[] revisions = new long[4];
        private final int[] delivered = {-2, -2, -2, -2};
        private final String[] inputs = new String[4];
        private Object connection, listener;
        private Class<?> service, callbacks;
        private boolean opened = true, subscribed, connected = true, working;
        private long generation, reads, duplicates;
        private String pending;

        private void trace(String fields) {
            record("session=" + session + " car_source generation=" + generation + " " + fields);
        }

        synchronized boolean watching() { return subscribed; }

        synchronized void start() {
            try {
                ClassLoader loader = TrafficPanel.class.getClassLoader();
                service = Class.forName("com.hozonauto.commonbase.carservice.connect.CarServiceConnection", true, loader);
                callbacks = Class.forName("com.hozonauto.libs.carmanager.CarServiceListener", true, loader);
                connection = service.getMethod("getInstance").invoke(null);
                listener = Proxy.newProxyInstance(loader, new Class<?>[]{callbacks}, this);
                subscribed = Boolean.TRUE.equals(service.getMethod("addListener", callbacks).invoke(connection, listener));
                trace("listen=" + subscribed + " policy=property");
                if (subscribed) restore("attach");
            } catch (ReflectiveOperationException | RuntimeException | LinkageError failure) {
                trace("listen_failed=" + failure.getClass().getSimpleName() + " fallback=oem_bridge");
            }
        }

        synchronized void close() {
            opened = false;
            generation++;
            pending = null;
            if (subscribed) try {
                boolean removed = Boolean.TRUE.equals(service.getMethod("removeListener", callbacks).invoke(connection, listener));
                trace("unlisten=" + removed);
            } catch (ReflectiveOperationException | RuntimeException failure) { trace("unlisten_failed"); }
            subscribed = false;
        }

        synchronized void restore(String reason) {
            if (!opened || !subscribed || !connected) return;
            pending = reason;
            if (working) return;
            working = true;
            try { new Thread(this, "TsrPropertyRead").start(); }
            catch (RuntimeException failure) { working = false; trace("read_start_failed"); }
        }

        private int direction(int property, int area) {
            if (property == STRAIGHT && area == 0) return 1;
            if (property == TURN && area == 1) return 2;
            if (property == TURN && area == 4) return 3;
            return 0;
        }

        private int number(Object value, String method) throws ReflectiveOperationException {
            return ((Integer) value.getClass().getMethod(method).invoke(value)).intValue();
        }

        private final class Reading {
            final int color;
            final String state;
            Reading(int value, String reason) { color = value; state = reason; }
        }

        private Reading decode(Object value, int direction) throws ReflectiveOperationException {
            if (value == null) return new Reading(-1, "missing");
            int status = number(value, "getStatus");
            if (status != 0) return new Reading(-1, "unavailable status=" + status);
            if (direction(number(value, "getPropertyId"), number(value, "getAreaId")) != direction)
                return new Reading(-1, "wrong_property");
            Object raw = value.getClass().getMethod("getValue").invoke(value);
            if (!(raw instanceof Integer)) return new Reading(-1, "wrong_type");
            int color = (Integer) raw;
            return new Reading(color >= 0 && color <= 3 ? color : -1,
                    (color >= 0 && color <= 3 ? "available" : "out_of_range") + " raw=" + color);
        }

        private void publish(final int direction, final int value, final String reason) {
            final long epoch = generation, revision = ++revisions[direction];
            row.post(new Runnable() {
                @Override public void run() {
                    synchronized (VehicleSource.this) {
                        if (!opened || generation != epoch || revisions[direction] != revision) return;
                        if (delivered[direction] == value) {
                            if (++duplicates % 64 == 0) trace("duplicates=" + duplicates);
                            return;
                        }
                        delivered[direction] = value;
                    }
                    property(direction, value, reason);
                }
            });
        }

        @Override public synchronized Object invoke(Object proxy, Method method, Object[] args) {
            String name = method.getName();
            if ("equals".equals(name)) return proxy == args[0];
            if ("hashCode".equals(name)) return java.lang.System.identityHashCode(proxy);
            if ("toString".equals(name)) return "TsrPropertyListener";
            if (!opened) return null;
            if ("onDisconnect".equals(name)) {
                connected = false; generation++; pending = null;
                trace("disconnected");
                for (int direction = 1; direction <= 3; direction++) publish(direction, -1, "disconnected");
            } else if ("onConnectSuccess".equals(name)) {
                connected = true;
                trace("connected");
                restore("reconnect");
            } else if (connected && "onErrorEvent".equals(name)) {
                int direction = direction((Integer) args[0], (Integer) args[1]);
                if (direction != 0) {
                    trace("property_error direction=" + direction);
                    publish(direction, -1, "property_error");
                }
            } else if (connected && "onChangeEvent".equals(name) && args[0] != null) {
                int direction = 0;
                try {
                    direction = direction(number(args[0], "getPropertyId"), number(args[0], "getAreaId"));
                    if (direction != 0) {
                        Reading reading = decode(args[0], direction);
                        if (!reading.state.equals(inputs[direction])) {
                            trace("event direction=" + direction + " " + reading.state);
                            inputs[direction] = reading.state;
                        }
                        publish(direction, reading.color, "change " + reading.state);
                    }
                } catch (ReflectiveOperationException | RuntimeException failure) {
                    if (direction != 0) publish(direction, -1, "decode_failed");
                    trace("event_decode_failed=" + failure.getClass().getSimpleName());
                }
            }
            return null;
        }

        @Override public void run() {
            while (true) {
                final long epoch, request;
                final long[] versions;
                final String reason;
                synchronized (this) {
                    if (!opened || !connected || pending == null) { working = false; return; }
                    reason = pending; pending = null;
                    epoch = generation; request = ++reads; versions = revisions.clone();
                    trace("read=" + request + " begin=" + reason);
                }
                int[] values = {-1, -1, -1, -1};
                String[] states = {"", "manager_missing", "manager_missing", "manager_missing"};
                try {
                    Object manager = service.getMethod("getCarPropertyManager").invoke(connection);
                    if (manager != null) {
                        Method read = manager.getClass().getMethod("getProperty", int.class, int.class);
                        for (int direction = 1; direction <= 3; direction++) {
                            try {
                                int property = direction == 1 ? STRAIGHT : TURN;
                                int area = direction == 1 ? 0 : direction == 2 ? 1 : 4;
                                Reading reading = decode(read.invoke(manager, property, area), direction);
                                values[direction] = reading.color;
                                states[direction] = reading.state;
                            } catch (ReflectiveOperationException | RuntimeException failure) { states[direction] = "read_failed"; }
                        }
                    }
                } catch (ReflectiveOperationException | RuntimeException failure) { Arrays.fill(states, "manager_failed"); }
                synchronized (this) {
                    int superseded = 0;
                    for (int direction = 1; direction <= 3; direction++) {
                        if (!opened || !connected || generation != epoch || revisions[direction] != versions[direction])
                            superseded |= 1 << direction;
                        else publish(direction, values[direction], states[direction] + " read=" + request);
                    }
                    trace("read=" + request + " end=" + reason + " values=" + Arrays.toString(values)
                            + " states=" + Arrays.toString(states) + " superseded=" + superseded + " duplicates=" + duplicates);
                }
            }
        }
    }

    private static final class BackArrow extends View {
        final Paint brush = new Paint(Paint.ANTI_ALIAS_FLAG);
        int color;
        BackArrow(Context context) { super(context); setContentDescription("掉头"); }
        @Override protected void onDraw(Canvas canvas) {
            canvas.scale(getWidth() / 72f, getHeight() / 72f);
            brush.setStyle(Paint.Style.FILL);
            brush.setColor(color);
            canvas.drawCircle(36, 36, 31, brush);
            brush.setStyle(Paint.Style.STROKE);
            brush.setStrokeWidth(7);
            brush.setColor(0xff101010);
            canvas.drawArc(23, 17, 49, 43, 180, 180, false, brush);
            canvas.drawLine(49, 30, 49, 55, brush);
            canvas.drawLine(23, 30, 23, 47, brush);
            canvas.drawLine(12, 36, 25, 49, brush);
            canvas.drawLine(34, 36, 21, 49, brush);
        }
    }
}
