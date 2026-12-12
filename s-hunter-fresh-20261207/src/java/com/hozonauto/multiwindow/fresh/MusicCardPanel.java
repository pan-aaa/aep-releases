package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

public final class MusicCardPanel extends FrameLayout implements MusicPlayback.Observer, ViewTreeObserver.OnPreDrawListener {
    private static WeakReference<MusicCardPanel> current = new WeakReference<>(null);
    private final MusicPlayback playback;
    private final TextView title, artist, time, durationView;
    private final View play, previous, next;
    private final ImageView album;
    private final SeekBar progress;
    private final ImageView source;
    private final View header;
    private long duration;
    private boolean dragging, disposed, pendingDraw;
    private Drawable sourceIcon;
    private final LinkedHashMap<View, Float> covered = new LinkedHashMap<>();
    private final LinkedHashMap<View, View> mirrors = new LinkedHashMap<>();
    private int mirroredGeometry;

    public MusicCardPanel(Context context, Runnable manage) {
        super(context);
        setId(View.generateViewId());
        setElevation(32 * getResources().getDisplayMetrics().density);
        int layout = getResources().getIdentifier("dock_card_media_play_panel", "layout", context.getPackageName());
        LayoutInflater.from(context).inflate(layout, this, true);
        header = lookup("dock_card_media_type_expand");
        source = (ImageView) lookup("source_icon");
        View manager = lookup("fresh_music_manage_button");
        ViewGroup managerParent = (ViewGroup) manager.getParent();
        ViewGroup.LayoutParams managerParams = manager.getLayoutParams();
        int managerId = manager.getId();
        managerParent.removeView(manager);
        int style = getResources().getIdentifier("HozonTheme.Widget.Button.TextOnly.Mini", "style", context.getPackageName());
        Button manageButton = new Button(context, null, 0, style);
        manageButton.setId(managerId);
        manageButton.setText("＋ 管理");
        manageButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View clicked) { manage.run(); }
        });
        managerParent.addView(manageButton, managerParams);
        header.setOnClickListener(new View.OnClickListener() {
            public void onClick(View clicked) {
                View original = original("dock_card_media_type_expand");
                dispose();
                if (original != null) original.performClick();
            }
        });
        View collect = lookup("dock_card_btn_collect");
        if (collect != null) collect.setVisibility(INVISIBLE);
        title = (TextView) lookup("tv_title");
        artist = (TextView) lookup("tv_album");
        time = (TextView) lookup("music_time");
        durationView = (TextView) lookup("music_duration");
        album = (ImageView) lookup("dock_card_iv_album");
        play = lookup("dock_card_btn_state");
        previous = lookup("dock_card_btn_previous");
        next = lookup("dock_card_btn_next");
        progress = (SeekBar) lookup("dock_card_seek_media_progress");
        playback = new MusicPlayback(context, this);
        bind(play, 0); bind(previous, 1); bind(next, 2);
        progress.setMax(1000);
        progress.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onStartTrackingTouch(SeekBar bar) { dragging = true; }
            public void onProgressChanged(SeekBar bar, int value, boolean user) {}
            public void onStopTrackingTouch(SeekBar bar) {
                dragging = false;
                playback.command(3, duration * bar.getProgress() / 1000);
            }
        });
    }

    private View lookup(String name) {
        return findViewById(getResources().getIdentifier(name, "id", getContext().getPackageName()));
    }

    private View original(String name) {
        if (!(getParent() instanceof ViewGroup)) return null;
        ViewGroup parent = (ViewGroup) getParent();
        int id = getResources().getIdentifier(name, "id", getContext().getPackageName());
        for (int index = 0; index < parent.getChildCount(); index++) {
            View child = parent.getChildAt(index);
            if (child == this) continue;
            View match = child.findViewById(id);
            if (match != null) return match;
        }
        return null;
    }

    @Override public boolean onPreDraw() {
        if (disposed) return true;
        for (View view : covered.keySet()) if (view.getAlpha() != 0f) view.setAlpha(0f);
        int geometry = getWidth() * 31 + getHeight();
        for (View view : mirrors.keySet()) {
            geometry = 31 * geometry + view.getLeft();
            geometry = 31 * geometry + view.getTop();
            geometry = 31 * geometry + view.getWidth();
            geometry = 31 * geometry + view.getHeight();
        }
        if (geometry != mirroredGeometry) {
            mirroredGeometry = geometry;
            for (java.util.Map.Entry<View, View> entry : mirrors.entrySet()) {
                ViewGroup.LayoutParams params = entry.getKey().getLayoutParams();
                try {
                    ViewGroup.LayoutParams copy = (ViewGroup.LayoutParams) params.getClass()
                            .getConstructor(params.getClass()).newInstance(params);
                    entry.getValue().setLayoutParams(copy);
                } catch (ReflectiveOperationException | RuntimeException failure) {
                    Diagnostic.music(Event.ui_submit, Result.failed, Reason.contract_pending, 0, 0, 0);
                }
            }
            String[] textNames = { "tv_title", "tv_album", "music_time", "music_duration" };
            for (String name : textNames) {
                View view = original(name), mirror = lookup(name);
                if (view instanceof TextView && mirror instanceof TextView)
                    ((TextView) mirror).setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, ((TextView) view).getTextSize());
            }
        }
        return true;
    }

    private void bind(View view, final int action) {
        view.setOnClickListener(new View.OnClickListener() {
            public void onClick(View clicked) { playback.command(action, 0); }
        });
    }

    public void select(MusicDiscovery.Candidate candidate) {
        if (disposed) return;
        MusicCardPanel old = current.get();
        if (old != null && old != this) old.dispose();
        current = new WeakReference<>(this);
        if (getParent() instanceof ViewGroup && covered.isEmpty()) {
            String[] names = { "dock_card_iv_album", "media_info_layout", "progress_layout",
                    "control_btn_group", "dock_card_btn_hint", "dock_card_media_type_expand", "fresh_music_manage_button" };
            for (String name : names) {
                View original = original(name), mirror = lookup(name);
                if (original != null && mirror != null) {
                    covered.put(original, original.getAlpha());
                    mirrors.put(original, mirror);
                    original.setAlpha(0f);
                }
            }
            getViewTreeObserver().addOnPreDrawListener(this);
            onPreDraw();
        }
        try {
            sourceIcon = getContext().getPackageManager().getApplicationIcon(candidate.packageName);
            album.setImageDrawable(sourceIcon);
            source.setImageDrawable(sourceIcon);
        } catch (android.content.pm.PackageManager.NameNotFoundException missing) {
            sourceIcon = null;
        }
        setContentDescription(candidate.label);
        header.setContentDescription(candidate.label + "，切换音源");
        playback.connect(candidate);
    }

    public void removed(String key) { if (playback.selected(key)) dispose(); }
    public boolean selected(String key) { return !disposed && playback.selected(key); }
    public boolean disposed() { return disposed; }

    public void changed(MusicPlayback.Snapshot snapshot) {
        if (disposed) return;
        title.setText(snapshot.title.length() == 0 ? snapshot.state : snapshot.title);
        artist.setText(snapshot.artist);
        play.setEnabled(snapshot.playPause);
        play.setBackgroundResource(getResources().getIdentifier(snapshot.playing
                ? "dock_card_button_pause_selector" : "dock_card_button_play_selector", "drawable", getContext().getPackageName()));
        play.setContentDescription(snapshot.playing ? "暂停" : "播放");
        previous.setEnabled(snapshot.previous);
        next.setEnabled(snapshot.next);
        duration = snapshot.duration;
        progress.setEnabled(snapshot.seek);
        if (!dragging) progress.setProgress(duration > 0 ? (int) Math.min(1000, snapshot.position * 1000 / duration) : 0);
        time.setText(clock(snapshot.position));
        durationView.setText(clock(duration));
        Bitmap cover = snapshot.artwork;
        if (cover != null && !cover.isRecycled()) album.setImageBitmap(cover);
        else if (sourceIcon != null) album.setImageDrawable(sourceIcon);
        pendingDraw = true;
        invalidate();
        Diagnostic.music(Event.ui_submit, Result.requested, Reason.submitted_unobserved, snapshot.connected ? 1 : 0, 0, 0);
    }

    @Override protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (pendingDraw && isShown()) {
            pendingDraw = false;
            Diagnostic.music(Event.ui_draw, Result.observed, Reason.none, 1, 0, 0);
        }
    }

    private static String clock(long value) {
        return value / 60000 + ":" + (value / 1000 % 60 < 10 ? "0" : "") + value / 1000 % 60;
    }

    public void dispose() {
        if (disposed) return;
        disposed = true;
        playback.release();
        if (getViewTreeObserver().isAlive()) getViewTreeObserver().removeOnPreDrawListener(this);
        for (java.util.Map.Entry<View, Float> entry : covered.entrySet()) entry.getKey().setAlpha(entry.getValue());
        covered.clear();
        mirrors.clear();
        if (current.get() == this) current.clear();
        if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
    }

    public static void oemSelected() {
        Runnable release = new Runnable() {
            public void run() {
                try {
                    MusicCardPanel panel = current.get();
                    if (panel != null) panel.dispose();
                } catch (RuntimeException failure) {
                    Diagnostic.music(Event.remote_result, Result.failed, Reason.remote_exception, 0, -1, -1);
                } catch (LinkageError incompatible) {
                    Diagnostic.music(Event.remote_result, Result.failed, Reason.contract_pending, 0, -1, -1);
                }
            }
        };
        if (Looper.myLooper() == Looper.getMainLooper()) release.run();
        else if (!new Handler(Looper.getMainLooper()).post(release))
            Diagnostic.music(Event.remote_result, Result.failed, Reason.output_failure, 0, -1, -1);
    }

    @Override protected void onDetachedFromWindow() { dispose(); super.onDetachedFromWindow(); }
    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility != View.VISIBLE && playback != null) dispose();
    }
    @Override protected void onVisibilityChanged(View view, int visibility) {
        super.onVisibilityChanged(view, visibility);
        if (playback != null && !isShown()) dispose();
    }
}
