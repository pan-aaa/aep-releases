package com.hozonauto.netahome.dockcard.media;

/** Two bounded integers only. Causes are the first failed original predicate group. */
final class PauseBoundaryDiagnostics {
    private PauseBoundaryDiagnostics() { }
    static boolean valid(int phase,int cause) {
        return phase==1 && cause>=1 && cause<=8
                || phase==2 && cause>=1 && cause<=3
                || phase==3 && cause>=0 && cause<=17;
    }
    static String fields(int phase,int cause) {
        return " pause_phase="+phase+" pause_cause="+cause;
    }
}
