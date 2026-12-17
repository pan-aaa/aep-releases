package com.hozonauto.multiwindow.fresh;

import android.media.MediaMetadata;
import android.media.Rating;
import android.media.session.MediaController;
import android.media.session.PlaybackState;
import android.util.TypedValue;
import android.view.View;
import android.widget.TextView;
import java.util.ArrayList;

final class MusicActions {
    static final class Choice {
        final String label, action;
        final boolean heart;

        Choice(String label, String action, boolean heart) {
            this.label = label;
            this.action = action;
            this.heart = heart;
        }

        boolean same(Choice other) {
            return other != null && label.equals(other.label) && action.equals(other.action);
        }
    }

    final String track;
    final android.media.session.MediaSession.Token session;
    Choice collect;
    final ArrayList<Choice> modes = new ArrayList<>();

    private MusicActions(MediaController controller, String track) {
        this.track = track;
        session = controller.getSessionToken();
    }

    static MusicActions available(MediaController controller, PlaybackState state, MediaMetadata metadata) {
        if (state == null || metadata == null) return null;
        try {
            String title = metadata.getString(MediaMetadata.METADATA_KEY_TITLE);
            if (title == null || title.isEmpty()) return null;
            MusicActions options = new MusicActions(controller, metadata.getString(MediaMetadata.METADATA_KEY_MEDIA_ID)
                    + "\n" + title + "\n" + metadata.getString(MediaMetadata.METADATA_KEY_ARTIST));
            if ((state.getActions() & PlaybackState.ACTION_SET_RATING) != 0 && controller.getRatingType() == Rating.RATING_HEART) {
                Rating rating = metadata.getRating(MediaMetadata.METADATA_KEY_USER_RATING);
                if (rating != null && rating.getRatingStyle() == Rating.RATING_HEART) {
                    options.collect = new Choice(rating.hasHeart() ? "取消收藏" : "收藏", "", !rating.hasHeart());
                }
            }
            if (state.getCustomActions() != null) for (PlaybackState.CustomAction action : state.getCustomActions()) {
                String label = action.getName().toString().trim();
                if (label.matches("收藏|取消收藏|喜欢|取消喜欢|收藏歌曲")) {
                    options.collect = new Choice(label, action.getAction(), !label.startsWith("取消"));
                } else if (label.matches("单曲循环|列表循环|随机播放|顺序播放|切换播放模式|播放模式|循环|随机|关闭随机|关闭循环")) {
                    options.modes.add(new Choice(label, action.getAction(), false));
                }
            }
            return options;
        } catch (RuntimeException unavailable) { return null; }
    }

    boolean supports(Choice requested) {
        if (requested.same(collect)) return true;
        for (Choice mode : modes) if (requested.same(mode)) return true;
        return false;
    }

    static void bind(View collect, View mode, final MusicPlayback playback, MusicPlayback.Snapshot snapshot) {
        final MusicActions options = snapshot.actions;
        boolean like = options != null && options.collect != null;
        boolean modes = options != null && !options.modes.isEmpty();
        if (collect != null) {
            collect.setVisibility(like ? View.VISIBLE : View.INVISIBLE);
            collect.setOnClickListener(!like ? null : new View.OnClickListener() {
                public void onClick(View view) { playback.extra(options, options.collect); }
            });
            if (like) {
                collect.setContentDescription(options.collect.label);
                int icon = collect.getResources().getIdentifier(options.collect.heart ? "dock_card_button_uncollect"
                        : "dock_card_button_collect", "drawable", collect.getContext().getPackageName());
                if (icon != 0) collect.setBackgroundResource(icon);
            }
        }
        if (!(mode instanceof TextView)) return;
        TextView button = (TextView) mode;
        button.setVisibility(modes ? View.VISIBLE : View.INVISIBLE);
        button.setOnClickListener(!modes ? null : new View.OnClickListener() {
            public void onClick(View view) {
                if (options.modes.size() == 1) { playback.extra(options, options.modes.get(0)); return; }
                android.widget.PopupMenu menu = new android.widget.PopupMenu(view.getContext(), view);
                for (int index = 0; index < options.modes.size(); index++) {
                    menu.getMenu().add(0, index, index, options.modes.get(index).label);
                }
                menu.setOnMenuItemClickListener(new android.widget.PopupMenu.OnMenuItemClickListener() {
                    public boolean onMenuItemClick(android.view.MenuItem item) {
                        playback.extra(options, options.modes.get(item.getItemId()));
                        return true;
                    }
                });
                menu.show();
            }
        });
        if (!modes) return;
        String label = options.modes.size() > 1 ? "播放模式" : options.modes.get(0).label;
        button.setContentDescription(label);
        button.setPadding(0, 0, 0, 0);
        button.setBackground(null);
        button.setTextSize(TypedValue.COMPLEX_UNIT_PX, Math.max(16, button.getLayoutParams().height / 3));
        button.setTextColor(0xff349bff);
        button.setText(label.contains("随机") ? "随机" : label.contains("单曲") ? "单曲" : label.contains("循环") ? "循环" : "模式");
    }
}
