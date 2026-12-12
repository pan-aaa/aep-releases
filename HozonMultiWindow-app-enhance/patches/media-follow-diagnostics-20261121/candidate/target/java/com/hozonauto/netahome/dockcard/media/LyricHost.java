package com.hozonauto.netahome.dockcard.media;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;

/** Host reflection is deliberately confined here and checked against the recorded smali ABI. */
final class LyricHost implements View.OnAttachStateChangeListener, ViewTreeObserver.OnPreDrawListener {
    // Three 25px rows give the existing renderer 18px current / 15px adjacent text.
    // Retain the compact floor for hosts with less space after hiding small-card progress.
    private static final int EXTERNAL_COMPACT_MIN_HEIGHT = 75;
    final WeakReference<Object> holder;
    final ViewGroup root;
    final SmallLyricView view;
    private final View expand, progress, panel, cover, coverContainer, nativeLyric, spinner, small, thumbnail, empty;
    private final Field bigField;
    private final TextView title, subtitle;
    private CharSequence oldTitle, oldSubtitle;
    private boolean metadataMode;
    private final ArrayList<View> overridden = new ArrayList<View>();
    private final ArrayList<Integer> previous = new ArrayList<Integer>();
    private Integer previousProgress;
    private boolean disposed;
    private boolean lastBig;
    private LyricFrame frame;
    final LyricFrame.Budget frameBudget=new LyricFrame.Budget();
    LyricFrame frame(LyricDocument doc,Object source,LyricProtocol.Track track) {
        if(frame==null || !frame.matches(doc,source,track)) {
            if(frame!=null) frame.retire(view.healthRevision());
            frame=new LyricFrame(doc,source,track,com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.current(),
                    OfflineMusicDiagnostics.track(track));
            frame.budget(frameBudget);
            if(doc!=null) frame.event(LyricFrame.DOCUMENT,LyricFrame.ACCEPTED,LyricFrame.NONE,view.healthRevision(),-1,false);
        }
        return frame;
    }
    final LyricHealth health=new LyricHealth();

    LyricHost(Object owner) throws ReflectiveOperationException {
        holder = new WeakReference<Object>(owner);
        Object binding = field(owner, "mDockCardItemMediaBinding");
        root = (ViewGroup) call(binding, "getRoot");
        bigField = owner.getClass().getDeclaredField("isBigMusicCard");
        bigField.setAccessible(true);
        expand = required("dock_card_cl_type_expand");
        progress = required("rl_music_progress");
        panel = required("dock_card_cl_play_panel");
        cover = required("media_cover_view");
        coverContainer = required("dock_card_media_cover");
        nativeLyric = required("lyric_view");
        spinner = required("lyric_progress_bar");
        small = required("rl_small_content");
        thumbnail = required("iv_small_cover");
        empty = required("dock_card_media_empty");
        title = (TextView) required("tv_music_title");
        subtitle = (TextView) required("tv_music_subtitle");
        view = new SmallLyricView(root.getContext());
        view.setTextColors(title.getCurrentTextColor(), subtitle.getCurrentTextColor());
        root.getOverlay().add(view);
        root.addOnAttachStateChangeListener(this);
        root.getViewTreeObserver().addOnPreDrawListener(this);
        view.setHealthOwner(this);
        health.created(this);
    }

    private View required(String name) {
        int id = root.getResources().getIdentifier(name, "id", root.getContext().getPackageName());
        View v = id == 0 ? null : root.findViewById(id);
        if (v == null) throw new IllegalStateException("Missing lyric anchor: " + name);
        return v;
    }

    boolean big() throws IllegalAccessException {
        Object owner = holder.get();
        return owner != null && bigField.getBoolean(owner);
    }

    private Rect box(View child) {
        // View.getY already includes translationY. Screen-coordinate subtraction includes each ancestor once.
        int[] base = new int[2], position = new int[2];
        root.getLocationOnScreen(base);
        child.getLocationOnScreen(position);
        return new Rect(position[0] - base[0], position[1] - base[1],
                position[0] - base[0] + child.getWidth(), position[1] - base[1] + child.getHeight());
    }

    boolean present(LyricDocument doc, int index, long duration, long elapsed, boolean playing, long epoch,
                    boolean metadataFallback, LyricProtocol.Track track) {
        LyricFrame identity=frame(doc,doc,track);
        identity.clock(-1,-1,-1,0,false); // Legacy callers cannot claim a continuous clock.
        return present(doc,index,duration,elapsed,playing,epoch,metadataFallback,track,identity);
    }
    boolean present(LyricDocument doc,int index,long duration,long elapsed,boolean playing,long epoch,
                    boolean metadataFallback,LyricProtocol.Track track,LyricFrame identity) {
        frame=identity;
        if(identity!=null) identity.budget(frameBudget);
        return present(doc,index,duration,elapsed,playing,epoch,metadataFallback,track,null,identity,LyricFrame.CLEAR);
    }

    void presentStatus(String message, LyricProtocol.Track track) {
        presentStatus(message,track,LyricFrame.NO_DOCUMENT);
    }
    void presentStatus(String message,LyricProtocol.Track track,int cause) {
        LyricFrame identity=frame;
        if(identity==null || identity.retired || identity.track!=track
                || !com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(identity.selection))
            identity=frame(null,null,track);
        identity.stopMotion();
        present(null, -1, 0, 0, false, -1, true, track, message,identity,cause);
    }

    private boolean present(LyricDocument doc, int index, long duration, long elapsed, boolean playing, long epoch,
                            boolean metadataFallback, LyricProtocol.Track track, String status,LyricFrame identity,int statusCause) {
        try {
        view.setFrameIdentity(identity);
        if(status==null && identity!=null && (identity.retired
                || !com.hozonauto.netahome.dockcard.media.sources.SelectionGuard.accepts(identity.selection))) {
            identity.event(LyricFrame.HOST,LyricFrame.INVALID_IDENTITY,LyricFrame.NONE,view.healthRevision(),-1,false);
            restore();view.clear(LyricFrame.INVALID_IDENTITY);return false;
        }
        if (disposed || !root.isAttachedToWindow() || !root.isShown() || empty.isShown()
                || !panel.isShown()) {
            health.display=disposed?LyricHealth.DISPOSED:!root.isAttachedToWindow()?LyricHealth.NOT_ATTACHED:
                    !root.isShown()?LyricHealth.ROOT_HIDDEN:empty.isShown()?LyricHealth.EMPTY_UI:LyricHealth.PANEL_HIDDEN;
            LyricDiagnostics.record(LyricDiagnostics.HOST_HIDDEN, OfflineMusicDiagnostics.track(track));
            if(identity!=null) identity.event(LyricFrame.HOST,LyricFrame.HIDDEN,LyricFrame.NONE,view.healthRevision(),-1,false);
            restore(); view.clear(LyricFrame.HIDDEN); return false;
        }
        health.display=status==null?LyricHealth.NO_DOCUMENT:LyricHealth.STATUS;
        String statusPreview = "";
        boolean compact = false;
        try {
            boolean big = big();
            compact = !big;
            boolean external = track != null && (track.source < 1 || track.source > 10);
            if (big != lastBig) { restoreOverlay(); lastBig = big; }
            boolean plain = status == null && doc != null && doc.plain();
            if (plain) {
                index = 0; elapsed = 0; playing = false;
                if (identity != null) identity.stopMotion();
            }
            // A valid timed document may start after the current playback position.
            // Keep its identity and timing intact while showing a non-lyric waiting state.
            if (status == null && doc != null && doc.timed()) {
                int firstText = 0;
                while (firstText < doc.lines().size() && doc.lines().get(firstText).isEmpty()) firstText++;
                if (firstText < doc.lines().size() && index < firstText) {
                    LyricDiagnostics.record(LyricDiagnostics.HOST_NO_DOCUMENT, OfflineMusicDiagnostics.track(track));
                    health.display=LyricHealth.PRELUDE;
                    status = "等待歌词开始";
                    statusCause=LyricFrame.PREVIEW;
                    // Preview only: retain timed rests and the actual index until this first row starts.
                    statusPreview = doc.lines().get(firstText);
                }
            }
            boolean rest=status==null && doc!=null && doc.timed() && index>=0 && index<doc.lines().size()
                    && doc.lines().get(index).isEmpty();
            if (status == null && (doc == null || index < 0 || index >= doc.lines().size()
                    || doc.lines().get(index).isEmpty() && !rest && !plain)) {
                LyricDiagnostics.record(LyricDiagnostics.HOST_NO_DOCUMENT, OfflineMusicDiagnostics.track(track));
                health.display=doc==null?LyricHealth.NO_DOCUMENT:index<0 || index>=doc.lines().size()
                        ?LyricHealth.ROW_INVALID:LyricHealth.ROW_EMPTY;
                if(identity!=null) identity.event(LyricFrame.HOST,doc==null?LyricFrame.NO_DOCUMENT:LyricFrame.INDEX,
                        LyricFrame.NONE,view.healthRevision(),-1,false);
                view.clear(doc==null?LyricFrame.NO_DOCUMENT:LyricFrame.INDEX);
                if (metadataFallback) metadata(track, big); else restoreOverlay();
                return false;
            }
            // Compact metadata sits above the lyric region in the paired XML candidate.
            if (status == null || track != null) metadata(track, big);
            else {
                if (metadataMode) restoreOverlay();
                override(nativeLyric, View.INVISIBLE); override(spinner, View.INVISIBLE);
            }
            applyProgressPolicy(compact);
            Rect source = box(expand), controls = box(panel);
            int top, bottom;
            if (big && status == null && (track == null || (track.source >= 1 && track.source <= 10))) {
                // Preserve the disc while enhanced lyrics occupy the measured area below it.
                override(coverContainer, View.VISIBLE);
                override(cover, View.VISIBLE);
                Rect disk = box(cover);
                if (disk.height() <= 0 || disk.width() <= 0) {
                    geometry(OfflineMusicDiagnostics.GEOMETRY_DISC, track);
                    restoreOverlay(); view.clear(LyricFrame.GEOMETRY); return false;
                }
                top = Math.max(source.bottom + 9, disk.bottom + 20);
                bottom = Math.min(box(progress).top - 30, controls.top - 9);
            } else {
                top = source.bottom + 9;
                bottom = controls.top - 9;
                if (progress.isShown()) bottom = Math.min(bottom, box(progress).top - 9);
            }
            // Historical width is 546px; clamp it to the available target card width.
            int left = root.getPaddingLeft();
            int right = Math.min(root.getWidth() - root.getPaddingRight(), left + 546);
            top = Math.max(root.getPaddingTop(), top);
            bottom = Math.min(root.getHeight() - root.getPaddingBottom(), bottom);
            int height = Math.min(big ? bottom - top : 145, bottom - top);
            int minimumHeight = external && !big ? EXTERNAL_COMPACT_MIN_HEIGHT : 90;
            if (right <= left || height < minimumHeight) {
                geometry(right <= left ? OfflineMusicDiagnostics.GEOMETRY_WIDTH
                        : OfflineMusicDiagnostics.GEOMETRY_HEIGHT, track);
                restoreOverlay(); view.clear(LyricFrame.GEOMETRY); return false;
            }
            override(nativeLyric, View.INVISIBLE);
            override(spinner, View.INVISIBLE);
            // The paired XML moves title/artist/art above the lyrics, so keep it visible.
            if (view.getLeft() != left || view.getTop() != top || view.getRight() != right
                    || view.getBottom() != top + height) { view.cancelMotion();view.layout(left, top, right, top + height); }
            if (status != null) {
                if(identity!=null) identity.event(LyricFrame.HOST,statusCause,
                        statusPreview.isEmpty()?LyricFrame.STATUS:LyricFrame.PRELUDE,view.healthRevision(),index,false);
                view.setStatus(status, statusPreview,statusCause); return false;
            }
            view.setDiagnosticTrace(OfflineMusicDiagnostics.track(track));
            view.setFrame(doc, index, duration, elapsed, playing, epoch, big,rest,identity);
            health.display=LyricHealth.SUBMITTED;health.frame(view.healthRevision());
            LyricDiagnostics.record(LyricDiagnostics.HOST_PRESENT, OfflineMusicDiagnostics.track(track));
            if(identity!=null) identity.event(LyricFrame.HOST,LyricFrame.READY,
                    plain?LyricFrame.STATUS:rest?LyricFrame.REST:LyricFrame.LYRIC,
                    view.healthRevision(),plain?-1:index,view.transitioning());
            return !rest;
        } catch (ReflectiveOperationException | RuntimeException error) {
            health.display=LyricHealth.EXCEPTION;
            restoreOverlay(); view.clear(LyricFrame.FAILED); McLyricEngine.diagnostic("host_geometry", error); return false;
        } finally {
            applyProgressPolicy(compact);
        }
        } finally { health.tick(this); }
    }

    boolean retainsRestDocument(LyricDocument doc,Object source,LyricProtocol.Track track,long position) {
        // Submission eligibility for pause retention, never a current-lyric draw acknowledgment.
        LyricFrame identity=frame;
        return !disposed && root.isAttachedToWindow() && root.isShown() && !empty.isShown() && panel.isShown()
                && doc!=null && doc.timed() && position>=0 && source!=null && track!=null && identity!=null
                && identity.matches(doc,source,track) && view.retainsRest(identity,doc.indexAt(position));
    }

    private void geometry(int reason, LyricProtocol.Track track) {
        if(frame!=null) frame.event(LyricFrame.HOST,LyricFrame.GEOMETRY,LyricFrame.NONE,view.healthRevision(),-1,false);
        health.display=reason==OfflineMusicDiagnostics.GEOMETRY_WIDTH?LyricHealth.WIDTH:
                reason==OfflineMusicDiagnostics.GEOMETRY_HEIGHT?LyricHealth.HEIGHT:LyricHealth.DISC;
        OfflineMusicDiagnostics.Trace trace = OfflineMusicDiagnostics.track(track);
        LyricDiagnostics.record(LyricDiagnostics.HOST_GEOMETRY, trace);
        OfflineMusicDiagnostics.record(LyricDiagnostics.HOST_GEOMETRY, reason, trace);
    }

    private void override(View target, int visibility) {
        if (target.getVisibility() == visibility) return;
        overridden.add(target); previous.add(target.getVisibility());
        target.setVisibility(visibility);
    }

    private void applyProgressPolicy(boolean compact) {
        if (compact) {
            if (previousProgress == null) previousProgress = progress.getVisibility();
            if (progress.getVisibility() != View.GONE) progress.setVisibility(View.GONE);
        } else if (previousProgress != null) {
            progress.setVisibility(previousProgress); previousProgress = null;
        }
    }

    void restore() { restoreOverlay(); applyProgressPolicy(false); }

    private void restoreOverlay() {
        if (metadataMode) {
            title.setText(oldTitle); subtitle.setText(oldSubtitle);
            oldTitle = null; oldSubtitle = null; metadataMode = false;
        }
        for (int i = overridden.size() - 1; i >= 0; i--) overridden.get(i).setVisibility(previous.get(i));
        overridden.clear(); previous.clear();
    }

    private void metadata(LyricProtocol.Track track, boolean big) {
        if (!metadataMode) {
            restoreOverlay(); oldTitle = title.getText(); oldSubtitle = subtitle.getText(); metadataMode = true;
        }
        if (track != null) {
            if (!track.title.contentEquals(title.getText())) title.setText(track.title);
            if (!track.artist.contentEquals(subtitle.getText())) subtitle.setText(track.artist);
        }
        override(nativeLyric, View.INVISIBLE); override(spinner, View.INVISIBLE);
        int visibility = track == null ? View.INVISIBLE : View.VISIBLE;
        override(small, visibility); override(thumbnail, visibility);
        override(title, visibility); override(subtitle, visibility);
        // External art is the real app/metadata thumbnail supplied by SourceCard.
        if (big && (track == null || (track.source >= 1 && track.source <= 10))) {
            override(coverContainer, View.VISIBLE); override(cover, View.VISIBLE);
        }
    }

    void dispose(boolean reattach) {
        if (disposed) return;
        health.stop(this,reattach);
        disposed = true;
        restore(); view.clear(LyricFrame.DISPOSED);
        root.removeOnAttachStateChangeListener(this);
        if (root.getViewTreeObserver().isAlive()) root.getViewTreeObserver().removeOnPreDrawListener(this);
        view.setHealthOwner(null);
        root.getOverlay().remove(view);
        if (reattach) root.addOnAttachStateChangeListener(new Rebind(holder.get()));
        holder.clear();
    }

    @Override public boolean onPreDraw() {
        // OEM skin updates invalidate these TextViews even while playback is paused.
        view.setTextColors(title.getCurrentTextColor(), subtitle.getCurrentTextColor());
        McLyricEngine.render();
        return true;
    }
    @Override public void onViewAttachedToWindow(View v) { McLyricEngine.render(); }
    @Override public void onViewDetachedFromWindow(View v) { McLyricEngine.release(this, true); }

    private static final class Rebind implements View.OnAttachStateChangeListener {
        private final WeakReference<Object> owner;
        Rebind(Object holder) { owner = new WeakReference<Object>(holder); }
        @Override public void onViewAttachedToWindow(View v) {
            v.removeOnAttachStateChangeListener(this);
            Object current = owner.get(); owner.clear();
            if (current != null) McLyricEngine.bind(current);
        }
        @Override public void onViewDetachedFromWindow(View v) { }
    }

    static Object field(Object value, String name) throws ReflectiveOperationException {
        Field field = value.getClass().getDeclaredField(name);
        field.setAccessible(true);
        return field.get(value);
    }
    static boolean attached(Object owner) throws ReflectiveOperationException {
        return ((View) call(field(owner, "mDockCardItemMediaBinding"), "getRoot")).isAttachedToWindow();
    }
    static Object call(Object value, String method) throws ReflectiveOperationException {
        return value.getClass().getMethod(method).invoke(value);
    }
    static Object manager() throws ReflectiveOperationException {
        return Class.forName("com.hozonauto.netahome.dockcard.media.MediaManager")
                .getMethod("getInstance").invoke(null);
    }
    static int source() throws ReflectiveOperationException {
        Object helper = Class.forName("com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper")
                .getMethod("getInstance").invoke(null);
        return ((Integer) call(helper, "getCurrentSourceType")).intValue();
    }
    static Object media(int source) throws ReflectiveOperationException {
        Method method = manager().getClass().getMethod("getMediaInfo", int.class);
        return method.invoke(manager(), source);
    }
    static void deliverNative(int index, java.util.List<String> lines) throws ReflectiveOperationException {
        manager().getClass().getMethod("lyricChanged", int.class, java.util.List.class)
                .invoke(manager(), index, lines);
    }
    static String text(Object info, String getter) throws ReflectiveOperationException {
        String value = (String) call(info, getter);
        if (value == null) return "";
        if (value.length() > 2048) throw new IllegalArgumentException("Oversized host metadata");
        return value;
    }
    static LyricProtocol.Track track(int source, Object info, long generation) throws ReflectiveOperationException {
        String title = text(info, "getTitle");
        if (title.trim().isEmpty() || "unknow".equals(title)) return null;
        long duration = ((Integer) call(info, "getDuration")).longValue();
        return new LyricProtocol.Track(source, text(info, "getId"), title,
                text(info, "getArtist"), text(info, "getAlbum"), Math.max(0, duration), generation);
    }
}
