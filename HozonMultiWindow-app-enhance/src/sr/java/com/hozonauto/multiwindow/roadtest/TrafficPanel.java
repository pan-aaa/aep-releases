package com.hozonauto.multiwindow.roadtest;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Build;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.ArrayDeque;
import java.util.Arrays;

public final class TrafficPanel extends BroadcastReceiver implements View.OnAttachStateChangeListener,
        SharedPreferences.OnSharedPreferenceChangeListener, ViewTreeObserver.OnGlobalLayoutListener, Runnable {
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
    private int[] selected = new int[4];
    private boolean registered, active, below, blocked;
    private long request, session, opened, observed;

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
        try {
            IntentFilter filter = new IntentFilter(ACTION);
            if (Build.VERSION.SDK_INT >= 33) row.getContext().registerReceiver(this, filter, Context.RECEIVER_EXPORTED);
            else row.getContext().registerReceiver(this, filter);
            registered = true;
        } catch (RuntimeException failure) { record("register_failed"); }
        refresh("attach registered=" + registered);
    }

    @Override public void onViewDetachedFromWindow(View view) {
        prefs.unregisterOnSharedPreferenceChangeListener(this);
        row.getViewTreeObserver().removeOnGlobalLayoutListener(this);
        row.removeCallbacks(this);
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
            signals = new TrafficSignals();
            refresh("card_reset");
        }
        return visible;
    }

    @Override public void onGlobalLayout() {
        if (syncCard() && row.getVisibility() == View.VISIBLE) arrange();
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
        if (!syncCard()) return;
        signals.vehicle(direction, color, SystemClock.elapsedRealtime());
        refresh("car=" + direction + "/" + color);
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences store, String key) {
        if (syncCard()) refresh("setting");
    }
    @Override public void run() { refresh("timer"); }

    private void refresh(String source) {
        row.removeCallbacks(this);
        active = visibleCard();
        if (active && current.get() != this) current = new WeakReference<>(this);
        if (!active) { signals = new TrafficSignals(); opened = System.currentTimeMillis(); }
        long now = SystemClock.elapsedRealtime();
        int mode = prefs.getInt("mode", 0);
        boolean seconds = prefs.getBoolean("seconds", true);
        selected = signals.display(mode, seconds, now);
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
                + " submit=" + Arrays.toString(selected) + signals.decision(now));
        if (!row.isShown() || blocked) record("session=" + session + " id=" + id + " hidden="
                + (blocked ? "layout_conflict" : "host_or_empty"));
        row.invalidate();
    }

    public void drawn() {
        if (observed == request || !row.isShown() || blocked) return;
        observed = request;
        Rect rect = new Rect();
        boolean complete = row.getGlobalVisibleRect(rect) && rect.width() >= row.getWidth() && rect.height() >= row.getHeight();
        StringBuilder fields = new StringBuilder();
        for (int slot = 0; slot < cells.length; slot++) {
            if (cells[slot].getVisibility() != View.VISIBLE) continue;
            fields.append(slot).append('=').append(selected[slot]).append('/');
            if (labels[slot].isShown()) fields.append(labels[slot].getText());
            fields.append(' ');
        }
        record("session=" + session + " id=" + request + " draw=" + fields + " below=" + below
                + " complete=" + complete + " bounds=" + rect.toShortString() + " pixels=pending");
    }

    private boolean fits(int width, int height) {
        ViewGroup parent = (ViewGroup) row.getParent();
        int left = (parent.getWidth() - width) / 2;
        int top = parent.getPaddingTop() + ((ViewGroup.MarginLayoutParams) row.getLayoutParams()).topMargin;
        Rect area = new Rect(left, top, left + width, top + height);
        if (area.left < parent.getPaddingLeft() || area.right > parent.getWidth() - parent.getPaddingRight()
                || area.bottom > parent.getHeight() - parent.getPaddingBottom()) return false;
        for (int index = 0; index < parent.getChildCount(); index++) {
            View peer = parent.getChildAt(index);
            if (peer == row || peer.getVisibility() != View.VISIBLE || peer.getAlpha() == 0 || peer.getWidth() == 0 || peer.getHeight() == 0) continue;
            Rect bounds = new Rect();
            peer.getHitRect(bounds);
            if (Rect.intersects(area, bounds)) return false;
        }
        return true;
    }

    private void arrange() {
        if (!(row.getParent() instanceof ViewGroup)) return;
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
        boolean priorLayout = below, priorConflict = blocked;
        below = extra != 0 && !fits(single, side);
        int height = side + (below ? extra : 0);
        blocked = !fits(below ? stacked : single, height);
        if (priorLayout != below || priorConflict != blocked) {
            observed = 0;
            record("session=" + session + " id=" + request + " layout below=" + below + " conflict=" + blocked + " size="
                    + (below ? stacked : single) + "x" + height);
        }
        row.setAlpha(blocked ? 0 : 1);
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
