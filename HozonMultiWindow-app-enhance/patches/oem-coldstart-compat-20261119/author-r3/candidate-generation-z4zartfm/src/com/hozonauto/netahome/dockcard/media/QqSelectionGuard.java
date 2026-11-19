package com.hozonauto.netahome.dockcard.media;

import android.media.session.MediaSession;
import java.lang.ref.WeakReference;

/** Single binding lease over an authoritative selection record. This grants no QQ API permission. */
public final class QqSelectionGuard implements QqServiceBinding.SelectionGuard {
    public static final int VALID = 0;
    public static final int MISSING_OWNER = 1;
    public static final int MISSING_SELECTION = 2;
    public static final int SELECTION_CHANGED = 3;
    public static final int HOLDER_GONE = 4;
    public static final int OWNER_UNAVAILABLE = 5;
    public static final int REVOKED = 6;
    public static final int RELEASED = 7;

    public interface InvalidationListener { void invalidated(); }

    /**
     * Implemented only by the host's actual selection owner, on its local main thread.
     * Unknown mapping or detached holder returns null. current() keeps the same Selection object
     * only while holder/source/user/token and both epochs remain current. Every replacement uses
     * a new record; an old record must never be restored. No active-session or UI-id inference.
     * register/unregister are synchronous; registration may immediately report invalidation.
     * Selection, connection, user/token, holder detach and source removal notify every subscriber.
     */
    public interface Owner {
        Selection current();
        void register(InvalidationListener listener);
        void unregister(InvalidationListener listener);
    }

    /** Values supplied by the authoritative owner, not discovered or authenticated by this class. */
    public static final class Selection {
        private final WeakReference<Object> holder;
        public final String sourceKey;
        public final int userId;
        public final long selectionGeneration, connectionGeneration;
        public final MediaSession.Token token;

        public Selection(Object selectedHolder, String selectedSourceKey, int selectedUser,
                         long selectionEpoch, long connectionEpoch, MediaSession.Token selectedToken) {
            if (selectedHolder == null || selectedToken == null || (selectedUser != 0 && selectedUser != 10)
                    || selectionEpoch <= 0 || connectionEpoch <= 0
                    || !("oem:qq".equals(selectedSourceKey)
                        || ("app:" + QqServiceBinding.PACKAGE).equals(selectedSourceKey)))
                throw new IllegalArgumentException("Authoritative QQ holder/source/user/token/epochs required");
            holder = new WeakReference<Object>(selectedHolder);
            sourceKey = selectedSourceKey; userId = selectedUser; token = selectedToken;
            selectionGeneration = selectionEpoch; connectionGeneration = connectionEpoch;
        }
    }

    private final Owner owner;
    private final Selection selected;
    private boolean claimed, registered, ended;
    private int reason;
    private Runnable onInvalidated;
    private final InvalidationListener changes = new InvalidationListener() {
        @Override public void invalidated() {
            LyricProtocol.requireLocalMain();
            terminate(REVOKED, true);
        }
    };

    /** Missing owner or unknown selection produces a permanently rejecting guard. */
    public static QqSelectionGuard capture(Owner owner) {
        LyricProtocol.requireLocalMain();
        Selection selection = null;
        int failure = owner == null ? MISSING_OWNER : VALID;
        if (owner != null) {
            try { selection = owner.current(); if (selection == null) failure = MISSING_SELECTION; }
            catch (RuntimeException unavailable) { failure = OWNER_UNAVAILABLE; }
        }
        return new QqSelectionGuard(owner, selection, failure);
    }

    private QqSelectionGuard(Owner source, Selection selection, int failure) {
        owner = source; selected = selection; reason = failure; ended = failure != VALID;
    }

    @Override public boolean isCurrent(int userId, long generation, MediaSession.Token token) {
        LyricProtocol.requireLocalMain();
        if (ended) return false;
        int failure = VALID;
        try {
            if (selected == null || owner == null) failure = MISSING_SELECTION;
            else if (selected.holder.get() == null) failure = HOLDER_GONE;
            else if (selected.userId != userId || selected.selectionGeneration != generation
                    || token == null || !selected.token.equals(token) || owner.current() != selected)
                failure = SELECTION_CHANGED;
        } catch (RuntimeException unavailable) { failure = OWNER_UNAVAILABLE; }
        if (failure != VALID) terminate(failure, true);
        return !ended;
    }

    /** Validate another attempt against the claimed selection, never against its supplied epochs/token. */
    boolean permitsValidation(Runnable subscriber) {
        LyricProtocol.requireLocalMain();
        if (ended || subscriber == null) return false;
        if (!claimed || onInvalidated == subscriber) return true;
        // Keep real owner loss observable, while isolating the second attempt's arguments.
        isCurrent(selected.userId, selected.selectionGeneration, selected.token);
        return false;
    }

    /** One guard can back one binding attempt; a closed lease cannot be reused. */
    boolean start(Runnable invalidated) {
        LyricProtocol.requireLocalMain();
        if (claimed || ended || invalidated == null) return false;
        claimed = true; onInvalidated = invalidated;
        if (!isCurrent(selected.userId, selected.selectionGeneration, selected.token)) return false;
        try {
            registered = true;
            owner.register(changes);
        } catch (RuntimeException unavailable) { terminate(OWNER_UNAVAILABLE, true); }
        return isCurrent(selected.userId, selected.selectionGeneration, selected.token);
    }

    void release(Runnable subscriber) {
        LyricProtocol.requireLocalMain();
        if (subscriber != null && onInvalidated == subscriber) terminate(RELEASED, false);
    }

    long connectionGeneration() { return selected.connectionGeneration; }
    String sourceKey() { return selected.sourceKey; }

    public int rejectionReason() { LyricProtocol.requireLocalMain(); return reason; }

    private void terminate(int failure, boolean notify) {
        if (ended) return;
        ended = true; reason = failure;
        Runnable callback = onInvalidated; onInvalidated = null;
        if (registered) {
            registered = false;
            try { owner.unregister(changes); } catch (RuntimeException unavailable) { /* Local lease is ended. */ }
        }
        if (notify && callback != null) callback.run();
    }
}
