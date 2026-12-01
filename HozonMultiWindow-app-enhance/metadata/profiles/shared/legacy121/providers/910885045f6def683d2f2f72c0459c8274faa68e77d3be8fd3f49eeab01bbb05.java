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
import com.hozonauto.netahome.dockcard.media.OfflineMusicDiagnostics;
import com.hozonauto.netahome.dockcard.media.PlaybackFollowDiagnostics;
import java.util.Collections;

/** Updates existing host views. No fabricated CardMediaInfo or lyric document is published. */
final class SourceCard {
    private final Object holder;
    private final PlaybackFollowDiagnostics.Lane diagnosticLane=PlaybackFollowDiagnostics.lane();
    private static final int STEP_MASK=0x3f, PLAYING_KNOWN=1<<6, PLAYING=1<<7,
            PLAY_APPLIED=1<<8, PLAY_ENABLED=1<<9, PREVIOUS_ENABLED=1<<10, NEXT_ENABLED=1<<11,
            ICON_KNOWN=1<<12, ICON_PRESENT=1<<13, ICON_APPLIED=1<<14, DESCRIPTION_APPLIED=1<<15,
            PROGRESS_KNOWN=1<<16, PROGRESS_VISIBLE=1<<17, PROGRESS_APPLIED=1<<18,
            DRAGGING_KNOWN=1<<19, DRAGGING=1<<20, SEEK_MAX_APPLIED=1<<21, SEEK_PROGRESS_APPLIED=1<<22,
            SEEK_ENABLED_KNOWN=1<<23, SEEK_ENABLED=1<<24, SEEK_ENABLED_APPLIED=1<<25,
            DURATION_KNOWN=1<<26, ACTIONS_KNOWN=1<<27, POSITION_KNOWN=1<<28,
            PROGRESS_TEXT_APPLIED=1<<29, DURATION_TEXT_APPLIED=1<<30;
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
    void external(SourceCatalog.Entry entry, MediaMetadata metadata, PlaybackState state, String status,
                  PlaybackFollowDiagnostics.Link link,OfflineMusicDiagnostics.Trace trace,
                  long desktop,long card,long observation,int origin) {
        long diagnosticSample=PlaybackFollowDiagnostics.next(), diagnosticDuration=-1L;
        int diagnosticFlags=0;
        boolean diagnosticReturned=false;
        PlaybackFollowDiagnostics.record(diagnosticLane,trace,PlaybackFollowDiagnostics.CARD_ENTER,link,diagnosticSample,
                state,-1,-1,0,0,0,desktop,card,observation,origin);
        try {
            visible("dock_card_media_empty", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|1;
            visible("dock_card_media_cover", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|2;
            visible("lyric_view", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|3;
            visible("lyric_progress_bar", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|4;
            visible("dock_card_btn_lyric", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|5;
            visible("rl_small_content", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|6;
            visible("dock_card_cl_play_panel", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|7;
            visible("tv_music_title", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|8;
            visible("tv_music_subtitle", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|9;
            visible("dock_card_btn_loop", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|10;
            visible("dock_card_btn_list", false); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|11;
            visible("dock_card_btn_play_pause", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|12;
            visible("dock_card_btn_previous", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|13;
            visible("dock_card_btn_next", true); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|14;
            CharSequence title = metadata == null ? null : metadata.getText(MediaMetadata.METADATA_KEY_TITLE);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|15;
            CharSequence artist = metadata == null ? null : metadata.getText(MediaMetadata.METADATA_KEY_ARTIST);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|16;
            text("tv_music_title", title == null || title.length() == 0 ? entry.label : bounded(title));
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|17;
            text("tv_music_subtitle", artist == null ? "" : bounded(artist));
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|18;
            ImageView cover = (ImageView) required("iv_small_cover"); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|19;
            cover.setVisibility(View.VISIBLE); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|20;
            Bitmap art = metadata == null ? null : metadata.getBitmap(MediaMetadata.METADATA_KEY_DISPLAY_ICON);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|21;
            if (art == null && metadata != null) {
                art = metadata.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
                diagnosticFlags=(diagnosticFlags&~STEP_MASK)|22;
            }
            if (art == null && metadata != null) {
                art = metadata.getBitmap(MediaMetadata.METADATA_KEY_ART);
                diagnosticFlags=(diagnosticFlags&~STEP_MASK)|23;
            }
            if (art != null && art.getAllocationByteCount() <= 4 * 1024 * 1024) cover.setImageBitmap(art);
            else SourceDirectory.bindIcon(cover, entry.uiId);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|24;
            long actions = state == null ? 0 : state.getActions();
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|25|ACTIONS_KNOWN;
            boolean playing = state != null && state.getState() == PlaybackState.STATE_PLAYING;
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|26|PLAYING_KNOWN|(playing?PLAYING:0);
            enabled("dock_card_btn_play_pause", (actions & (playing ? PlaybackState.ACTION_PAUSE : PlaybackState.ACTION_PLAY)) != 0);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|27|PLAY_APPLIED
                    |((actions&(playing?PlaybackState.ACTION_PAUSE:PlaybackState.ACTION_PLAY))!=0?PLAY_ENABLED:0);
            enabled("dock_card_btn_previous", (actions & PlaybackState.ACTION_SKIP_TO_PREVIOUS) != 0);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|28|((actions&PlaybackState.ACTION_SKIP_TO_PREVIOUS)!=0?PREVIOUS_ENABLED:0);
            enabled("dock_card_btn_next", (actions & PlaybackState.ACTION_SKIP_TO_NEXT) != 0);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|29|((actions&PlaybackState.ACTION_SKIP_TO_NEXT)!=0?NEXT_ENABLED:0);
            int drawable = root.getResources().getIdentifier(playing ? "dock_card_button_pause_selector" : "dock_card_button_play_selector",
                    "drawable", root.getContext().getPackageName());
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|30|ICON_KNOWN|(drawable!=0?ICON_PRESENT:0);
            if (drawable != 0) {
                required("dock_card_btn_play_pause").setBackgroundResource(drawable);
                diagnosticFlags=(diagnosticFlags&~STEP_MASK)|31|ICON_APPLIED;
            }
            required("dock_card_btn_play_pause").setContentDescription(playing ? "暂停" : "播放");
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|32|DESCRIPTION_APPLIED;
            long duration = metadata == null ? 0 : metadata.getLong(MediaMetadata.METADATA_KEY_DURATION);
            diagnosticDuration=duration; diagnosticFlags=(diagnosticFlags&~STEP_MASK)|33|DURATION_KNOWN;
            long position = state == null ? 0 : state.getPosition();
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|34|POSITION_KNOWN;
            boolean progress = state != null && duration > 0 && duration <= Integer.MAX_VALUE && position >= 0;
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|35|PROGRESS_KNOWN|(progress?PROGRESS_VISIBLE:0);
            visible("rl_music_progress", progress);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|36|PROGRESS_APPLIED;
            SeekBar seek = (SeekBar) required("seek_bar"); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|37;
            boolean diagnosticDragging=SourceRuntime.dragging();
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|38|DRAGGING_KNOWN|(diagnosticDragging?DRAGGING:0);
            if (!diagnosticDragging) {
                seek.setMax(progress ? (int) duration : 1); diagnosticFlags=(diagnosticFlags&~STEP_MASK)|39|SEEK_MAX_APPLIED;
                seek.setProgress(progress ? (int) Math.min(duration, position) : 0);
                diagnosticFlags=(diagnosticFlags&~STEP_MASK)|40|SEEK_PROGRESS_APPLIED;
                text("tv_progress", progress ? clock(Math.min(duration, position)) : "");
                diagnosticFlags=(diagnosticFlags&~STEP_MASK)|41|PROGRESS_TEXT_APPLIED;
            }
            boolean diagnosticSeekEnabled=progress && (actions & PlaybackState.ACTION_SEEK_TO) != 0;
            diagnosticFlags|=SEEK_ENABLED_KNOWN|(diagnosticSeekEnabled?SEEK_ENABLED:0);
            seek.setEnabled(diagnosticSeekEnabled);
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|42|SEEK_ENABLED_APPLIED;
            text("tv_duration", progress ? clock(duration) : "");
            diagnosticFlags=(diagnosticFlags&~STEP_MASK)|43|DURATION_TEXT_APPLIED;
            // Display only supplied snapshots. They are not a strict lyric clock or an atomic track/state proof.
            diagnosticReturned=true;
        } finally {
            PlaybackFollowDiagnostics.record(diagnosticLane,trace,PlaybackFollowDiagnostics.CARD_RETURN,link,diagnosticSample,
                    state,-1,diagnosticDuration,0,diagnosticReturned?0:1,diagnosticFlags,desktop,card,observation,origin);
        }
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
