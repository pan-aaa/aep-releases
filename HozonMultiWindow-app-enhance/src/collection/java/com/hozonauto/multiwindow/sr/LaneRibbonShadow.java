package com.hozonauto.multiwindow.sr;

/** Bounded, diagnostic-only proposal. Never mutates OEM input or output arrays. */
public final class LaneRibbonShadow {
    public static volatile boolean ENABLED = true;
    private static final int MAX_LANES = 8, MAX_POINTS = 64;
    private boolean identityVerified, held;
    private long identityEpoch, maxGapNs, lastNs;
    private byte heldId;
    private String summary = " ribbon_shadow=not_observed";

    /** No live caller is supplied until ID lifetime/epoch/age have evidence. */
    public synchronized void configureIdentity(boolean verified, long epoch, long maximumGapNs) {
        identityVerified = verified && maximumGapNs > 0;
        identityEpoch = epoch;
        maxGapNs = maximumGapNs;
        clear("identity_contract_changed");
    }

    /** Direct-array hook; copied rows are bounded and explicitly non-atomic. */
    public synchronized void update(String result, byte[] state, byte[] ids,
            float[] c0, float[] c1, float[] c2, float[] c3,
            float[] outputX, float[] outputY, long nowNs) {
        if (!"generated".equals(result)) {
            clear("gate_off".equals(result) ? "gate_off" : "result_unavailable");
            return;
        }
        Frame f = Frame.copy(state, ids, c0, c1, c2, c3);
        if (f == null) { clear("shape_or_capacity_invalid"); return; }
        int baseline = signedMinimum(f);
        if (baseline < 0) { clear("no_candidate"); return; }
        if (!f.curveValid(baseline)) { clear("baseline_nonfinite"); return; }
        int proposal = baseline;
        Curve curve = sample(f, baseline, outputX);
        if (curve == null) { clear("query_or_polynomial_invalid"); return; }
        String reason = "identity_unverified";
        boolean identityUsable = identityVerified && uniqueIds(f);
        if (identityUsable) {
            // A local monotonic clock limits holding; it is not the source timestamp.
            boolean continuous = held && nowNs > lastNs && nowNs - lastNs <= maxGapNs;
            int previous = continuous ? find(f, heldId) : -1;
            if (previous >= 0 && f.state[previous] == 1 && f.curveValid(previous)) {
                proposal = previous; reason = "verified_id_current_frame";
            } else {
                reason = held ? "identity_lost_or_expired" : "identity_seed";
            }
            heldId = f.ids[proposal]; held = true; lastNs = nowNs;
        } else {
            held = false; lastNs = 0; heldId = 0;
            if (identityVerified) reason = "id_missing_zero_or_duplicate";
        }
        if (proposal != baseline) curve = sample(f, proposal, outputX);
        if (curve == null) { clear("proposal_polynomial_invalid"); return; }
        int outputCount = outputX != null && outputY != null
                && outputX.length == outputY.length && outputX.length <= MAX_POINTS
                ? outputX.length : -1;
        // No raw list is emitted. A strict ASCII length bound is enforced before storage.
        StringBuilder b = new StringBuilder(400);
        b.append(" ribbon_shadow=proposal_only atomic=false role=unknown unit=unknown")
            .append(" baseline_slot=").append(baseline).append(" proposal_slot=").append(proposal)
            .append(" raw_id=").append(f.ids == null ? "unknown" : Byte.toString(f.ids[proposal]))
            .append(" reason=").append(reason).append(" identity_epoch=").append(identityEpoch)
            .append(" differs=").append(baseline != proposal)
            .append(" cubic_queries=").append(curve == null ? 0 : curve.x.length)
            .append(" output_count=").append(outputCount)
            .append(" domain=unverified target=unknown polygon=unavailable rendered=unknown");
        if (curve != null) b.append(" cubic_first=").append(curve.y[0])
            .append(" cubic_last=").append(curve.y[curve.y.length - 1]);
        summary = b.length() <= 512 ? b.toString() : " ribbon_shadow=summary_overflow";
        // Raw start/end coordinates are not treated as a polynomial domain without evidence.
    }

    /** Uses the existing geom_decision_pts builder; has no log sink or rate limiter. */
    public synchronized void appendTo(StringBuilder target) { target.append(summary); }

    private void clear(String reason) {
        held = false; heldId = 0; lastNs = 0;
        // Only fixed internal reason strings enter the wire.
        summary = " ribbon_shadow=cleared reason=" + reason
            + " atomic=false target=unknown polygon=unavailable rendered=unknown";
    }

    /** Mirrors original state==1, strict signed-C0 comparison, including NaN skip. */
    public static int signedMinimum(Frame f) {
        float minimum = Float.MAX_VALUE;
        int selected = -1;
        for (int i = 0; i < f.count; i++) {
            if (f.state[i] == 1 && f.c[0][i] < minimum) {
                minimum = f.c[0][i]; selected = i;
            }
        }
        return selected;
    }

    private static boolean uniqueIds(Frame f) {
        if (f.ids == null) return false;
        for (int i = 0; i < f.count; i++) {
            if (f.state[i] != 1) continue;
            if (f.ids[i] == 0) return false;
            // Compare against every row: an inactive duplicate is still ambiguous identity.
            for (int j = 0; j < f.count; j++) if (j != i && f.ids[i] == f.ids[j]) return false;
        }
        return true;
    }

    private static int find(Frame f, byte id) {
        for (int i = 0; i < f.count; i++) if (f.ids[i] == id) return i;
        return -1;
    }

    /** Full raw cubic, never labelled as the original OEM n_y or a physical lane centre. */
    public static Curve sample(Frame f, int slot, float[] query) {
        if (f == null || !f.curveValid(slot) || query == null
                || query.length == 0 || query.length > MAX_POINTS) return null;
        float[] x = query.clone(), y = new float[x.length];
        for (int i = 0; i < x.length; i++) {
            if (!finite(x[i])) return null;
            y[i] = ((f.c[3][slot] * x[i] + f.c[2][slot]) * x[i]
                + f.c[1][slot]) * x[i] + f.c[0][slot];
            if (!finite(y[i])) return null;
        }
        return new Curve(x, y);
    }

    /**
     * Offline polygon computation only. No live target/adjacency/renderer is supplied.
     * verifiedPair means caller has proved SAME frame, coordinates, units, pairing AND visible domain.
     * first/second are explicit slots, never ID ranks. Unknown proof fails closed.
     */
    public static Curve corridor(Frame f, int first, int second, float[] query,
            boolean verifiedPair, float visibleMinX, float visibleMaxX) {
        if (!verifiedPair || f == null || first == second || !finite(visibleMinX)
                || !finite(visibleMaxX) || visibleMaxX <= visibleMinX
                || first < 0 || second < 0 || first >= f.count || second >= f.count
                || f.state[first] != 1 || f.state[second] != 1) return null;
        Curve a = sample(f, first, query), b = sample(f, second, query);
        if (a == null || b == null || a.x.length < 2) return null;
        for (int i = 0; i < a.x.length; i++) {
            if (a.x[i] < visibleMinX || a.x[i] > visibleMaxX
                    || (i > 0 && a.x[i] <= a.x[i - 1]) || b.y[i] <= a.y[i]) return null;
        }
        // Cubic separation must stay positive BETWEEN queries as well as at vertices.
        double d0 = (double)f.c[0][second] - f.c[0][first];
        double d1 = (double)f.c[1][second] - f.c[1][first];
        double d2 = (double)f.c[2][second] - f.c[2][first];
        double d3 = (double)f.c[3][second] - f.c[3][first];
        double lo = a.x[0], hi = a.x[a.x.length - 1];
        if (!positiveGap(d0, d1, d2, d3, lo, hi)) return null;
        int n = a.x.length;
        float[] x = new float[n * 2], y = new float[n * 2];
        for (int i = 0; i < n; i++) {
            x[i] = a.x[i]; y[i] = a.y[i];
            x[n + i] = b.x[n - 1 - i]; y[n + i] = b.y[n - 1 - i];
        }
        return new Curve(x, y);
    }

    private static boolean positiveGap(double a, double b, double c, double d, double lo, double hi) {
        if (!(value(a, b, c, d, lo) > 0) || !(value(a, b, c, d, hi) > 0)) return false;
        if (d == 0) return c == 0 || positiveAt(a, b, c, d, -b / (2 * c), lo, hi);
        double discriminant = 4 * c * c - 12 * d * b;
        if (discriminant < 0) return true;
        double root = Math.sqrt(discriminant);
        return positiveAt(a, b, c, d, (-2 * c - root) / (6 * d), lo, hi)
            && positiveAt(a, b, c, d, (-2 * c + root) / (6 * d), lo, hi);
    }

    private static boolean positiveAt(double a, double b, double c, double d,
            double x, double lo, double hi) {
        return x <= lo || x >= hi || value(a, b, c, d, x) > 0;
    }

    private static double value(double a, double b, double c, double d, double x) {
        return ((d * x + c) * x + b) * x + a;
    }

    private static boolean finite(float x) { return !Float.isNaN(x) && !Float.isInfinite(x); }

    public static final class Frame {
        private final int count;
        private final byte[] state, ids;
        private final float[][] c;
        private Frame(byte[] s, byte[] id, float[][] coefficients) {
            state = s; ids = id; c = coefficients; count = s.length;
        }
        public static Frame copy(byte[] state, byte[] ids, float[] c0, float[] c1, float[] c2, float[] c3) {
            if (state == null || c0 == null || c1 == null || c2 == null || c3 == null) return null;
            int n = state.length;
            if (n == 0 || n > MAX_LANES || c0.length != n || c1.length != n
                    || c2.length != n || c3.length != n || (ids != null && ids.length != n)) return null;
            return new Frame(state.clone(), ids == null ? null : ids.clone(),
                new float[][]{c0.clone(), c1.clone(), c2.clone(), c3.clone()});
        }
        private boolean curveValid(int slot) {
            if (slot < 0 || slot >= count) return false;
            for (int i = 0; i < 4; i++) if (!finite(c[i][slot])) return false;
            return true;
        }
    }

    /** Private owned arrays; readback is a copy so neither renderer nor caller can mutate state. */
    public static final class Curve {
        private final float[] x, y;
        private Curve(float[] xs, float[] ys) { x = xs; y = ys; }
        public float[] x() { return x.clone(); }
        public float[] y() { return y.clone(); }
    }
}
