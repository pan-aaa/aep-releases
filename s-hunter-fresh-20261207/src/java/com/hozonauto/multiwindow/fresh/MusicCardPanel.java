package com.hozonauto.multiwindow.fresh;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import static com.hozonauto.multiwindow.fresh.Diagnostic.*;

public final class MusicCardPanel extends FrameLayout implements MusicPlayback.Observer, ViewTreeObserver.OnPreDrawListener {
    private static WeakReference<MusicCardPanel> current = new WeakReference<>(null);
    private final MusicPlayback playback;
    private final TextView title, artist, time, durationView;
    private final LinearLayout lyricView;
    private final LinearLayout compactInfo;
    private final TextView compactTitle, compactArtist;
    private final TextView[] lyricLines = new TextView[5];
    private int lyricRows = 3;
    private final View progressGroup, controls;
    private final View play, previous, next;
    private final ImageView album;
    private final SeekBar progress;
    private final ImageView source;
    private final View header;
    private final View mediaInfo;
    private final int mediaInfoVisibility;
    private final MusicLyrics lyrics;
    private long duration;
    private boolean dragging, disposed, pendingDraw, gridOpen;
    private Drawable sourceIcon;
    private final LinkedHashMap<View, Float> covered = new LinkedHashMap<>();
    private final LinkedHashMap<View, View> mirrors = new LinkedHashMap<>();
    private int mirroredGeometry;

    public MusicCardPanel(Context context) {
        super(context);
        setId(View.generateViewId());
        setElevation(32 * getResources().getDisplayMetrics().density);
        int layout = getResources().getIdentifier("dock_card_media_play_panel", "layout", context.getPackageName());
        LayoutInflater.from(context).inflate(layout, this, true);
        header = lookup("dock_card_media_type_expand");
        source = (ImageView) lookup("source_icon");
        mediaInfo = lookup("media_info_layout");
        mediaInfoVisibility = mediaInfo == null ? VISIBLE : mediaInfo.getVisibility();
        View anchor = lookup("fresh_music_manage_button");
        ((ViewGroup) anchor.getParent()).removeView(anchor);
        header.setOnClickListener(new View.OnClickListener() {
            public void onClick(View clicked) {
                View original = original("dock_card_media_type_expand");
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
        progressGroup = lookup("progress_layout");
        controls = lookup("control_btn_group");
        lyricView = new LinearLayout(context);
        lyricView.setOrientation(LinearLayout.VERTICAL);
        lyricView.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        for (int index = 0; index < lyricLines.length; index++) {
            TextView line = new TextView(context);
            line.setGravity(Gravity.CENTER);
            line.setTextColor(0xffd8e0e8);
            line.setIncludeFontPadding(false);
            line.setSingleLine(true);
            line.setEllipsize(TextUtils.TruncateAt.END);
            lyricView.addView(line, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f));
            lyricLines[index] = line;
        }
        lyricView.setVisibility(GONE);
        addView(lyricView, new FrameLayout.LayoutParams(0, 0, Gravity.TOP | Gravity.LEFT));
        compactInfo = new LinearLayout(context);
        compactInfo.setOrientation(LinearLayout.VERTICAL);
        compactInfo.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        compactTitle = metadataLine(context, title);
        compactArtist = metadataLine(context, artist);
        compactInfo.addView(compactTitle, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        compactInfo.addView(compactArtist, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        compactInfo.setVisibility(GONE);
        addView(compactInfo, new FrameLayout.LayoutParams(0, 0, Gravity.TOP | Gravity.LEFT));
        lyrics = new MusicLyrics(context, new MusicLyrics.Listener() {
            public void changed(MusicLyrics.Rendered rendered) {
                boolean show = rendered != null && rendered.visible;
                lyricView.setVisibility(show ? VISIBLE : GONE);
                if (show) {
                    int start = 0;
                    for (int index = 0; index < lyricLines.length; index++) {
                        TextView line = lyricLines[index];
                        line.setVisibility(index < rendered.rows ? VISIBLE : GONE);
                        if (index >= rendered.rows) continue;
                        int end = TextUtils.indexOf(rendered.text, '\n', start);
                        if (end < 0) end = rendered.text.length();
                        line.setText(rendered.text.subSequence(start, end));
                        start = Math.min(end + 1, rendered.text.length());
                    }
                }
                if (mediaInfo != null) mediaInfo.setVisibility(show ? INVISIBLE : mediaInfoVisibility);
                compactInfo.setVisibility(show && (compactTitle.length() != 0 || compactArtist.length() != 0) ? VISIBLE : GONE);
            }
        });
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
        syncAppearance();
    }

    private static TextView metadataLine(Context context, TextView original) {
        TextView line = new TextView(context);
        line.setGravity(Gravity.RIGHT);
        line.setTypeface(original.getTypeface());
        line.setIncludeFontPadding(false);
        line.setSingleLine(true);
        line.setEllipsize(TextUtils.TruncateAt.END);
        return line;
    }

    private void syncAppearance() {
        View originalTitle = original("tv_title"), originalArtist = original("tv_album");
        int paletteSource = 0;
        if (originalTitle instanceof TextView) {
            title.setTextColor(((TextView) originalTitle).getTextColors());
            paletteSource |= 1;
        }
        if (originalArtist instanceof TextView) {
            artist.setTextColor(((TextView) originalArtist).getTextColors());
            paletteSource |= 2;
        }
        int primary = title.getCurrentTextColor(), secondary = artist.getCurrentTextColor();
        compactTitle.setTextColor(primary);
        compactArtist.setTextColor(secondary);
        time.setTextColor(secondary);
        durationView.setTextColor(secondary);
        lyrics.palette(primary, secondary);
        lyrics.observeUi(54, paletteSource, primary, secondary, compactTitle.length(), compactArtist.length());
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
        if (disposed || gridOpen) return true;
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
        syncAppearance();
        return updateContentBounds();
    }

    private boolean updateContentBounds() {
        if (controls.getHeight() == 0 || progressGroup.getHeight() == 0 || album.getHeight() == 0) return true;
        int gap = Math.max(1, Math.round(controls.getHeight() * 0.3f));
        int progressTop = Math.min(progressGroup.getTop(), controls.getTop() - gap - progressGroup.getHeight());
        progressGroup.setTranslationY(progressTop - progressGroup.getTop());
        int albumTop = Math.min(album.getTop(), header.getBottom() + gap);
        boolean layoutChanged = false;
        if (compactInfo.getVisibility() == VISIBLE) {
            float scaledDensity = getResources().getDisplayMetrics().scaledDensity;
            float titleSize = Math.max(3 * scaledDensity, title.getTextSize() * 0.7f);
            float artistSize = titleSize - 2 * scaledDensity;
            if (compactTitle.getTextSize() != titleSize) compactTitle.setTextSize(TypedValue.COMPLEX_UNIT_PX, titleSize);
            if (compactArtist.getTextSize() != artistSize) compactArtist.setTextSize(TypedValue.COMPLEX_UNIT_PX, artistSize);
            compactTitle.setVisibility(compactTitle.length() == 0 ? GONE : VISIBLE);
            compactArtist.setVisibility(compactArtist.length() == 0 ? GONE : VISIBLE);
            int textHeight = (compactTitle.length() == 0 ? 0 : (int) Math.ceil(compactTitle.getPaint().getFontSpacing()))
                    + (compactArtist.length() == 0 ? 0 : (int) Math.ceil(compactArtist.getPaint().getFontSpacing()));
            int metadataHeight = Math.max(header.getHeight(), textHeight);
            int right = getWidth() - getPaddingRight() - gap;
            int maxWidth = Math.max(0, right - Math.max(getPaddingLeft() + gap, header.getRight() + gap));
            int textWidth = (int) Math.ceil(Math.max(compactTitle.getPaint().measureText(compactTitle.getText().toString()),
                    compactArtist.getPaint().measureText(compactArtist.getText().toString())));
            int metadataWidth = Math.min(maxWidth, textWidth);
            layoutChanged = place(compactInfo, right - metadataWidth, header.getTop(), metadataWidth, metadataHeight);
            albumTop = Math.max(albumTop, header.getTop() + metadataHeight + gap);
        }
        album.setTranslationY(albumTop - album.getTop());
        int top = albumTop + album.getHeight() + gap;
        int available = Math.max(0, progressTop - gap - top);
        int width = Math.min(mediaInfo.getWidth(), Math.max(0, getWidth() - 2 * gap));
        int left = (getWidth() - width) / 2;
        int infoTop = top + Math.max(0, (available - mediaInfo.getHeight()) / 2);
        mediaInfo.setTranslationY(infoTop - mediaInfo.getTop());
        if (lyricView.getVisibility() != VISIBLE) return true;
        float baseSize = Math.min(title.getTextSize(), width / 13f);
        int rows = available >= 5 * baseSize * 1.45f ? 5 : 3;
        int textSize = Math.max(1, (int) Math.min(baseSize, available / (rows * 1.45f)));
        if (lyricRows != rows) {
            lyricRows = rows;
            lyrics.resize(rows);
        }
        for (TextView line : lyricLines) {
            if (line.getTextSize() != textSize) line.setTextSize(TypedValue.COMPLEX_UNIT_PX, textSize);
        }
        layoutChanged |= place(lyricView, left, top, width, available);
        return !layoutChanged;
    }

    private boolean place(View view, int left, int top, int width, int height) {
        FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) view.getLayoutParams();
        if (params.width == width && params.height == height && params.leftMargin == left && params.topMargin == top) return false;
        params.width = width;
        params.height = height;
        params.leftMargin = left;
        params.topMargin = top;
        view.setLayoutParams(params);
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
                    "control_btn_group", "dock_card_btn_hint", "dock_card_media_type_expand" };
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
        MusicDirectory.refreshGrid();
    }

    void gridVisibility(boolean showing) {
        if (disposed || gridOpen == showing) return;
        gridOpen = showing;
        for (java.util.Map.Entry<View, Float> entry : covered.entrySet())
            entry.getKey().setAlpha(showing ? entry.getValue() : 0f);
        setVisibility(showing ? INVISIBLE : VISIBLE);
    }

    static boolean isSelected(String key) {
        MusicCardPanel panel = current.get();
        return panel != null && panel.selected(key);
    }
    public static boolean hasSelection() {
        MusicCardPanel panel = current.get();
        return panel != null && !panel.disposed();
    }
    public boolean selected(String key) { return !disposed && playback.selected(key); }
    public boolean disposed() { return disposed; }

    public void changed(MusicPlayback.Snapshot snapshot) {
        if (disposed) return;
        MusicActions.bind(lookup("dock_card_btn_collect"), lookup("dock_card_btn_none"), playback, snapshot);
        title.setText(snapshot.title.length() == 0 ? snapshot.state : snapshot.title);
        artist.setText(snapshot.artist);
        compactTitle.setText(snapshot.title);
        compactArtist.setText(snapshot.artist);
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
        lyrics.update(snapshot, lyricRows);
        syncAppearance();
        Bitmap cover = snapshot.artwork;
        if (cover != null && !cover.isRecycled()) album.setImageBitmap(cover);
        else if (sourceIcon != null) album.setImageDrawable(sourceIcon);
        pendingDraw = true;
        invalidate();
        Diagnostic.music(Event.ui_submit, Result.requested, Reason.submitted_unobserved, snapshot.connected ? 1 : 0, 0, 0);
    }

    @Override protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (lyrics != null && lyricView.isShown() && lyricView.getWidth() > 0 && lyricView.getHeight() > 0) {
            int progressTop = Math.round(progressGroup.getY());
            lyrics.observeDraw(lyricRows, progressTop - lyricView.getBottom(),
                    controls.getTop() - progressTop - progressGroup.getHeight());
            float scaledDensity = getResources().getDisplayMetrics().scaledDensity;
            lyrics.observeUi(55, compactInfo.getVisibility() == VISIBLE ? 1 : 0, compactInfo.getLeft(), compactInfo.getTop(),
                    compactInfo.getRight(), compactInfo.getBottom(), Math.round(compactTitle.getTextSize() / scaledDensity * 100),
                    Math.round(compactArtist.getTextSize() / scaledDensity * 100), Math.round(album.getY()),
                    Math.round(album.getY()) + album.getHeight(), lyricView.getTop(), lyricView.getBottom(),
                    progressTop, controls.getTop());
        }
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
        lyrics.close();
        if (getViewTreeObserver().isAlive()) getViewTreeObserver().removeOnPreDrawListener(this);
        for (java.util.Map.Entry<View, Float> entry : covered.entrySet()) entry.getKey().setAlpha(entry.getValue());
        covered.clear();
        mirrors.clear();
        if (current.get() == this) { current.clear(); MusicDirectory.refreshGrid(); }
        if (getParent() instanceof ViewGroup) ((ViewGroup) getParent()).removeView(this);
    }

    public static void oemSelected() {
        Runnable release = new Runnable() {
            public void run() {
                try {
                    MusicFollow.manualOem();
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
        if (playback != null && !gridOpen && !isShown()) dispose();
    }
}
