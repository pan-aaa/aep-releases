package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.graphics.Color;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

public final class MusicCardPanel extends ScrollView implements MusicPlayback.Observer {
    private static WeakReference<MusicCardPanel> current = new WeakReference<>(null);
    private final MusicPlayback playback;
    private final TextView source, state, title, artist, time;
    private final Button play, previous, next;
    private final SeekBar progress;
    private final Runnable manage;
    private long duration;
    private boolean dragging, disposed;
    public MusicCardPanel(Context context, final Runnable manage) {
        super(context); this.manage = manage;
        setId(View.generateViewId()); setFillViewport(true); setBackgroundColor(Color.rgb(28, 30, 34));
        setClickable(true); setElevation(32 * getResources().getDisplayMetrics().density);
        LinearLayout content = new LinearLayout(context); content.setOrientation(LinearLayout.VERTICAL);
        int padding = Math.round(8 * getResources().getDisplayMetrics().density);
        content.setPadding(padding, padding, padding, padding); addView(content);
        source = label(content); state = label(content); title = label(content); artist = label(content);
        LinearLayout controls = new LinearLayout(context); content.addView(controls);
        previous = button(controls, "上一首", new Runnable() { public void run() { playback.command(1, 0); } });
        play = button(controls, "播放", new Runnable() { public void run() { playback.command(0, 0); } });
        next = button(controls, "下一首", new Runnable() { public void run() { playback.command(2, 0); } });
        progress = new SeekBar(context); progress.setMax(1000); content.addView(progress);
        time = label(content);
        progress.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onStartTrackingTouch(SeekBar bar) { dragging = true; }
            public void onProgressChanged(SeekBar bar, int value, boolean user) {}
            public void onStopTrackingTouch(SeekBar bar) {
                dragging = false; playback.command(3, duration * bar.getProgress() / 1000);
            }
        });
        button(content, "管理音乐音源", manage);
        button(content, "返回原厂卡片（不停止播放）", new Runnable() { public void run() { dispose(); } });
        playback = new MusicPlayback(context, this);
    }
    private TextView label(LinearLayout parent) {
        TextView view = new TextView(getContext()); view.setTextColor(Color.WHITE); view.setTextSize(16);
        parent.addView(view, new LinearLayout.LayoutParams(-1, -2)); return view;
    }
    private Button button(LinearLayout parent, String text, final Runnable action) {
        Button button = new Button(getContext()); button.setText(text); parent.addView(button);
        button.setOnClickListener(new View.OnClickListener() { public void onClick(View view) { action.run(); } });
        return button;
    }
    public void select(MusicDiscovery.Candidate candidate) {
        if (disposed) return;
        MusicCardPanel old = current.get(); if (old != null && old != this) old.dispose();
        current = new WeakReference<>(this);
        source.setText(candidate.label); playback.connect(candidate);
    }
    public void removed(String key) { if (playback.selected(key)) dispose(); }
    public boolean selected(String key) { return !disposed && playback.selected(key); }
    public boolean disposed() { return disposed; }
    public void changed(MusicPlayback.Snapshot snapshot) {
        if (disposed) return;
        state.setText(snapshot.state); title.setText(snapshot.title); artist.setText(snapshot.artist);
        play.setEnabled(snapshot.playPause); play.setText(snapshot.playing ? "暂停" : "播放");
        previous.setEnabled(snapshot.previous); next.setEnabled(snapshot.next);
        duration = snapshot.duration; progress.setEnabled(snapshot.seek);
        if (!dragging) progress.setProgress(duration > 0 ? (int) Math.min(1000, snapshot.position * 1000 / duration) : 0);
        time.setText(clock(snapshot.position) + " / " + clock(duration));
        directory(Event.ui_submit, Result.observed, Reason.none, snapshot.connected ? 1 : 0, 0, 0);
    }
    private static String clock(long value) { return value / 60000 + ":" + (value / 1000 % 60 < 10 ? "0" : "") + value / 1000 % 60; }
    public void dispose() {
        if (disposed) return;
        disposed = true; playback.release(); if (current.get() == this) current.clear();
        if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
    }
    public static void oemSelected() {
        Runnable release = new Runnable() {
            public void run() {
                try {
                    MusicCardPanel panel = current.get(); if (panel != null) panel.dispose();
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
