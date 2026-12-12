package com.hozonauto.multiwindow.collection;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Rect;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.ref.WeakReference;

/** A visible, measured entry in the existing fault-card button row. Hidden when no safe slot fits. */
public final class NavCollectionButton extends TextView implements Runnable, View.OnClickListener,
        View.OnLongClickListener {
    private static WeakReference<NavCollectionButton> bound = new WeakReference<NavCollectionButton>(null);
    private final FrameLayout container;
    private boolean running;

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
        NavCollector.entryAvailable(false);
        running = false; removeCallbacks(this); super.onDetachedFromWindow();
    }

    public void run() {
        if (!running) return;
        try {
            String[] state = NavCollector.status();
            setText("采集\n" + state[0]);
            setContentDescription("采集" + state[0] + "，" + state[1] + "，仅驻车操作，长按查看详情");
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
        if (!locate(true)) return;
        NavCollector.toggle(); removeCallbacks(this); run();
        String[] state = NavCollector.status();
        Toast.makeText(getContext(), state[1], Toast.LENGTH_SHORT).show();
    }

    public boolean onLongClick(View view) {
        String[] state = NavCollector.status();
        Toast.makeText(getContext(), "采集" + state[0] + "：" + state[1] + "\n" + state[2], Toast.LENGTH_LONG).show();
        return true;
    }
}
