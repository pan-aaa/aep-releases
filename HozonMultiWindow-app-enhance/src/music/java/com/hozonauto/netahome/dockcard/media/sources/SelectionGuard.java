package com.hozonauto.netahome.dockcard.media.sources;

import android.os.Looper;

/** Local selection freshness only. This does not authenticate lyrics or synthesize a source track ID. */
public final class SelectionGuard {
    public interface Invalidator {
        void invalidate(String previousKey, String nextKey, long selectionEpoch);
    }
    public static final class Stamp {
        public final String key;
        public final int uiId;
        public final long selectionEpoch, connectionEpoch;
        private Stamp(String key, int id, long selection, long connection) {
            this.key = key; uiId = id; selectionEpoch = selection; connectionEpoch = connection;
        }
        public boolean external() { return !SourceCatalog.isOem(uiId); }
    }
    private static volatile Stamp current = new Stamp("none", 0, 0, 0);
    private static Invalidator invalidator;
    private SelectionGuard() { }
    static void main() {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("Main thread required");
    }
    public static Stamp current() { return current; }
    public static void setInvalidator(Invalidator next) { main(); invalidator = next; }
    static Stamp select(SourceCatalog.Entry entry) {
        main(); StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.SELECTION); Stamp before = current;
        current = new Stamp(entry == null ? "empty" : entry.key, entry == null ? 0 : entry.uiId, before.selectionEpoch + 1, before.connectionEpoch + 1);
        if (invalidator != null) invalidator.invalidate(before.key, current.key, current.selectionEpoch);
        return current;
    }
    static Stamp reconnect() {
        main(); StrictAppSelectionOwner.revoke(StrictAppSelectionOwner.RECONNECT); Stamp before = current;
        current = new Stamp(before.key, before.uiId, before.selectionEpoch, before.connectionEpoch + 1);
        return current;
    }
    public static boolean accepts(Stamp stamp) { return stamp != null && stamp == current; }
    public static boolean externalSelected() { return current.uiId != 0 && current.external(); }
    public static boolean emptySelected() { return "empty".equals(current.key); }
    public static boolean permitsAnonymousOem() { return !emptySelected() && !externalSelected(); }
    /** OEM commands follow the selection epoch. Browser reconnect must not drop the old OEM pause. */
    public static Runnable guardCurrent(final Runnable event) {
        final Stamp captured = current;
        return new Runnable() {
            @Override public void run() {
                Stamp live = current;
                if (captured.selectionEpoch == live.selectionEpoch && captured.key.equals(live.key)) event.run();
            }
        };
    }
    /** Drop a legacy event queued before selection, connection replacement, detach, or source removal. */
    public static Runnable guardLegacy(final Runnable event) {
        final Stamp captured = current;
        return new Runnable() {
            @Override public void run() {
                if (accepts(captured) && permitsAnonymousOem()) event.run();
            }
        };
    }
    /** External sources are metadata-only until a separate source-origin contract is integrated. */
    public static boolean permitsStrictLyrics(Stamp stamp) { return false; }
    // Selection freshness alone grants no source permission, including OEM. Mainline owns strict source proof.
}
