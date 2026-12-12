package com.hozonauto.multiwindow.roadtest;
/** Compile-only ABI, never executed or included in DEX. */
public class RoadTestLog {
    public static long[] ssDiagnosticCounters() { throw new UnsupportedOperationException("compile only"); }
    public static void ssLog(String tag, String message) { throw new UnsupportedOperationException("compile only"); }
    public static long ssPerfWorker(long callbackNs, long preparedNs) { throw new UnsupportedOperationException("compile only"); }
    public static void ssPerfWorkerEnd(long owner, boolean returned) { throw new UnsupportedOperationException("compile only"); }
    public static boolean ssSystemLog(int level,String module,String event,String text,Throwable error) { throw new UnsupportedOperationException("compile only"); }
    public static String ssLogcatCountersBeforeDispatch() { throw new UnsupportedOperationException("compile only"); }
}
