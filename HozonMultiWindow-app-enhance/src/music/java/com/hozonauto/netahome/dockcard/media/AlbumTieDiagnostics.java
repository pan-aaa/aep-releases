package com.hozonauto.netahome.dockcard.media;

/** v9 numeric decision only; no album, title, token or directory ID is retained. */
final class AlbumTieDiagnostics {
    private static final String[] FIELDS = {"tie_ids", "source_album", "tie_albums_complete",
            "exact_album_ids", "decision"};
    private AlbumTieDiagnostics() { }

    static boolean valid(int[] v) {
        if (v == null || v.length != 5 || v[0] < 0 || v[0] > 10 || v[1] < 0 || v[1] > 1
                || v[2] < 0 || v[2] > 1 || v[3] < 0 || v[3] > v[0] || v[4] < 0 || v[4] > 3) return false;
        if ((v[1] == 0 || v[2] == 0) && v[3] != 0) return false;
        if (v[4] == 0) return v[0] == 0 && v[2] == 0 && v[3] == 0;
        if (v[4] == 1) return v[0] == 1 && v[2] == 0 && v[3] == 0;
        if (v[0] < 2) return false;
        if (v[4] == 2) return v[1] == 1 && v[2] == 1 && v[3] == 1;
        return !(v[1] == 1 && v[2] == 1 && v[3] == 1);
    }

    static String fields(int[] values) {
        StringBuilder text = new StringBuilder();
        for (int i = 0; i < FIELDS.length; i++) text.append(' ').append(FIELDS[i]).append('=').append(values[i]);
        return text.toString();
    }
}
