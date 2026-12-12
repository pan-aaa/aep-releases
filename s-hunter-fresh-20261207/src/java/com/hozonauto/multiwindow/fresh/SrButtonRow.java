package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import java.util.Arrays;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

public final class SrButtonRow extends ViewGroup {
    private SrNaming.NamingButton naming;
    private int occupied, gap, diameter, mask, required, itemCount;
    private int[] measuredState;
    private int[] drawnState;
    private long generation;
    private boolean capacity;
    private final Rect visible = new Rect();
    private final Point origin = new Point();

    public SrButtonRow(Context context, AttributeSet attrs) {
        super(context, attrs);
        setClickable(false);
        setFocusable(false);
        setClipChildren(true);
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        for (int index = 0; index < getChildCount(); index++) {
            View child = getChildAt(index);
            if (child instanceof SrNaming.NamingButton) naming = (SrNaming.NamingButton) child;
        }
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        occupied = gap = diameter = mask = 0;
        int count = 0, height = 0;
        for (int index = 0; index < getChildCount(); index++) {
            View child = getChildAt(index);
            if (child == naming || child.getVisibility() == GONE) continue;
            MarginLayoutParams params = (MarginLayoutParams) child.getLayoutParams();
            measureChild(child, widthSpec, heightSpec);
            int width = child.getMeasuredWidth();
            occupied += width;
            height = Math.max(height, child.getMeasuredHeight());
            diameter = Math.max(diameter, Math.min(width, child.getMeasuredHeight()));
            gap = Math.max(gap, Math.max(params.leftMargin, params.rightMargin));
            mask |= 1 << index;
            count++;
        }
        occupied += Math.max(0, count - 1) * gap;
        itemCount = count;
        required = occupied + (count == 0 ? 0 : gap) + diameter;
        int width = resolveSize(required + getPaddingLeft() + getPaddingRight(), widthSpec);
        int measuredHeight = resolveSize(height + getPaddingTop() + getPaddingBottom(), heightSpec);
        int available = width - getPaddingLeft() - getPaddingRight();
        capacity = naming != null && count > 0 && diameter > 0 && required <= available
                && diameter <= measuredHeight - getPaddingTop() - getPaddingBottom();
        if (naming != null) {
            naming.measure(MeasureSpec.makeMeasureSpec(diameter, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(diameter, MeasureSpec.EXACTLY));
        }
        setMeasuredDimension(width, measuredHeight);
        int[] state = { width, measuredHeight, available, required, occupied, diameter, gap, mask,
                count, capacity ? 1 : 0, getResources().getConfiguration().orientation,
                getResources().getDisplayMetrics().densityDpi };
        if (!Arrays.equals(state, measuredState)) {
            measuredState = state;
            generation++;
            drawnState = null;
            Diagnostic.srGeometry(Event.layout_measure, capacity ? Result.observed : Result.skipped,
                    capacity ? Reason.none : Reason.layout_capacity, generation, state);
        }
    }

    @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        if (naming != null) naming.setVisibility(capacity ? VISIBLE : INVISIBLE);
        int total = capacity ? required : occupied;
        int remaining = itemCount;
        int x = getPaddingLeft() + Math.max(0,
                (getWidth() - getPaddingLeft() - getPaddingRight() - total) / 2);
        for (int index = 0; index < getChildCount(); index++) {
            View child = getChildAt(index);
            if (child == naming || child.getVisibility() == GONE) continue;
            int y = (getHeight() - child.getMeasuredHeight()) / 2;
            child.layout(x, y, x + child.getMeasuredWidth(), y + child.getMeasuredHeight());
            x += child.getMeasuredWidth();
            remaining--;
            if (remaining > 0 || capacity) x += gap;
        }
        if (naming != null) {
            int y = (getHeight() - diameter) / 2;
            naming.layout(x, y, x + diameter, y + diameter);
        }
    }

    @Override protected void dispatchDraw(Canvas canvas) {
        boolean shown = capacity && naming != null && isShown() && getWindowVisibility() == VISIBLE;
        boolean full = shown && getGlobalVisibleRect(visible, origin)
                && visible.contains(origin.x + naming.getLeft(), origin.y + naming.getTop(),
                        origin.x + naming.getRight(), origin.y + naming.getBottom());
        super.dispatchDraw(canvas);
        int[] state = { getWidth(), getHeight(), naming == null ? 0 : naming.getLeft(),
                naming == null ? 0 : naming.getTop(), diameter, mask, full ? 1 : 0,
                visible.left, visible.top, visible.right, visible.bottom };
        if (!Arrays.equals(state, drawnState)) {
            drawnState = state;
            Diagnostic.srGeometry(Event.layout_draw, full ? Result.observed : Result.skipped,
                    !capacity ? Reason.layout_capacity : !shown ? Reason.not_visible : full ? Reason.none : Reason.clipped,
                    generation, state);
        }
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Diagnostic.initialize(getContext());
        requestLayout();
    }

    @Override protected void onDetachedFromWindow() {
        Diagnostic.srGeometry(Event.layout_visibility, Result.skipped, Reason.stale_parent, generation,
                new int[] { mask, 0 });
        drawnState = measuredState = null;
        if (naming != null) naming.setPressed(false);
        super.onDetachedFromWindow();
    }

    @Override protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        drawnState = null;
    }

    @Override protected void onConfigurationChanged(Configuration config) {
        super.onConfigurationChanged(config);
        measuredState = null;
        requestLayout();
    }

    @Override public LayoutParams generateLayoutParams(AttributeSet attrs) {
        return new MarginLayoutParams(getContext(), attrs);
    }

    @Override protected LayoutParams generateDefaultLayoutParams() {
        return new MarginLayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
    }

    @Override protected LayoutParams generateLayoutParams(LayoutParams params) {
        return new MarginLayoutParams(params);
    }

    @Override protected boolean checkLayoutParams(LayoutParams params) {
        return params instanceof MarginLayoutParams;
    }
}
