package com.hozonauto.netahome.dockcard.media;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import com.hozonauto.netahome.dockcard.media.sources.SelectionGuard;
import com.hozonauto.netahome.dockcard.media.sources.SourceRuntime;
import java.lang.ref.WeakReference;

/** Local accepted-metadata order only; no source playback instance or lyric authority. */
public final class OemCoverGuard {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Object LOCK = new Object();
    private static final Ticket[] CURRENT = new Ticket[11];
    private static final Runnable EMPTY = new Runnable() { @Override public void run() { } };
    private OemCoverGuard() { }

    private static void main() {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("Main metadata ingress required");
    }
    /** Called before the original metadata setters, including no-cover and no-decode updates. */
    public static Object begin(int source, CardMediaInfo target, String id, String title,
            String artist, String album, int duration, boolean newSong) {
        main();
        if (source < 1 || source >= CURRENT.length || target == null) return null;
        synchronized (LOCK) {
            Ticket previous = CURRENT[source];
            boolean pending = previous != null && previous.work != null;
            SelectionGuard.Stamp stamp = SelectionGuard.current();
            TrackIdentity track = new TrackIdentity(id, title, artist, album, duration);
            // The host comparison is coarse; do not carry an older song's true into another tuple.
            boolean carry = !newSong && previous != null && previous.target.get() == target
                    && previous.stamp == stamp && freshLocked(previous)
                    && track.same(previous.track) && previous.pendingNewSong;
            invalidateLocked(source);
            Ticket next = new Ticket(source, target, stamp, pending, track, newSong || carry);
            CURRENT[source] = next;
            return next;
        }
    }
    /** An unchanged URL/size must not discard a pending BT decode without replacing it. */
    public static boolean replacesPending(Object revision) {
        synchronized (LOCK) {
            return revision instanceof Ticket && freshLocked((Ticket) revision) && ((Ticket) revision).replacesPending;
        }
    }
    /** Invalidates before either map.put or map.remove. No UI, Binder or decode here. */
    public static void invalidateSource(int source) {
        if (source < 1 || source >= CURRENT.length) return;
        synchronized (LOCK) { invalidateLocked(source); }
    }
    /** reset reuses the same object, so map identity alone cannot reject its old work. */
    public static void invalidateTarget(CardMediaInfo target) {
        synchronized (LOCK) {
            for (int source = 1; source < CURRENT.length; source++) {
                Ticket ticket = CURRENT[source];
                if (ticket != null && ticket.target.get() == target) invalidateLocked(source);
            }
        }
    }
    private static void invalidateLocked(int source) {
        Ticket old = CURRENT[source];
        CURRENT[source] = null;
        if (old != null) {
            old.pendingNewSong = false;
            old.track = null;
        }
        if (old != null && old.work != null) {
            Work task = old.work;
            old.work = null;
            task.cancelled = true;
            task.encoded = null;
            MAIN.removeCallbacks(task.delivery);
            recycle(task.decoded);
            task.decoded = null;
        }
    }
    /** Factory is called on MAIN at the old submit seam; existing two workers execute its result. */
    public static Runnable work(MediaStatusManager owner, int source, byte[] encoded, Object revision) {
        main();
        if (!(revision instanceof Ticket) || encoded == null) return EMPTY;
        synchronized (LOCK) {
            Ticket ticket = (Ticket) revision;
            if (ticket.source != source || !freshLocked(ticket) || ticket.work != null) return EMPTY;
            Work next = new Work(owner, ticket, encoded);
            ticket.work = next;
            return next;
        }
    }
    /** Both synchronous metadata notification and decoded delivery consume the current track bit. */
    public static void notifyCurrent(MediaStatusManager owner, int source, boolean newSong, Object revision) {
        main();
        if (owner == null) return;
        if (!(revision instanceof Ticket)) {
            // Preserve the original synchronous callback for an out-of-scope source.
            MediaStatusManager.access$2400(owner, source, newSong);
            return;
        }
        final boolean changed;
        synchronized (LOCK) {
            Ticket ticket = (Ticket) revision;
            if (ticket.source != source || !freshLocked(ticket)
                    || MediaManager.getInstance().getMediaInfo(source) != ticket.target.get()) return;
            changed = ticket.pendingNewSong;
            ticket.pendingNewSong = false;
        }
        // Keep the original five-second bookkeeping and queued UI notification body intact.
        MediaStatusManager.access$2400(owner, source, changed);
    }
    private static boolean freshLocked(Ticket ticket) {
        return CURRENT[ticket.source] == ticket && SelectionGuard.accepts(ticket.stamp)
                && SourceRuntime.allowOemMetadata(ticket.source) && ticket.target.get() != null;
    }
    private static void recycle(Bitmap bitmap) {
        if (bitmap != null) bitmap.recycle(); // Only a private, never-published decode result.
    }
    private static final class Ticket {
        final int source;
        final WeakReference<CardMediaInfo> target;
        final SelectionGuard.Stamp stamp;
        final boolean replacesPending;
        TrackIdentity track; // LOCK only; released on invalidation, never logged or exported.
        boolean pendingNewSong; // LOCK only; independent of cancellable cover Work.
        Work work; // LOCK only; cleared on invalidation and delivery.
        Ticket(int id, CardMediaInfo info, SelectionGuard.Stamp captured, boolean pending,
                TrackIdentity identity, boolean changed) {
            source = id; target = new WeakReference<CardMediaInfo>(info); stamp = captured;
            replacesPending = pending;
            track = identity; pendingNewSong = changed;
        }
    }
    private static final class TrackIdentity {
        final String id, title, artist, album;
        final int duration;
        TrackIdentity(String valueId, String valueTitle, String valueArtist, String valueAlbum, int valueDuration) {
            id = valueId; title = valueTitle; artist = valueArtist; album = valueAlbum; duration = valueDuration;
        }
        boolean same(TrackIdentity other) {
            return other != null && duration == other.duration && TextUtils.equals(id, other.id)
                    && TextUtils.equals(title, other.title) && TextUtils.equals(artist, other.artist)
                    && TextUtils.equals(album, other.album);
        }
    }
    private static final class Work implements Runnable {
        final WeakReference<MediaStatusManager> owner;
        final Ticket ticket;
        byte[] encoded; // LOCK only; old queued input is released without waiting for the executor.
        Bitmap decoded;
        boolean cancelled;
        final Runnable delivery = new Runnable() { @Override public void run() { deliver(); } };
        Work(MediaStatusManager manager, Ticket revision, byte[] bytes) {
            owner = new WeakReference<MediaStatusManager>(manager);
            ticket = revision; encoded = bytes;
        }
        @Override public void run() {
            final byte[] bytes;
            synchronized (LOCK) {
                bytes = encoded; encoded = null;
                if (cancelled || bytes == null || !freshLocked(ticket)) {
                    if (ticket.work == this) ticket.work = null;
                    return;
                }
            }
            Bitmap result;
            try { result = BitmapFactory.decodeByteArray(bytes, 0, bytes.length); }
            catch (RuntimeException | OutOfMemoryError failed) {
                synchronized (LOCK) { if (ticket.work == this) ticket.work = null; }
                try { com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(Log.WARN, "music", "OemCoverOrder", "decode_failed source=" + ticket.source, failed); } catch (Throwable ignored) { }
                return;
            }
            synchronized (LOCK) {
                if (cancelled || !freshLocked(ticket)) {
                    if (ticket.work == this) ticket.work = null;
                    recycle(result);
                    return;
                }
                decoded = result;
                if (!MAIN.post(delivery)) {
                    decoded = null;
                    if (ticket.work == this) ticket.work = null;
                    recycle(result);
                }
            }
        }
        private void deliver() {
            main();
            final MediaStatusManager manager;
            synchronized (LOCK) {
                Bitmap result = decoded;
                decoded = null;
                if (ticket.work == this) ticket.work = null;
                CardMediaInfo target = ticket.target.get();
                manager = owner.get();
                if (cancelled || !freshLocked(ticket) || manager == null
                        || MediaManager.getInstance().getMediaInfo(ticket.source) != target) {
                    recycle(result);
                    return;
                }
                target.setCover(result); // MAIN; ownership transfers to the original cache/view.
            }
            // Original callback body still owns new-song bookkeeping and queued UI notification.
            notifyCurrent(manager, ticket.source, false, ticket);
        }
    }
}
