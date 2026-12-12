package com.hozonauto.netahome.dockcard.media.sources;

import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.LinearLayout;
import java.lang.ref.WeakReference;
import java.util.List;

/** Expanded sources temporarily use the metadata text area, preserving the cover and host layout. */
public final class SourceBar implements View.OnLayoutChangeListener, View.OnAttachStateChangeListener,
        ViewTreeObserver.OnPreDrawListener {
    private static WeakReference<SourceBar> active = new WeakReference<SourceBar>(null);
    private final WeakReference<Object> helper;
    private final Object lease;
    private final View root, bar, row, arrow, lyric, textArea, cover;
    private final Button plus;
    private final float originalTranslationZ;
    private final boolean rowClipped, rowPaddingClipped;
    private final int[] rootPosition = new int[2], childPosition = new int[2];
    private int lastUiMode, previousTextVisibility = -1, backgroundAlpha;
    private Drawable background;
    private boolean disposed;

    private SourceBar(Object owner) throws ReflectiveOperationException {
        helper = new WeakReference<Object>(owner); lease=SourceRuntime.captureHelperLease(owner);
        Object binding = SourceDirectory.field(owner, "mDockCardItemMediaBinding");
        root = (View) SourceDirectory.invoke(binding, "getRoot", new Class<?>[0]);
        lastUiMode = root.getResources().getConfiguration().uiMode;
        bar = required("dock_card_cl_type_expand");
        row = required("dock_card_type_rv");
        arrow = required("dock_card_iv_arrow_close");
        lyric = required("dock_card_btn_lyric");
        cover = required("iv_small_cover");
        View title = required("tv_music_title"), artist = required("tv_music_subtitle");
        if (!(title.getParent() instanceof View) || title.getParent() != artist.getParent())
            throw new IllegalStateException("Metadata must retain its shared text container");
        textArea = (View) title.getParent();
        if (!(bar instanceof LinearLayout) || !(row instanceof ViewGroup))
            throw new IllegalStateException("Source row must retain its existing layout contract");
        originalTranslationZ = bar.getTranslationZ();
        rowClipped = ((ViewGroup) row).getClipChildren();
        rowPaddingClipped = ((ViewGroup) row).getClipToPadding();
        ((ViewGroup) row).setClipChildren(true);
        ((ViewGroup) row).setClipToPadding(true);
        plus = new Button(root.getContext());
        plus.setText("＋"); plus.setTextSize(26); plus.setContentDescription("添加或管理音源");
        plus.setFocusable(true);
        plus.setMinWidth(0); plus.setMinimumWidth(0); plus.setMinHeight(0); plus.setMinimumHeight(0);
        plus.setPadding(0, 0, 0, 0);
        plus.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) {
                Object live = helper.get();
                if (live != null && SourceRuntime.helperLeaseCurrent(lease) && SourceRuntime.viewOriginCurrent(root)) SourcePicker.show(live, root);
            }
        });
        LinearLayout layout = (LinearLayout) bar;
        layout.addView(plus, Math.max(0, layout.indexOfChild(arrow)),
                new LinearLayout.LayoutParams(dimension("px_14"), ViewGroup.LayoutParams.MATCH_PARENT));
        root.addOnAttachStateChangeListener(this);
    }

    private View required(String name) {
        int id = root.getResources().getIdentifier(name, "id", root.getContext().getPackageName());
        View view = id == 0 ? null : root.findViewById(id);
        if (view == null) throw new IllegalStateException("Missing source-bar anchor: " + name);
        return view;
    }

    private int dimension(String name) {
        int id = root.getResources().getIdentifier(name, "dimen", root.getContext().getPackageName());
        if (id == 0) throw new IllegalStateException("Missing source-bar dimension: " + name);
        return root.getResources().getDimensionPixelSize(id);
    }

    public static void bind(Object owner) {
        SelectionGuard.main();
        SourceBar old = active.get();
        if (old != null) old.dispose();
        try {
            SourceBar next = new SourceBar(owner);
            active = new WeakReference<SourceBar>(next);
            next.listen(); next.measure();
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }

    private void listen() {
        root.removeOnLayoutChangeListener(this); lyric.removeOnLayoutChangeListener(this);
        root.addOnLayoutChangeListener(this); lyric.addOnLayoutChangeListener(this);
        if (root.getViewTreeObserver().isAlive()) {
            root.getViewTreeObserver().removeOnPreDrawListener(this);
            root.getViewTreeObserver().addOnPreDrawListener(this);
        }
    }

    private void unlisten() {
        root.removeOnLayoutChangeListener(this); lyric.removeOnLayoutChangeListener(this);
        if (root.getViewTreeObserver().isAlive()) root.getViewTreeObserver().removeOnPreDrawListener(this);
    }

    private void dispose() {
        if (disposed) return;
        disposed = true;
        SourcePicker.dismissFor(root); unlisten();
        presentation(false);
        ((ViewGroup) row).setClipChildren(rowClipped);
        ((ViewGroup) row).setClipToPadding(rowPaddingClipped);
        root.removeOnAttachStateChangeListener(this);
        ((ViewGroup) bar).removeView(plus);
    }

    public static void release(View root) {
        SelectionGuard.main();
        SourceBar value = active.get();
        if (value != null && value.root == root) {
            value.dispose();
            active.clear();
        }
    }

    public static void refresh(Object owner) {
        SourceBar value = active.get();
        if (value != null && value.helper.get() == owner) value.measure();
    }

    public static void refreshOwner() {
        SourceBar value = active.get();
        if (value != null) value.measure();
    }

    private void presentation(boolean expanded) {
        // The text parent remains hidden when existing renderers restore individual TextViews.
        if (expanded) {
            if (previousTextVisibility < 0) previousTextVisibility = textArea.getVisibility();
            if (textArea.getVisibility() != View.INVISIBLE) textArea.setVisibility(View.INVISIBLE);
        } else if (previousTextVisibility >= 0) {
            textArea.setVisibility(previousTextVisibility); previousTextVisibility = -1;
        }
        float translationZ = originalTranslationZ;
        if (expanded && bar.getParent() instanceof ViewGroup) {
            ViewGroup parent = (ViewGroup) bar.getParent();
            float above = bar.getElevation() + originalTranslationZ;
            for (int i = 0; i < parent.getChildCount(); i++) {
                View sibling = parent.getChildAt(i);
                if (sibling != bar) above = Math.max(above, sibling.getZ() + 1f);
            }
            translationZ = above - bar.getElevation();
        }
        if (bar.getTranslationZ() != translationZ) bar.setTranslationZ(translationZ);
        Drawable current = bar.getBackground();
        if (current != background) {
            if (background != null) background.setAlpha(backgroundAlpha);
            background = current == null ? null : current.mutate();
            if (background != null) {
                backgroundAlpha = background.getAlpha();
                if (background != current) bar.setBackground(background);
            }
        }
        if (background != null) {
            int alpha = expanded ? Math.round(backgroundAlpha * 0.35f) : backgroundAlpha;
            if (background.getAlpha() != alpha) background.setAlpha(alpha);
        }
    }

    private int leftInRoot(View child) {
        child.getLocationInWindow(childPosition);
        return childPosition[0] - rootPosition[0];
    }

    private void measure() {
        if (disposed) return;
        Object owner = helper.get();
        if (owner == null || !SourceRuntime.helperLeaseCurrent(lease)) return;
        int uiMode = root.getResources().getConfiguration().uiMode;
        if (uiMode != lastUiMode) { lastUiMode = uiMode; SourcePicker.dismissFor(root); }
        try {
            List<?> icons = (List<?>) SourceDirectory.field(owner, "iconList");
            boolean expanded = (Boolean) SourceDirectory.field(owner, "isIconExp") || icons.isEmpty();
            plus.setVisibility(expanded ? View.VISIBLE : View.GONE);
            presentation(expanded);
            if (root.getWidth() <= 0) return;
            root.getLocationInWindow(rootPosition);
            int count = expanded ? icons.size() : Math.min(2, icons.size());
            int start = Math.max(root.getPaddingLeft(), leftInRoot(bar));
            int end = root.getWidth() - root.getPaddingRight(), gap = dimension("px_1");
            if (cover.isShown() && cover.getWidth() > 0) end = Math.min(end, leftInRoot(cover) - gap);
            if (!expanded && textArea.isShown() && textArea.getWidth() > 0)
                end = Math.min(end, leftInRoot(textArea) - gap);
            if (lyric.getVisibility() == View.VISIBLE && leftInRoot(lyric) > start)
                end = Math.min(end, leftInRoot(lyric) - gap);
            int arrowWidth = arrow.getLayoutParams().width > 0 ? arrow.getLayoutParams().width : dimension("px_14");
            int plusWidth = expanded ? dimension("px_14") : 0;
            int padding = bar.getPaddingLeft() + bar.getPaddingRight();
            int budget = Math.max(0, end - start - arrowWidth - plusWidth - padding);
            int rowWidth = (int) Math.min((long) budget, (long) count * (dimension("px_14") + dimension("px_4")));
            width(row, rowWidth); width(bar, rowWidth + arrowWidth + plusWidth + padding);
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }

    private static void width(View view, int value) {
        ViewGroup.LayoutParams params = view.getLayoutParams();
        if (params.width != value) { params.width = value; view.setLayoutParams(params); }
    }

    @Override public void onLayoutChange(View view, int l, int t, int r, int b, int ol, int ot, int or, int ob) { measure(); }
    @Override public boolean onPreDraw() { measure(); return true; }
    @Override public void onViewAttachedToWindow(View view) { if (!disposed) { listen(); measure(); } }
    @Override public void onViewDetachedFromWindow(View view) {
        SourcePicker.dismissFor(root); unlisten(); presentation(false);
    }
}
