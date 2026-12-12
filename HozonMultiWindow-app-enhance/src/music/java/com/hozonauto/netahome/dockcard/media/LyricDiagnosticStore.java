package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import android.util.Log;
import java.util.concurrent.atomic.AtomicLong;

/** Existing logical admission counters plus a bounded v12 journal on the diagnostic worker.
 * Historical APPENDED counters count logical calls, not sink acceptance or delivery.
 */
final class LyricDiagnosticStore {
    private static final AtomicLong FAILURES=new AtomicLong(),CONTENTIONS=new AtomicLong(),ROTATIONS=new AtomicLong(),
            EVENT_BUDGET_DROPPED=new AtomicLong(),HEALTH_BUDGET_DROPPED=new AtomicLong(),HEALTH_ENQUEUED=new AtomicLong(),
            HEALTH_REJECTED=new AtomicLong(),EVENT_REJECTED=new AtomicLong(),HEALTH_APPENDED=new AtomicLong(),
            EVENT_APPENDED=new AtomicLong(),WRITER_ENQUEUED=new AtomicLong(),LAST_WARNING=new AtomicLong(),
            HEALTH_ATTEMPTS=new AtomicLong(),APPEND_ATTEMPTS=new AtomicLong(),BACKOFF_SKIPPED=new AtomicLong();
    private static final Budget HEALTH=new Budget(8,500L),FAILURE=new Budget(16,5000L),MILESTONE=new Budget(8,10000L);
    private static java.io.File journalDirectory;
    private static long journalBackoffUntil,journalWritten,journalFailures,journalDropped;
    private LyricDiagnosticStore() { }
    static void journalInitialize() {
        try {
            java.io.File storage=android.os.Environment.getExternalStorageDirectory();
            java.io.File directory=new java.io.File(storage,"Mutwindown/lyrics");
            if(!directory.isDirectory() && !directory.mkdirs()) throw new java.io.IOException("directory");
            journalDirectory=directory;
        } catch(Throwable unavailable) { journalFailures++;journalBackoffUntil=SystemClock.elapsedRealtime()+60000L; }
    }
    static void journal(String row) {
        try {
            long now=SystemClock.elapsedRealtime();
            if(now<journalBackoffUntil) { journalDropped++;return; }
            if(journalDirectory==null) journalInitialize();
            if(journalDirectory==null) { journalDropped++;return; }
            if(row==null || row.length()>4096 || row.indexOf('\n')>=0 || row.indexOf('\r')>=0) { journalDropped++;return; }
            byte[] bytes=(" | music_diag | "+row+"\n").getBytes(java.nio.charset.StandardCharsets.UTF_8);
            try(java.io.RandomAccessFile gate=new java.io.RandomAccessFile(new java.io.File(journalDirectory,"lyric-events.lock"),"rw");
                    java.nio.channels.FileChannel channel=gate.getChannel()) {
                java.nio.channels.FileLock lock=channel.tryLock();
                if(lock==null) { journalDropped++;return; }
                try {
                    java.io.File current=new java.io.File(journalDirectory,"lyric-events-0.log");
                    if(current.length()+bytes.length>524288L) {
                        java.io.File oldest=new java.io.File(journalDirectory,"lyric-events-2.log");
                        java.io.File previous=new java.io.File(journalDirectory,"lyric-events-1.log");
                        if(oldest.exists() && !oldest.delete()) throw new java.io.IOException("rotation");
                        if(previous.exists() && !previous.renameTo(oldest)) throw new java.io.IOException("rotation");
                        if(current.exists() && !current.renameTo(previous)) throw new java.io.IOException("rotation");
                    }
                    try(java.io.FileOutputStream stream=new java.io.FileOutputStream(current,true)) { stream.write(bytes); }
                    journalWritten++;
                } finally { lock.release(); }
            }
        } catch(Throwable unavailable) {
            journalFailures++;journalDropped++;journalBackoffUntil=SystemClock.elapsedRealtime()+60000L;
        }
    }
    static String journalCounters() {
        return " journal_written_before="+journalWritten+" journal_failures_before="+journalFailures
                +" journal_dropped_before="+journalDropped;
    }
    static long increment(AtomicLong counter) {
        long value;
        do { value=counter.get();if(value==Long.MAX_VALUE) return value; }
        while(!counter.compareAndSet(value,value+1));
        return value+1;
    }
    private static final class Budget {
        final int cap;final long interval;
        int tokens;long at;
        Budget(int capacity,long refill) { cap=capacity;tokens=capacity;interval=refill; }
        synchronized boolean take() {
            long now=SystemClock.elapsedRealtime();
            if(at==0 || now<at) at=now;
            long refill=(now-at)/interval;
            if(refill>0) { tokens=(int)Math.min(cap,tokens+refill);at=now; }
            if(tokens==0) return false;
            tokens--;return true;
        }
    }
    static boolean healthAdmission() {
        increment(HEALTH_ATTEMPTS);
        if(HEALTH.take()) return true;
        increment(HEALTH_BUDGET_DROPPED);warning("health_budget");return false;
    }
    static boolean eventAdmission(boolean failure) {
        if((failure?FAILURE:MILESTONE).take()) return true;
        increment(EVENT_BUDGET_DROPPED);warning("event_budget");return false;
    }
    static void enqueued(boolean health) {
        increment(WRITER_ENQUEUED);if(health) increment(HEALTH_ENQUEUED);
    }
    static void rejected(boolean health) {
        increment(health?HEALTH_REJECTED:EVENT_REJECTED);warning(health?"health_queue":"event_queue");
    }
    static void workerFailure() { increment(FAILURES);warning("worker"); }
    static void captureFailure() { increment(FAILURES);warning("capture"); }
    // Legacy 14-slot ABI remains unchanged. Slots 1,2,13 are file-era not-applicable placeholders.
    // Slots 8,9,12 count write() calls only; write() never waits for a sink result.
    static long[] counters() {
        return new long[]{FAILURES.get(),CONTENTIONS.get(),ROTATIONS.get(),EVENT_BUDGET_DROPPED.get(),
                HEALTH_BUDGET_DROPPED.get(),HEALTH_ENQUEUED.get(),HEALTH_REJECTED.get(),EVENT_REJECTED.get(),
                HEALTH_APPENDED.get(),EVENT_APPENDED.get(),WRITER_ENQUEUED.get(),HEALTH_ATTEMPTS.get(),
                APPEND_ATTEMPTS.get(),BACKOFF_SKIPPED.get()};
    }
    private static void warning(String reason) {
        try {
            long now=SystemClock.elapsedRealtime(),last=LAST_WARNING.get();
            if(last!=0 && now-last<1000L || !LAST_WARNING.compareAndSet(last,now)) return;
            // Fixed reasons only. Existing direct logcat seam; no recursive fallback or delivery guarantee.
            com.hozonauto.multiwindow.roadtest.RoadTestLog.ssSystemLog(Log.WARN,"music","LyricHealthDiag","reason="+reason+" capture_or_worker_failures="+FAILURES.get()+" health_enqueued="+HEALTH_ENQUEUED.get()
                    +" health_queue_rejected="+HEALTH_REJECTED.get()+" event_queue_rejected="+EVENT_REJECTED.get()
                    +" health_budget_dropped="+HEALTH_BUDGET_DROPPED.get()+" event_budget_dropped="+EVENT_BUDGET_DROPPED.get()
                    +" health_logical_admission_calls="+HEALTH_APPENDED.get()+" event_logical_admission_calls="+EVENT_APPENDED.get()
                    +" health_attempts="+HEALTH_ATTEMPTS.get()+" logical_admission_calls="+APPEND_ATTEMPTS.get()
                    +" sink=logcat store_counters_scope=logical_admission store_snapshot=non_atomic file_io=false old_io_metrics_applicable=false logcat_delivery=unknown",null);
        } catch(Throwable ignored) { }
    }
    static void write(String tag,String fields) {
        // Each existing caller sends this row via RoadTestLog immediately afterward.
        if (!"lyric_health".equals(tag) && !"music_diag".equals(tag)) return;
        increment(APPEND_ATTEMPTS);
        increment("lyric_health".equals(tag) ? HEALTH_APPENDED : EVENT_APPENDED);
    }
}
