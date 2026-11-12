package com.hozonauto.netahome.dockcard.media.sources;

import android.animation.Animator;
import android.graphics.Bitmap;
import android.media.MediaMetadata;
import android.media.session.PlaybackState;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.util.Collections;

/** Updates existing host views. No fabricated CardMediaInfo or lyric document is published. */
final class SourceCard {
    private final Object holder;
    final ViewGroup root;
    SourceCard(Object holder) throws ReflectiveOperationException {
        this.holder = holder;
        Object binding = SourceDirectory.field(holder, "mDockCardItemMediaBinding");
        root = (ViewGroup) SourceDirectory.invoke(binding, "getRoot", new Class<?>[0]);
        for (String id : new String[]{"rl_small_content", "tv_music_title", "tv_music_subtitle", "iv_small_cover",
                "dock_card_cl_play_panel", "dock_card_btn_play_pause", "dock_card_btn_previous", "dock_card_btn_next",
                "dock_card_media_empty", "lyric_view", "rl_music_progress", "seek_bar"}) required(id);
    }
    private View required(String id) {
        int value = root.getResources().getIdentifier(id, "id", root.getContext().getPackageName());
        View view = value == 0 ? null : root.findViewById(value);
        if (view == null) throw new IllegalStateException("Missing source-card anchor: " + id);
        return view;
    }
    private void visible(String id, boolean visible) { required(id).setVisibility(visible ? View.VISIBLE : View.GONE); }
    private void text(String id, CharSequence value) { ((TextView) required(id)).setText(value == null ? "" : value); }
    private void enabled(String id, boolean enabled) { required(id).setEnabled(enabled); }
    void clear() {
        try {
            Object anim = SourceDirectory.field(holder, "loadingAnim");
            if (anim instanceof Animator) ((Animator) anim).cancel();
            Object lyric = required("lyric_view");
            SourceDirectory.invoke(lyric, "setTextList", new Class<?>[]{int.class, java.util.List.class}, -1, Collections.emptyList());
        } catch (ReflectiveOperationException error) { throw new IllegalStateException("Cannot clear host lyric UI", error); }
        text("tv_music_title", ""); text("tv_music_subtitle", ""); text("tv_progress", ""); text("tv_duration", "");
        ((ImageView) required("iv_small_cover")).setImageDrawable(null);
        SeekBar seek = (SeekBar) required("seek_bar"); seek.setProgress(0); seek.setEnabled(false);
        visible("lyric_view", false); visible("lyric_progress_bar", false); visible("dock_card_media_cover", false);
        visible("rl_music_progress", false); visible("rl_small_content", false);
        enabled("dock_card_btn_play_pause", false); enabled("dock_card_btn_previous", false); enabled("dock_card_btn_next", false);
        required("dock_card_btn_play_pause").setRotation(0f);
        visible("dock_card_btn_loop", false); visible("dock_card_btn_list", false); visible("dock_card_btn_lyric", false);
    }
    /** Restore neutral defaults; the following OEM render applies its source-specific policy. */
    void prepareOem() {
        enabled("dock_card_btn_play_pause", true); enabled("dock_card_btn_previous", true); enabled("dock_card_btn_next", true);
        for (String id : new String[]{"dock_card_btn_loop", "dock_card_btn_list"}) {
            View button = required(id); button.setEnabled(true); button.setAlpha(1f);
            button.setContentDescription(null); button.setTooltipText(null);
        }
        enabled("seek_bar", true);
    }
    void external(SourceCatalog.Entry entry, MediaMetadata metadata, PlaybackState state, String status) {
        visible("dock_card_media_empty", false); visible("dock_card_media_cover", false);
        visible("lyric_view", false); visible("lyric_progress_bar", false); visible("dock_card_btn_lyric", false);
        visible("rl_small_content", true); visible("dock_card_cl_play_panel", true);
        visible("tv_music_title", true); visible("tv_music_subtitle", true);
        visible("dock_card_btn_loop", false); visible("dock_card_btn_list", false);
        visible("dock_card_btn_play_pause", true); visible("dock_card_btn_previous", true); visible("dock_card_btn_next", true);
        CharSequence title = metadata == null ? null : metadata.getText(MediaMetadata.METADATA_KEY_TITLE);
        CharSequence artist = metadata == null ? null : metadata.getText(MediaMetadata.METADATA_KEY_ARTIST);
        text("tv_music_title", title == null || title.length() == 0 ? entry.label : bounded(title));
        text("tv_music_subtitle", artist == null ? "" : bounded(artist));
        ImageView cover = (ImageView) required("iv_small_cover"); cover.setVisibility(View.VISIBLE);
        Bitmap art = metadata == null ? null : metadata.getBitmap(MediaMetadata.METADATA_KEY_DISPLAY_ICON);
        if (art == null && metadata != null) art = metadata.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
        if (art == null && metadata != null) art = metadata.getBitmap(MediaMetadata.METADATA_KEY_ART);
        if (art != null && art.getAllocationByteCount() <= 4 * 1024 * 1024) cover.setImageBitmap(art);
        else SourceDirectory.bindIcon(cover, entry.uiId);
        long actions = state == null ? 0 : state.getActions();
        boolean playing = state != null && state.getState() == PlaybackState.STATE_PLAYING;
        enabled("dock_card_btn_play_pause", (actions & (playing ? PlaybackState.ACTION_PAUSE : PlaybackState.ACTION_PLAY)) != 0);
        enabled("dock_card_btn_previous", (actions & PlaybackState.ACTION_SKIP_TO_PREVIOUS) != 0);
        enabled("dock_card_btn_next", (actions & PlaybackState.ACTION_SKIP_TO_NEXT) != 0);
        int drawable = root.getResources().getIdentifier(playing ? "dock_card_button_pause_selector" : "dock_card_button_play_selector",
                "drawable", root.getContext().getPackageName());
        if (drawable != 0) required("dock_card_btn_play_pause").setBackgroundResource(drawable);
        required("dock_card_btn_play_pause").setContentDescription(playing ? "暂停" : "播放");
        long duration = metadata == null ? 0 : metadata.getLong(MediaMetadata.METADATA_KEY_DURATION);
        long position = state == null ? 0 : state.getPosition();
        boolean progress = state != null && duration > 0 && duration <= Integer.MAX_VALUE && position >= 0;
        visible("rl_music_progress", progress);
        SeekBar seek = (SeekBar) required("seek_bar");
        if (!SourceRuntime.dragging()) {
            seek.setMax(progress ? (int) duration : 1); seek.setProgress(progress ? (int) Math.min(duration, position) : 0);
            text("tv_progress", progress ? clock(Math.min(duration, position)) : "");
        }
        seek.setEnabled(progress && (actions & PlaybackState.ACTION_SEEK_TO) != 0);
        text("tv_duration", progress ? clock(duration) : "");
        // Display only supplied snapshots. They are not a strict lyric clock or an atomic track/state proof.
    }
    boolean isRootOrCover(View view) {
        return view == root || view == required("iv_small_cover") || view == required("media_cover_view")
                || view == required("rl_small_content");
    }

    private void netaButton(String id, String icon, String description, boolean enabled) {
        View button = required(id);
        int drawable = root.getResources().getIdentifier(icon, "drawable", root.getContext().getPackageName());
        button.setEnabled(enabled && drawable != 0); button.setAlpha(enabled && drawable != 0 ? 1f : 0.4f);
        if (drawable != 0) button.setBackgroundResource(drawable);
        button.setContentDescription(description); button.setTooltipText(description);
    }

    void netaControls(SourceCatalog.Entry entry, NetaControlState state) {
        if (!NetaControls.PACKAGE.equals(entry.packageName)) return;
        // Old/unknown protocol versions retain the existing hidden policy.
        boolean show = state.protocol;
        visible("dock_card_btn_loop", show); visible("dock_card_btn_list", show);
        if (!show) return;
        String mode = state.mode;
        String modeText = mode == null ? "播放模式未知" : "off".equals(mode) ? "顺序播放" : "all".equals(mode) ? "列表循环"
                : "one".equals(mode) ? "单曲循环" : "随机播放 · " + (state.repeat == 0 ? "不循环" : state.repeat == 1 ? "单曲循环" : "列表循环");
        String modeIcon = "one".equals(mode) ? "dock_card_button_single_loop" : "shuffle".equals(mode)
                ? "dock_card_button_random_loop" : "all".equals(mode) ? "dock_card_button_cycle_loop" : "dock_card_button_list";
        netaButton("dock_card_btn_loop", modeIcon, modeText, state.canMode());
        netaButton("dock_card_btn_list", state.favorite == 1 ? "dock_card_button_collect" : "dock_card_button_uncollect",
                state.favorite < 0 ? "收藏状态未知" : state.favorite == 1 ? "已收藏，点击取消收藏" : "未收藏，点击收藏", state.canFavorite());
    }
    boolean is(View view, String name) { return view == required(name); }
    private static CharSequence bounded(CharSequence value) { return value.subSequence(0, Math.min(2048, value.length())).toString(); }
    private static String clock(long value) { long seconds = Math.max(0, value) / 1000; return seconds / 60 + ":" + (seconds % 60 < 10 ? "0" : "") + seconds % 60; }
}
