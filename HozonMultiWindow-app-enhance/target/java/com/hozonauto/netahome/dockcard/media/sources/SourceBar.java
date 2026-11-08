package com.hozonauto.netahome.dockcard.media.sources;

import android.view.View;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
import java.util.List;

/** Keeps the existing horizontal RecyclerView within the measured card and reserves its arrow. */
public final class SourceBar implements View.OnLayoutChangeListener {
    private static WeakReference<SourceBar> active = new WeakReference<SourceBar>(null);
    private final WeakReference<Object> helper;
    private final View root, bar, row, arrow, lyric;
    private SourceBar(Object owner) throws ReflectiveOperationException {
        helper = new WeakReference<Object>(owner);
        Object binding = SourceDirectory.field(owner, "mDockCardItemMediaBinding");
        root = (View) SourceDirectory.invoke(binding, "getRoot", new Class<?>[0]);
        bar = required("dock_card_cl_type_expand"); row = required("dock_card_type_rv");
        arrow = required("dock_card_iv_arrow_close"); lyric = required("dock_card_btn_lyric");
    }
    private View required(String name) {
        int id = root.getResources().getIdentifier(name, "id", root.getContext().getPackageName());
        View value = id == 0 ? null : root.findViewById(id);
        if (value == null) throw new IllegalStateException("Missing source-bar anchor: " + name);
        return value;
    }
    private int dimension(String name) {
        int id = root.getResources().getIdentifier(name, "dimen", root.getContext().getPackageName());
        if (id == 0) throw new IllegalStateException("Missing source-bar dimension: " + name);
        return root.getResources().getDimensionPixelSize(id);
    }
    public static void bind(Object owner) {
        SelectionGuard.main();
        SourceBar old = active.get();
        if (old != null) { old.root.removeOnLayoutChangeListener(old); old.lyric.removeOnLayoutChangeListener(old); }
        try {
            SourceBar value = new SourceBar(owner); active = new WeakReference<SourceBar>(value);
            value.root.addOnLayoutChangeListener(value); value.lyric.addOnLayoutChangeListener(value); value.measure();
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    public static void refresh(Object owner) {
        SourceBar value = active.get();
        if (value != null && value.helper.get() == owner) value.measure();
    }
    private void measure() {
        Object owner = helper.get();
        if (owner == null || root.getWidth() <= 0) return;
        try {
            int count = ((List<?>) SourceDirectory.field(owner, "iconList")).size();
            if (!((Boolean) SourceDirectory.field(owner, "isIconExp")).booleanValue()) count = Math.min(2, count);
            int end = root.getWidth() - root.getPaddingRight();
            if (lyric.getVisibility() == View.VISIBLE && lyric.getLeft() > bar.getLeft()) end = Math.min(end, lyric.getLeft() - dimension("px_1"));
            int arrowWidth = arrow.getLayoutParams().width > 0 ? arrow.getLayoutParams().width : dimension("px_14");
            int padding = bar.getPaddingLeft() + bar.getPaddingRight();
            int budget = Math.max(0, end - Math.max(root.getPaddingLeft(), bar.getLeft()) - arrowWidth - padding);
            int rowWidth = (int) Math.min((long) budget, (long) count * (dimension("px_14") + dimension("px_4")));
            width(row, rowWidth); width(bar, rowWidth + arrowWidth + padding);
        } catch (ReflectiveOperationException error) { throw new IllegalStateException(error); }
    }
    private static void width(View view, int value) {
        ViewGroup.LayoutParams params = view.getLayoutParams();
        if (params.width != value) { params.width = value; view.setLayoutParams(params); }
    }
    @Override public void onLayoutChange(View view, int l, int t, int r, int b, int ol, int ot, int or, int ob) { measure(); }
}
