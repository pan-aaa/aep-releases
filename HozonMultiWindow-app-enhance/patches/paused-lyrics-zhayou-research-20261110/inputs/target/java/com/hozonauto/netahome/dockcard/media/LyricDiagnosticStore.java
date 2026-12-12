package com.hozonauto.netahome.dockcard.media;

import android.os.SystemClock;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicLong;

/** RoadTestLog canonical-path / nonblocking-lock seam, narrowed to four fixed owned slots.
 * Health and events each own 2 x 1,000,000 bytes. No directory enumeration or timer.
 * Disk work is writer-only. Admission, metrics and logcat never acquire the disk monitor.
 */
final class LyricDiagnosticStore {
    private static final String ROOT="/storage/emulated/0/Download/zq-log/Mutwindown";
    private static final long MAX_BYTES=1000000L;
    private static final byte[] HEADER=("# Mutwindown lyric diagnostics v2 | lanes=health,events | slots_per_lane=2 | max_bytes=1000000\n").getBytes(StandardCharsets.UTF_8);
    private static final Object DISK=new Object();
    private static final AtomicLong FAILURES=new AtomicLong(),CONTENTIONS=new AtomicLong(),ROTATIONS=new AtomicLong(),
            EVENT_BUDGET_DROPPED=new AtomicLong(),HEALTH_BUDGET_DROPPED=new AtomicLong(),HEALTH_ENQUEUED=new AtomicLong(),
            HEALTH_REJECTED=new AtomicLong(),EVENT_REJECTED=new AtomicLong(),HEALTH_APPENDED=new AtomicLong(),
            EVENT_APPENDED=new AtomicLong(),WRITER_ENQUEUED=new AtomicLong(),LAST_WARNING=new AtomicLong(),
            HEALTH_ATTEMPTS=new AtomicLong(),APPEND_ATTEMPTS=new AtomicLong(),BACKOFF_SKIPPED=new AtomicLong();
    private static final long[] RETRY_AT=new long[2];
    private static final int[] IO_STREAK=new int[2];
    private static final Budget HEALTH=new Budget(8,500L),FAILURE=new Budget(16,5000L),MILESTONE=new Budget(8,10000L);
    private LyricDiagnosticStore() { }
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
            // Fixed reasons only. No RoadTestLog or recursive disk fallback; visible even without a later append.
            Log.w("LyricHealthDiag","reason="+reason+" failures="+FAILURES.get()+" health_enqueued="+HEALTH_ENQUEUED.get()
                    +" health_queue_rejected="+HEALTH_REJECTED.get()+" event_queue_rejected="+EVENT_REJECTED.get()
                    +" health_budget_dropped="+HEALTH_BUDGET_DROPPED.get()+" event_budget_dropped="+EVENT_BUDGET_DROPPED.get()
                    +" health_appended="+HEALTH_APPENDED.get()+" event_appended="+EVENT_APPENDED.get()
                    +" health_attempts="+HEALTH_ATTEMPTS.get()+" append_attempts="+APPEND_ATTEMPTS.get()
                    +" io_backoff_skipped="+BACKOFF_SKIPPED.get());
        } catch(Throwable ignored) { }
    }
    static void write(String tag,String fields) {
        synchronized(DISK) {
            boolean health="lyric_health".equals(tag);
            if(!health && !"music_diag".equals(tag)) return;
            int laneIndex=health?0:1;
            try {
                if(SystemClock.elapsedRealtime()<RETRY_AT[laneIndex]) {
                    increment(BACKOFF_SKIPPED);warning("io_backoff");return;
                }
                increment(APPEND_ATTEMPTS);
                File base=new File(ROOT).getCanonicalFile();
                if(!base.isDirectory() && !base.mkdirs()) throw new java.io.IOException();
                File dir=new File(base,"lyrics");check(base,dir);
                if(!dir.isDirectory() && !dir.mkdir()) throw new java.io.IOException();
                File lockPath=new File(dir,".lyrics.lock");check(dir,lockPath);
                try(RandomAccessFile lockFile=new RandomAccessFile(lockPath,"rw")) {
                    try(FileLock lock=lockFile.getChannel().tryLock()) {
                        if(lock==null) { increment(CONTENTIONS);ioFailure(laneIndex,"lock_contention");return; }
                        check(base,dir);check(dir,lockPath);
                        String lane=health?"health":"events";
                        File first=new File(dir,"lyric-"+lane+"-0.log"),second=new File(dir,"lyric-"+lane+"-1.log");
                        check(dir,first);check(dir,second);
                        if((first.exists() && !first.isFile()) || (second.exists() && !second.isFile())) throw new java.io.IOException();
                        trimOversize(dir,first);trimOversize(dir,second);
                        File current=!first.exists()?first:!second.exists()?first:
                                first.lastModified()==second.lastModified()?
                                        (first.length()<=second.length()?first:second):
                                        first.lastModified()>second.lastModified()?first:second;
                        String timestamp=new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS",Locale.US).format(new Date());
                        byte[] line=(timestamp+" | "+tag+" | "+fields+" [ssLog_recovered store=lyrics failures="+FAILURES.get()
                                +" lock_contentions="+CONTENTIONS.get()+" rotations="+ROTATIONS.get()+" budget_dropped="+EVENT_BUDGET_DROPPED.get()+"]\n").getBytes(StandardCharsets.UTF_8);
                        if(line.length>4096) { ioFailure(laneIndex,"line_bound");return; }
                        boolean rotate=current.length()>MAX_BYTES || current.length()+line.length
                                +(current.length()==0?HEADER.length:0)>MAX_BYTES;
                        if(rotate) current=current.equals(first)?second:first;
                        check(dir,current);
                        boolean append=!rotate,empty=!append || current.length()==0;
                        if(empty) increment(ROTATIONS);
                        try(FileOutputStream out=new FileOutputStream(current,append)) {
                            if(empty) out.write(HEADER);
                            out.write(line);
                        }
                        // Counts a completed append+close, not fsync or survival after power loss.
                        increment(health?HEALTH_APPENDED:EVENT_APPENDED);
                        IO_STREAK[laneIndex]=0;RETRY_AT[laneIndex]=0;
                    }
                }
            } catch(java.nio.channels.OverlappingFileLockException ignored) { increment(CONTENTIONS);ioFailure(laneIndex,"lock_contention"); }
            catch(Throwable ignored) { ioFailure(laneIndex,"append"); }
        }
    }
    private static void ioFailure(int lane,String reason) {
        increment(FAILURES);IO_STREAK[lane]=Math.min(6,IO_STREAK[lane]+1);
        RETRY_AT[lane]=SystemClock.elapsedRealtime()+Math.min(60000L,1000L<<IO_STREAK[lane]);
        warning(reason);
    }
    private static void check(File dir,File file) throws java.io.IOException {
        File canonical=file.getCanonicalFile();
        if(!dir.getCanonicalFile().equals(dir) || !canonical.equals(file.getAbsoluteFile())
                || !dir.equals(canonical.getParentFile())) throw new java.io.IOException();
    }
    private static void trimOversize(File dir,File file) throws java.io.IOException {
        if(file.length()<=MAX_BYTES) return;
        check(dir,file);
        try(FileOutputStream out=new FileOutputStream(file,false)) { out.write(HEADER); }
        increment(ROTATIONS);
    }
}
