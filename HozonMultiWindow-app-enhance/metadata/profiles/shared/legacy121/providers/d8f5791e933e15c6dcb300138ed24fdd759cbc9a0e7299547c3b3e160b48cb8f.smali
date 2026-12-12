.class public Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;
.super Ljava/lang/Object;
.source "RoadTestLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;
    }
.end annotation


# static fields
.field private static final ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final CALLBACKS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_BUSY:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LOG_WRITER:Ljava/lang/Thread;

.field private static final MAX_RECORDS_PER_SECOND:I = 0x100

.field private static final MAX_RECORD_CHARS:I = 0x8000

.field private static final OFFERS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

.field private static final PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final PERF_NAMES:[Ljava/lang/String;

.field private static final PERF_STATE:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[J>;"
        }
    .end annotation
.end field

.field private static final PERF_WORKER:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[J>;"
        }
    .end annotation
.end field

.field private static final PID:I

.field private static final PSS_BACKOFF_NS:J = 0x1bf08eb000L

.field private static final PSS_INTERVAL_NS:J = 0xdf8475800L

.field private static final QUEUE_CAPACITY:I = 0x80

.field private static final QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

.field private static final QUEUE_MEMORY_BYTES:I = 0x100000

.field private static final QUEUE_MESSAGES:[Ljava/lang/String;

.field private static final QUEUE_META:[[J

.field private static final QUEUE_TAGS:[Ljava/lang/String;

.field private static final RESOURCE_ERRORS:[J

.field private static final RESOURCE_GC_KEYS:[Ljava/lang/String;

.field private static final RESOURCE_GC_NAMES:[Ljava/lang/String;

.field private static final RESOURCE_INTERVAL_NS:J = 0x6fc23ac00L

.field private static final RESOURCE_PSS:[J

.field private static final RESOURCE_PSS_KEYS:[Ljava/lang/String;

.field private static final RESOURCE_PSS_NAMES:[Ljava/lang/String;

.field private static final RESOURCE_STATUS:[J

.field private static final RESOURCE_STATUS_BUFFER:[B

.field private static final RESOURCE_STATUS_KEYS:[Ljava/lang/String;

.field private static final RESOURCE_STATUS_NAMES:[Ljava/lang/String;

.field private static final SESSION_NS:J

.field private static final SLOW:[[J

.field private static final SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

.field private static final SYSTEM_BYTES_PER_SECOND:I = 0x40000

.field private static final SYSTEM_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SYSTEM_FIRST:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final SYSTEM_FRAGMENT_BYTES:I = 0x708

.field private static final SYSTEM_IDENTITY:Ljava/lang/String; = "versionProfile=unknown buildId=unknown sourceRevision=l-systemlog-20261203"

.field private static final SYSTEM_PARTS_PER_SECOND:I = 0x80

.field private static final SYSTEM_PAYLOAD_BYTES:I = 0xbb8

.field private static final SYSTEM_RATE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

.field private static final SYSTEM_SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SYSTEM_TAG:Ljava/lang/String; = "MWEnhance"

.field private static final TRUNCATED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final WORKERS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final WORKER_RETURNS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static volatile perfEnabled:Z

.field private static queueBytes:I

.field private static queueHead:I

.field private static queueSize:I

.field private static rateCount:I

.field private static rateWindow:J

.field private static resourceAppendBytes:J

.field private static resourceDiskBytes:J

.field private static resourceDiskFiles:J

.field private static resourceDiskObservedNs:J

.field private static resourceNextNs:J

.field private static resourcePreviousCpuMs:J

.field private static resourcePreviousElapsedMs:J

.field private static resourcePreviousUptimeMs:J

.field private static resourcePssAttemptNs:J

.field private static resourcePssDurationNs:J

.field private static resourcePssIntervalNs:J

.field private static resourcePssLastOk:Z

.field private static resourcePssNextNs:J

.field private static resourcePssSuccessNs:J

.field private static resourceSequence:J

.field private static resourceUnexpectedFailures:J

.field private static volatile sDiagnosticRotations:J

.field private static sGateLast:Ljava/lang/String;

.field private static sGateLoggedAtNs:J

.field private static volatile sLogFailures:J

.field private static sLogFallbackAtNs:J

.field private static sLogFallbackAttempted:Z

.field private static sLogLastFailure:Ljava/lang/String;

.field private static volatile sLogLockContentions:J

.field private static sLogReportedFailures:J

.field private static final sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static final sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static final sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static final sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static sSrLastPath:Ljava/lang/String;

.field private static final sTicks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static slowHead:I

.field private static slowSize:I

.field private static systemRateAt:J

.field private static systemRateBytes:I

.field private static systemRateParts:I

.field private static volatile writerAttempts:J

.field private static volatile writerReady:Z

.field private static volatile writtenRecords:J


# direct methods
.method static constructor <clinit>()V
    .locals 27

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

    .line 20
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FIRST:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_RATE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 131
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    .line 134
    const-string v0, ""

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    .line 142
    const-string v0, "none"

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    .line 145
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 146
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 147
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 148
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 155
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 156
    const/16 v0, 0x80

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    .line 157
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    .line 159
    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    const/4 v4, 0x6

    aput v4, v2, v3

    const/4 v5, 0x0

    aput v0, v2, v5

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    .line 162
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->OFFERS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 163
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 164
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    .line 165
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

    .line 166
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

    .line 167
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    .line 168
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->TRUNCATED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 171
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    .line 172
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    sput-wide v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    .line 173
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    .line 174
    const-string v25, "append_close"

    const-string v26, "file_lock_close"

    const-string v8, "log_offer"

    const-string v9, "callback_to_prepared"

    const-string v10, "prepared_to_worker"

    const-string v11, "worker"

    const-string v12, "unity_bridge_call"

    const-string v13, "callback_to_bridge_return"

    const-string v14, "callback"

    const-string v15, "nnp_raw_to_normalized"

    const-string v16, "pilot_raw_to_normalized"

    const-string v17, "nnp_normalized_to_notify_return"

    const-string v18, "pilot_normalized_to_notify_return"

    const-string v19, "writer_queue_age"

    const-string v20, "writer_record"

    const-string v21, "directory_lock_open"

    const-string v22, "file_lock_acquire"

    const-string v23, "path_prepare"

    const-string v24, "scan_rotate"

    filled-new-array/range {v8 .. v26}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_NAMES:[Ljava/lang/String;

    .line 180
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLongArray;

    const/16 v2, 0xab

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicLongArray;-><init>(I)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    .line 181
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 182
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->CALLBACKS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 183
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKERS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 184
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKER_RETURNS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 185
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    .line 186
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    .line 187
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 189
    new-array v0, v1, [I

    const/4 v1, 0x5

    aput v1, v0, v3

    const/16 v1, 0x40

    aput v1, v0, v5

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    .line 191
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 196
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    const-wide v5, 0x6fc23ac00L

    add-long/2addr v0, v5

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    .line 197
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    .line 200
    new-array v2, v4, [J

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    .line 201
    const/16 v2, 0x4000

    new-array v2, v2, [B

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    .line 202
    const-string v10, "Threads:"

    const-string v11, "VmSwap:"

    const-string v4, "VmRSS:"

    const-string v5, "VmHWM:"

    const-string v6, "VmSize:"

    const-string v7, "RssAnon:"

    const-string v8, "RssFile:"

    const-string v9, "RssShmem:"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_KEYS:[Ljava/lang/String;

    .line 204
    const-string v10, "threads"

    const-string v11, "vm_swap_kib"

    const-string v4, "rss_kib"

    const-string v5, "rss_peak_kib"

    const-string v6, "virtual_kib"

    const-string v7, "rss_anon_kib"

    const-string v8, "rss_file_kib"

    const-string v9, "rss_shmem_kib"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_NAMES:[Ljava/lang/String;

    .line 206
    const/16 v2, 0x8

    new-array v2, v2, [J

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    .line 207
    const-string v8, "art.gc.blocking-gc-count"

    const-string v9, "art.gc.blocking-gc-time"

    const-string v4, "art.gc.gc-count"

    const-string v5, "art.gc.gc-time"

    const-string v6, "art.gc.bytes-allocated"

    const-string v7, "art.gc.bytes-freed"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_KEYS:[Ljava/lang/String;

    .line 209
    const-string v8, "gc_blocking_count"

    const-string v9, "gc_blocking_time_ms"

    const-string v4, "gc_count"

    const-string v5, "gc_time_ms"

    const-string v6, "gc_allocated_bytes"

    const-string v7, "gc_freed_bytes"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_NAMES:[Ljava/lang/String;

    .line 211
    const-string v10, "summary.system"

    const-string v11, "summary.total-swap"

    const-string v4, "summary.java-heap"

    const-string v5, "summary.native-heap"

    const-string v6, "summary.graphics"

    const-string v7, "summary.code"

    const-string v8, "summary.stack"

    const-string v9, "summary.private-other"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_KEYS:[Ljava/lang/String;

    .line 213
    const-string v13, "summary_system_kib"

    const-string v14, "summary_swap_kib"

    const-string v4, "pss_total_kib"

    const-string v5, "private_dirty_kib"

    const-string v6, "private_clean_kib"

    const-string v7, "summary_java_kib"

    const-string v8, "summary_native_kib"

    const-string v9, "summary_graphics_kib"

    const-string v10, "summary_code_kib"

    const-string v11, "summary_stack_kib"

    const-string v12, "summary_private_other_kib"

    filled-new-array/range {v4 .. v14}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_NAMES:[Ljava/lang/String;

    .line 217
    const/16 v2, 0xb

    new-array v2, v2, [J

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    .line 219
    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    const-wide v0, 0xdf8475800L

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    .line 221
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskFiles:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskBytes:J

    .line 223
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;

    const-string v1, "RoadLogWriter"

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    .line 238
    :try_start_1f4
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerReady:Z
    :try_end_200
    .catchall {:try_start_1f4 .. :try_end_200} :catchall_201

    .line 239
    goto :goto_207

    :catchall_201
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 240
    :goto_207
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 12
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerLoop()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 12
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static boundedLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B
    .locals 7

    .line 759
    const-string v0, "unknown"

    if-nez p1, :cond_5

    move-object p1, v0

    .line 760
    :cond_5
    if-nez p2, :cond_8

    move-object p2, v0

    .line 762
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x80

    const/4 v2, 0x0

    if-gt v0, v1, :cond_1a

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p3, :cond_18

    goto :goto_1a

    :cond_18
    move v0, v2

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 v0, 0x1

    .line 763
    :goto_1b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 764
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 765
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " | "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v4, 0xa

    const/16 v5, 0x20

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    const/16 v6, 0xd

    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 766
    nop

    .line 767
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 768
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " [truncated]\n"

    if-eqz v0, :cond_85

    move-object p2, p1

    goto :goto_87

    :cond_85
    const-string p2, "\n"

    :goto_87
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 769
    array-length p2, p0

    if-gt p2, p3, :cond_99

    return-object p0

    .line 770
    :cond_99
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    array-length p2, p2

    sub-int/2addr p3, p2

    .line 771
    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 773
    :goto_a5
    if-lez p2, :cond_b0

    aget-byte p3, p0, p2

    and-int/lit16 p3, p3, 0xc0

    if-ne p3, v1, :cond_b0

    add-int/lit8 p2, p2, -0x1

    goto :goto_a5

    .line 774
    :cond_b0
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 775
    array-length p3, p1

    add-int/2addr p3, p2

    new-array p3, p3, [B

    .line 776
    invoke-static {p0, v2, p3, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 777
    array-length p0, p1

    invoke-static {p1, v2, p3, p2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 778
    return-object p3
.end method

.method private static logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 748
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    .line 750
    :try_start_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    .line 751
    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAttempted:Z

    if-eqz v2, :cond_1d

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAtNs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x3b9aca00

    cmp-long v2, v2, v4

    if-gez v2, :cond_1d

    return-void

    .line 752
    :cond_1d
    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAttempted:Z

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAtNs:J

    .line 753
    const-string v0, "core"

    const-string v1, "RoadTestLog"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " failures="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " sink=logcat"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x5

    invoke-static {v2, v0, v1, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    :try_end_4f
    .catchall {:try_start_9 .. :try_end_4f} :catchall_50

    goto :goto_51

    .line 755
    :catchall_50
    move-exception p0

    :goto_51
    nop

    .line 756
    return-void
.end method

.method private static perfRecord(IJJJ)V
    .locals 13

    .line 352
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-eqz v0, :cond_d7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_d7

    cmp-long v0, p3, p1

    if-gez v0, :cond_10

    goto/16 :goto_d7

    .line 354
    :cond_10
    sub-long v5, p3, p1

    .line 355
    mul-int/lit8 v0, p0, 0x9

    .line 356
    :try_start_14
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongArray;->incrementAndGet(I)J

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2, v5, v6}, Ljava/util/concurrent/atomic/AtomicLongArray;->addAndGet(IJ)J

    .line 357
    const/4 v7, 0x0

    move v8, v7

    :goto_22
    const/4 v9, 0x3

    const/4 v10, 0x4

    if-ge v8, v10, :cond_45

    .line 358
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    add-int/lit8 v2, v0, 0x2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicLongArray;->get(I)J

    move-result-wide v3

    .line 359
    cmp-long v1, v3, v5

    if-gez v1, :cond_45

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongArray;->compareAndSet(IJJ)Z

    move-result v1

    if-eqz v1, :cond_3b

    goto :goto_45

    .line 360
    :cond_3b
    if-ne v8, v9, :cond_42

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 357
    :cond_42
    add-int/lit8 v8, v8, 0x1

    goto :goto_22

    .line 362
    :cond_45
    :goto_45
    const-wide/32 v1, 0x186a0

    cmp-long v1, v5, v1

    const-wide/32 v2, 0x1312d00

    if-gtz v1, :cond_51

    move v1, v9

    goto :goto_74

    :cond_51
    const-wide/32 v11, 0xf4240

    cmp-long v1, v5, v11

    if-gtz v1, :cond_5a

    move v1, v10

    goto :goto_74

    :cond_5a
    const-wide/32 v11, 0x4c4b40

    cmp-long v1, v5, v11

    if-gtz v1, :cond_63

    const/4 v1, 0x5

    goto :goto_74

    .line 363
    :cond_63
    cmp-long v1, v5, v2

    if-gtz v1, :cond_69

    const/4 v1, 0x6

    goto :goto_74

    :cond_69
    const-wide/32 v11, 0x5f5e100

    cmp-long v1, v5, v11

    if-gtz v1, :cond_72

    const/4 v1, 0x7

    goto :goto_74

    :cond_72
    const/16 v1, 0x8

    .line 364
    :goto_74
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    add-int/2addr v0, v1

    invoke-virtual {v4, v0}, Ljava/util/concurrent/atomic/AtomicLongArray;->incrementAndGet(I)J

    .line 365
    cmp-long v0, v5, v2

    if-gez v0, :cond_7f

    return-void

    .line 366
    :cond_7f
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-nez v0, :cond_8d

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_8c
    .catchall {:try_start_14 .. :try_end_8c} :catchall_d0

    return-void

    .line 368
    :cond_8d
    :try_start_8d
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    array-length v1, v1

    if-ne v0, v1, :cond_9f

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_99
    .catchall {:try_start_8d .. :try_end_99} :catchall_c8

    .line 372
    :try_start_99
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_9e
    .catchall {:try_start_99 .. :try_end_9e} :catchall_d0

    .line 368
    return-void

    .line 369
    :cond_9f
    :try_start_9f
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    add-int/2addr v1, v2

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    array-length v2, v2

    rem-int/2addr v1, v2

    aget-object v0, v0, v1

    .line 370
    int-to-long v1, p0

    aput-wide v1, v0, v7

    const/4 p0, 0x1

    aput-wide p5, v0, p0

    const/4 p0, 0x2

    aput-wide p1, v0, p0

    aput-wide p3, v0, v9

    .line 371
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result p0

    int-to-long v1, p0

    aput-wide v1, v0, v10
    :try_end_c2
    .catchall {:try_start_9f .. :try_end_c2} :catchall_c8

    .line 372
    :try_start_c2
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 373
    goto :goto_d6

    .line 372
    :catchall_c8
    move-exception v0

    move-object p0, v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_d0
    .catchall {:try_start_c2 .. :try_end_d0} :catchall_d0

    .line 373
    :catchall_d0
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 374
    :goto_d6
    return-void

    .line 352
    :cond_d7
    :goto_d7
    return-void
.end method

.method private static perfState(Ljava/lang/String;)V
    .locals 9

    .line 322
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 325
    :cond_5
    :try_start_5
    const-string v0, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_10

    const/4 p0, 0x0

    goto :goto_2d

    .line 326
    :cond_10
    const-string v0, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 p0, 0x1

    goto :goto_2d

    .line 327
    :cond_1a
    const-string v0, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    move p0, v1

    goto :goto_2d

    .line 328
    :cond_24
    const-string v0, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5d

    const/4 p0, 0x3

    .line 330
    :goto_2d
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 331
    if-nez v0, :cond_3f

    const/4 v0, 0x4

    new-array v0, v0, [J

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    invoke-virtual {v2, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 332
    :cond_3f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    .line 333
    aput-wide v5, v0, p0

    .line 334
    if-lt p0, v1, :cond_5c

    add-int/lit8 v2, p0, -0x2

    aget-wide v3, v0, v2

    const-wide/16 v7, 0x0

    cmp-long v3, v3, v7

    if-eqz v3, :cond_5c

    .line 335
    add-int/lit8 p0, p0, 0x7

    sub-int/2addr p0, v1

    aget-wide v3, v0, v2

    aget-wide v7, v0, v2

    move v2, p0

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_5c
    .catchall {:try_start_5 .. :try_end_5c} :catchall_5e

    .line 336
    :cond_5c
    goto :goto_64

    .line 329
    :cond_5d
    return-void

    .line 336
    :catchall_5e
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 337
    :goto_64
    return-void
.end method

.method private static resourceNumber(Ljava/lang/String;)J
    .locals 11

    .line 497
    const-wide/16 v0, -0x1

    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x13

    if-le v2, v3, :cond_13

    goto :goto_3f

    .line 498
    :cond_13
    nop

    .line 499
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_17
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_3e

    .line 500
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int/lit8 v5, v5, -0x30

    .line 501
    if-ltz v5, :cond_3d

    const/16 v6, 0x9

    if-gt v5, v6, :cond_3d

    int-to-long v5, v5

    const-wide v7, 0x7fffffffffffffffL

    sub-long/2addr v7, v5

    const-wide/16 v9, 0xa

    div-long/2addr v7, v9

    cmp-long v7, v2, v7

    if-lez v7, :cond_38

    goto :goto_3d

    .line 502
    :cond_38
    mul-long/2addr v2, v9

    add-long/2addr v2, v5

    .line 499
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 501
    :cond_3d
    :goto_3d
    return-wide v0

    .line 504
    :cond_3e
    return-wide v2

    .line 497
    :cond_3f
    :goto_3f
    return-wide v0
.end method

.method private static resourceReadStatus()I
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 509
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    .line 510
    nop

    .line 511
    new-instance v1, Ljava/io/FileInputStream;

    const-string v0, "/proc/self/status"

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    move v2, v0

    .line 512
    :goto_11
    :try_start_11
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    array-length v3, v3

    if-ge v2, v3, :cond_2f

    .line 513
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    array-length v4, v4

    sub-int/2addr v4, v2

    invoke-virtual {v1, v3, v2, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    .line 514
    if-gez v3, :cond_23

    goto :goto_2f

    .line 515
    :cond_23
    if-eqz v3, :cond_27

    .line 516
    add-int/2addr v2, v3

    .line 517
    goto :goto_11

    .line 515
    :cond_27
    new-instance v0, Ljava/io/IOException;

    const-string v2, "proc_zero_read"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2f
    .catchall {:try_start_11 .. :try_end_2f} :catchall_120

    .line 518
    :cond_2f
    :goto_2f
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 519
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    array-length v1, v1

    if-eq v2, v1, :cond_118

    .line 520
    move v1, v0

    move v3, v1

    .line 521
    :goto_39
    if-ge v1, v2, :cond_117

    .line 522
    const/4 v4, 0x1

    add-int/2addr v3, v4

    const/16 v5, 0x80

    if-gt v3, v5, :cond_10f

    .line 523
    move v5, v1

    .line 524
    :goto_42
    if-ge v5, v2, :cond_4f

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v6, v6, v5

    const/16 v7, 0xa

    if-eq v6, v7, :cond_4f

    add-int/lit8 v5, v5, 0x1

    goto :goto_42

    .line 525
    :cond_4f
    move v6, v0

    :goto_50
    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_KEYS:[Ljava/lang/String;

    array-length v7, v7

    if-ge v6, v7, :cond_10b

    .line 526
    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_KEYS:[Ljava/lang/String;

    aget-object v7, v7, v6

    .line 527
    sub-int v8, v5, v1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-gt v8, v9, :cond_62

    goto :goto_7e

    .line 528
    :cond_62
    move v8, v0

    .line 529
    :goto_63
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_78

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    add-int v10, v1, v8

    aget-byte v9, v9, v10

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v9, v10, :cond_78

    add-int/lit8 v8, v8, 0x1

    goto :goto_63

    .line 530
    :cond_78
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v8, v7, :cond_81

    .line 525
    :goto_7e
    add-int/lit8 v6, v6, 0x1

    goto :goto_50

    .line 531
    :cond_81
    add-int/2addr v8, v1

    .line 532
    :goto_82
    const/16 v1, 0x9

    const/16 v7, 0x20

    if-ge v8, v5, :cond_97

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v9, v9, v8

    if-eq v9, v7, :cond_94

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v9, v9, v8

    if-ne v9, v1, :cond_97

    :cond_94
    add-int/lit8 v8, v8, 0x1

    goto :goto_82

    .line 533
    :cond_97
    nop

    .line 534
    const-wide/16 v9, 0x0

    move v11, v0

    .line 535
    :goto_9b
    if-ge v8, v5, :cond_d2

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v12, v12, v8

    const/16 v13, 0x30

    if-lt v12, v13, :cond_d2

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v12, v12, v8

    const/16 v14, 0x39

    if-gt v12, v14, :cond_d2

    .line 536
    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    add-int/lit8 v14, v8, 0x1

    aget-byte v8, v12, v8

    sub-int/2addr v8, v13

    .line 537
    int-to-long v12, v8

    const-wide v15, 0x7fffffffffffffffL

    sub-long/2addr v15, v12

    const-wide/16 v17, 0xa

    div-long v15, v15, v17

    cmp-long v8, v9, v15

    if-gtz v8, :cond_ca

    .line 538
    mul-long v9, v9, v17

    add-long/2addr v9, v12

    add-int/lit8 v11, v11, 0x1

    .line 539
    move v8, v14

    goto :goto_9b

    .line 537
    :cond_ca
    new-instance v0, Ljava/io/IOException;

    const-string v1, "proc_number_overflow"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 540
    :cond_d2
    :goto_d2
    if-ge v8, v5, :cond_e3

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v12, v12, v8

    if-eq v12, v7, :cond_e0

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v12, v12, v8

    if-ne v12, v1, :cond_e3

    :cond_e0
    add-int/lit8 v8, v8, 0x1

    goto :goto_d2

    .line 541
    :cond_e3
    const/4 v1, 0x6

    if-ne v6, v1, :cond_eb

    if-ne v8, v5, :cond_e9

    goto :goto_103

    :cond_e9
    move v4, v0

    goto :goto_103

    .line 542
    :cond_eb
    add-int/lit8 v1, v8, 0x2

    if-ne v1, v5, :cond_102

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v1, v1, v8

    const/16 v7, 0x6b

    if-ne v1, v7, :cond_102

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    add-int/lit8 v8, v8, 0x1

    aget-byte v1, v1, v8

    const/16 v7, 0x42

    if-ne v1, v7, :cond_102

    goto :goto_103

    :cond_102
    move v4, v0

    .line 543
    :goto_103
    if-eqz v11, :cond_10b

    if-eqz v4, :cond_10b

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    aput-wide v9, v1, v6

    .line 546
    :cond_10b
    add-int/lit8 v1, v5, 0x1

    .line 547
    goto/16 :goto_39

    .line 522
    :cond_10f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "proc_line_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 548
    :cond_117
    return v2

    .line 519
    :cond_118
    new-instance v0, Ljava/io/IOException;

    const-string v1, "proc_size_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 511
    :catchall_120
    move-exception v0

    move-object v2, v0

    :try_start_122
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_125
    .catchall {:try_start_122 .. :try_end_125} :catchall_126

    goto :goto_12a

    :catchall_126
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12a
    throw v2
.end method

.method private static declared-synchronized snapshot()Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 718
    const/4 v1, 0x1

    :try_start_4
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot(Z)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_a

    monitor-exit v0

    return-object v1

    .line 718
    :catchall_a
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v1
.end method

.method private static declared-synchronized snapshot(Z)Ljava/lang/String;
    .locals 4

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 722
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " snapshot_source=RoadTestReceiver.static_cache snapshot_atomic=false vehicle_truth=unknown state_domain=normalized state_authority=DrivingStatusHelper normalized_enum=DrivingStatusHelper_0..4 active=2 paused=3 pilot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nnp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "pilot_raw"

    .line 726
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "pilot_normalized"

    .line 727
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "nnp_raw"

    .line 728
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "nnp_normalized"

    .line 729
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " lcc="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " nnpIcon="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " adas="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " srlog="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " naming="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " swap="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSwapSide:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9c
    .catchall {:try_start_3 .. :try_end_9c} :catchall_9e

    .line 722
    monitor-exit v0

    return-object p0

    .line 721
    :catchall_9e
    move-exception p0

    :try_start_9f
    monitor-exit v0
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    throw p0
.end method

.method public static ssDiagnosticCounters()[J
    .locals 4

    .line 138
    const/4 v0, 0x3

    new-array v0, v0, [J

    sget-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    sget-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    const/4 v3, 0x1

    aput-wide v1, v0, v3

    sget-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    const/4 v3, 0x2

    aput-wide v1, v0, v3

    return-object v0
.end method

.method public static ssLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    .line 378
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 379
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->OFFERS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v5

    .line 381
    :try_start_a
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerReady:Z

    if-nez v0, :cond_1c

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_134

    .line 406
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 381
    return-void

    .line 382
    :cond_1c
    :try_start_1c
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-nez v0, :cond_32

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_29
    .catchall {:try_start_1c .. :try_end_29} :catchall_134

    .line 406
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 382
    return-void

    .line 384
    :cond_32
    :try_start_32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    .line 385
    sget-wide v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateWindow:J

    sub-long v7, v3, v7

    const-wide/32 v9, 0x3b9aca00

    cmp-long v0, v7, v9

    const/4 v7, 0x0

    if-ltz v0, :cond_46

    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateWindow:J

    sput v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateCount:I

    .line 386
    :cond_46
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateCount:I

    const/16 v3, 0x100

    if-lt v0, v3, :cond_5f

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_51
    .catchall {:try_start_32 .. :try_end_51} :catchall_12c

    .line 403
    :try_start_51
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_56
    .catchall {:try_start_51 .. :try_end_56} :catchall_134

    .line 406
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 386
    return-void

    .line 387
    :cond_5f
    const-string v0, "unknown"

    if-nez p0, :cond_64

    move-object p0, v0

    .line 388
    :cond_64
    if-nez p1, :cond_67

    move-object p1, v0

    .line 389
    :cond_67
    :try_start_67
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v3, 0x8000

    const/4 v4, 0x1

    const/16 v8, 0x80

    if-gt v0, v8, :cond_7c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v3, :cond_7a

    goto :goto_7c

    :cond_7a
    move v0, v7

    goto :goto_7d

    :cond_7c
    :goto_7c
    move v0, v4

    .line 390
    :goto_7d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {p0, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 391
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 392
    if-eqz v0, :cond_af

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " [truncated_at_enqueue]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->TRUNCATED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 393
    :cond_af
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v0, v3

    const/4 v3, 0x2

    mul-int/2addr v0, v3

    add-int/2addr v0, v8

    .line 394
    sget v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    if-eq v9, v8, :cond_119

    sget v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    const/high16 v10, 0x100000

    sub-int/2addr v10, v9

    if-le v0, v10, :cond_c7

    goto :goto_119

    .line 397
    :cond_c7
    sget v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    sget v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    add-int/2addr v9, v10

    rem-int/2addr v9, v8

    .line 398
    sget-object v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    aput-object p0, v8, v9

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    aput-object p1, p0, v9

    .line 399
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    aget-object p0, p0, v9

    .line 400
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    aput-wide v8, p0, v7

    aput-wide v1, p0, v4

    aput-wide v5, p0, v3

    .line 401
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result p1

    int-to-long v7, p1

    const/4 p1, 0x3

    aput-wide v7, p0, p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getId()J

    move-result-wide v7

    const/4 p1, 0x4

    aput-wide v7, p0, p1

    const/4 p1, 0x5

    int-to-long v7, v0

    aput-wide v7, p0, p1

    .line 402
    sget p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    add-int/2addr p0, v4

    sput p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    sget p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    add-int/2addr p0, v0

    sput p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    sget p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateCount:I

    add-int/2addr p0, v4

    sput p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateCount:I

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_10e
    .catchall {:try_start_67 .. :try_end_10e} :catchall_12c

    .line 403
    :try_start_10e
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 404
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_134

    goto :goto_13a

    .line 395
    :cond_119
    :goto_119
    :try_start_119
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_11e
    .catchall {:try_start_119 .. :try_end_11e} :catchall_12c

    .line 403
    :try_start_11e
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_123
    .catchall {:try_start_11e .. :try_end_123} :catchall_134

    .line 406
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 395
    return-void

    .line 403
    :catchall_12c
    move-exception v0

    move-object p0, v0

    :try_start_12e
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_134
    .catchall {:try_start_12e .. :try_end_134} :catchall_134

    .line 405
    :catchall_134
    move-exception v0

    :try_start_135
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_13a
    .catchall {:try_start_135 .. :try_end_13a} :catchall_143

    .line 406
    :goto_13a
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 407
    return-void

    .line 406
    :catchall_143
    move-exception v0

    move-object p0, v0

    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    throw p0
.end method

.method public static ssLogBroadcast(Ljava/lang/String;)V
    .locals 2

    .line 790
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cmd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p0, :cond_f

    const-string p0, "unknown"

    :cond_f
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " source=RoadTestReceiver.onReceive phase=received result=pending"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 791
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 790
    const-string v0, "bc"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 792
    return-void
.end method

.method public static ssLogBroadcastResult(Ljava/lang/String;)V
    .locals 3

    .line 795
    const-string v0, "swap"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "adas_off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "adas_on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 796
    const-string v0, "lcc_off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "lcc_on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "srlog_off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 797
    const-string v0, "srlog_on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "naming_next"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_43

    :cond_41
    const/4 v0, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 v0, 0x1

    .line 798
    :goto_44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cmd="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p0, :cond_54

    const-string v2, "unknown"

    goto :goto_55

    :cond_54
    move-object v2, p0

    :goto_55
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " source=RoadTestReceiver.onReceive phase=return_reached result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 800
    if-nez p0, :cond_64

    const-string p0, "ignored_missing_command"

    goto :goto_6b

    :cond_64
    if-eqz v0, :cond_69

    const-string p0, "handler_returned"

    goto :goto_6b

    :cond_69
    const-string p0, "ignored_unknown_command"

    :goto_6b
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " effect_applied=unknown rendered=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 801
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 798
    const-string v0, "bc"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 802
    return-void
.end method

.method public static declared-synchronized ssLogGate(Ljava/lang/String;)V
    .locals 9

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 820
    if-nez p0, :cond_7

    .line 821
    monitor-exit v0

    return-void

    .line 824
    :cond_7
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 825
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLast:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    const/4 v2, 0x1

    .line 826
    :cond_26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 827
    if-nez v2, :cond_39

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLoggedAtNs:J
    :try_end_2e
    .catchall {:try_start_7 .. :try_end_2e} :catchall_be

    sub-long v5, v3, v5

    const-wide/32 v7, 0x3b9aca00

    cmp-long v2, v5, v7

    if-gez v2, :cond_39

    monitor-exit v0

    return-void

    .line 828
    :cond_39
    :try_start_39
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLast:Ljava/lang/String;

    .line 829
    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLoggedAtNs:J

    .line 830
    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    .line 831
    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    .line 832
    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    .line 833
    sget-boolean v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    .line 835
    const/4 v5, 0x2

    if-ne v1, v5, :cond_4b

    .line 836
    const-string v5, "r1"

    goto :goto_65

    .line 837
    :cond_4b
    if-ne v2, v5, :cond_52

    if-eqz v3, :cond_52

    .line 838
    const-string v5, "r2"

    goto :goto_65

    .line 839
    :cond_52
    const/4 v5, 0x3

    if-ne v1, v5, :cond_5a

    if-eqz v4, :cond_5a

    .line 840
    const-string v5, "r3"

    goto :goto_65

    .line 841
    :cond_5a
    if-ne v2, v5, :cond_63

    if-eqz v3, :cond_63

    if-eqz v4, :cond_63

    .line 842
    const-string v5, "r4"

    goto :goto_65

    .line 844
    :cond_63
    const-string v5, "none"

    .line 846
    :goto_65
    const-string v6, "gate"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "pilot="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " lcc="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " nnp="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nnpIcon="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " override="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " phase=pre_send consumer=unknown"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 847
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 846
    invoke-static {v6, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_bd
    .catchall {:try_start_39 .. :try_end_bd} :catchall_be

    .line 849
    goto :goto_bf

    .line 848
    :catchall_be
    move-exception p0

    .line 850
    :goto_bf
    monitor-exit v0

    return-void
.end method

.method public static ssLogIcons(Z)V
    .locals 2

    .line 814
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requested_adas="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hide7types_requested="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " phase=refresh_returned visible_actual=unknown consumer=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 815
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 814
    const-string v0, "icons"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 816
    return-void
.end method

.method public static ssLogNaming(I)V
    .locals 2

    .line 809
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssModeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " source=ssNextNamingMode result=ssRefresh_returned rendered=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 810
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 809
    const-string v0, "naming"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 811
    return-void
.end method

.method public static ssLogSR(Ljava/lang/String;J)V
    .locals 4

    .line 854
    if-nez p0, :cond_3

    .line 855
    return-void

    .line 858
    :cond_3
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_61

    const-string v1, " bytes="

    const-string v2, "srfile"

    if-nez v0, :cond_30

    .line 859
    :try_start_f
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    .line 860
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "volume path="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 861
    return-void

    .line 863
    :cond_30
    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "path="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " gate="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_60
    .catchall {:try_start_f .. :try_end_60} :catchall_61

    .line 868
    :cond_60
    goto :goto_62

    .line 867
    :catchall_61
    move-exception p0

    .line 869
    :goto_62
    return-void
.end method

.method public static ssLogSwap(Z)V
    .locals 2

    .line 805
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "side="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " source=ssApplySwap action=hozon.intent.action.setBounds level=3 result=sendBroadcast_returned bounds_applied=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "swap"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 806
    return-void
.end method

.method public static ssLogSwitch(Ljava/lang/String;Z)V
    .locals 2

    .line 782
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " requested="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "switch"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    return-void
.end method

.method public static ssLogSwitchInt(Ljava/lang/String;I)V
    .locals 2

    .line 786
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " requested="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "switch"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    return-void
.end method

.method public static ssPerfBridgeBegin()V
    .locals 8

    .line 299
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 301
    :cond_5
    :try_start_5
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 302
    if-eqz v0, :cond_39

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_39

    aget-wide v2, v0, v1

    const-wide/16 v6, 0x4

    cmp-long v2, v2, v6

    if-lez v2, :cond_21

    goto :goto_39

    .line 303
    :cond_21
    aget-wide v1, v0, v1

    long-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    .line 304
    aget-wide v2, v0, v1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_38

    add-int/lit8 v1, v1, 0x2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    aput-wide v2, v0, v1
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_3a

    .line 305
    :cond_38
    goto :goto_40

    .line 302
    :cond_39
    :goto_39
    return-void

    .line 305
    :catchall_3a
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 306
    :goto_40
    return-void
.end method

.method public static ssPerfBridgeEnd()V
    .locals 13

    .line 310
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 311
    if-eqz v0, :cond_4c

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4c

    aget-wide v2, v0, v1

    const-wide/16 v6, 0x4

    cmp-long v2, v2, v6

    if-lez v2, :cond_1c

    goto :goto_4c

    .line 312
    :cond_1c
    aget-wide v1, v0, v1

    long-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    .line 313
    aget-wide v2, v0, v1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4b

    add-int/lit8 v2, v1, 0x2

    aget-wide v6, v0, v2

    cmp-long v3, v6, v4

    if-nez v3, :cond_34

    goto :goto_4b

    .line 314
    :cond_34
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    .line 315
    aget-wide v7, v0, v2

    aget-wide v11, v0, v1

    const/4 v6, 0x4

    invoke-static/range {v6 .. v12}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 316
    aget-wide v7, v0, v1

    aget-wide v11, v0, v1

    const/4 v6, 0x5

    invoke-static/range {v6 .. v12}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 317
    aput-wide v4, v0, v2
    :try_end_4a
    .catchall {:try_start_0 .. :try_end_4a} :catchall_4d

    .line 318
    goto :goto_53

    .line 313
    :cond_4b
    :goto_4b
    return-void

    .line 311
    :cond_4c
    :goto_4c
    return-void

    .line 318
    :catchall_4d
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 319
    :goto_53
    return-void
.end method

.method public static ssPerfCallback()J
    .locals 2

    .line 246
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    .line 247
    :cond_7
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->CALLBACKS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 248
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public static ssPerfCallbackEnd(J)V
    .locals 8

    .line 252
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_10

    const/4 v1, 0x6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    move-wide v6, p0

    move-wide v2, p0

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 253
    :cond_10
    return-void
.end method

.method public static ssPerfEnabled(Z)V
    .locals 0

    .line 243
    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    return-void
.end method

.method public static ssPerfStateNotify(I)V
    .locals 13

    .line 342
    :try_start_0
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-eqz v0, :cond_30

    if-ltz p0, :cond_30

    const/4 v0, 0x1

    if-le p0, v0, :cond_a

    goto :goto_30

    .line 343
    :cond_a
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 344
    if-eqz v0, :cond_2f

    add-int/lit8 v1, p0, 0x2

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2f

    .line 345
    add-int/lit8 v6, p0, 0x9

    aget-wide v7, v0, v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    aget-wide v11, v0, p0

    invoke-static/range {v6 .. v12}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 346
    aput-wide v4, v0, p0

    aput-wide v4, v0, v1
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_31

    .line 348
    :cond_2f
    goto :goto_37

    .line 342
    :cond_30
    :goto_30
    return-void

    .line 348
    :catchall_31
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 349
    :goto_37
    return-void
.end method

.method public static ssPerfWorker(JJ)J
    .locals 19

    .line 258
    const-wide/16 v1, 0x0

    :try_start_2
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 259
    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_13

    cmp-long v3, p0, v1

    if-nez v3, :cond_1c

    :cond_13
    if-eqz v0, :cond_77

    aget-wide v5, v0, v4

    cmp-long v3, v5, v1

    if-nez v3, :cond_1c

    goto :goto_77

    .line 260
    :cond_1c
    if-nez v0, :cond_27

    const/16 v0, 0x11

    new-array v0, v0, [J

    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v3, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 261
    :cond_27
    aget-wide v5, v0, v4

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    .line 262
    const-wide/16 v7, 0x4

    cmp-long v3, v5, v7

    if-lez v3, :cond_3a

    .line 263
    aput-wide v5, v0, v4

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-wide v5

    .line 265
    :cond_3a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 266
    long-to-int v3, v5

    add-int/lit8 v3, v3, -0x1

    mul-int/lit8 v3, v3, 0x4

    add-int/lit8 v3, v3, 0x1

    .line 267
    sget-boolean v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-eqz v7, :cond_4c

    move-wide/from16 v7, p0

    goto :goto_4d

    :cond_4c
    move-wide v7, v1

    :goto_4d
    aput-wide v7, v0, v3

    .line 268
    add-int/lit8 v7, v3, 0x1

    aput-wide v10, v0, v7

    add-int/lit8 v7, v3, 0x2

    aput-wide v1, v0, v7

    .line 269
    aput-wide v5, v0, v4

    .line 270
    aget-wide v3, v0, v3

    cmp-long v0, v3, v1

    if-eqz v0, :cond_76

    .line 271
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKERS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 272
    const/4 v12, 0x1

    move-wide/from16 v17, p0

    move-wide/from16 v13, p0

    move-wide/from16 v15, p2

    invoke-static/range {v12 .. v18}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 273
    const/4 v7, 0x2

    move-wide/from16 v12, p0

    move-wide/from16 v8, p2

    invoke-static/range {v7 .. v13}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_76
    .catchall {:try_start_2 .. :try_end_76} :catchall_78

    .line 275
    :cond_76
    return-wide v5

    .line 259
    :cond_77
    :goto_77
    return-wide v1

    .line 276
    :catchall_78
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 277
    return-wide v1
.end method

.method public static ssPerfWorkerEnd(JZ)V
    .locals 12

    .line 282
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 283
    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-nez v3, :cond_f

    return-void

    .line 284
    :cond_f
    if-eqz v0, :cond_4d

    const/4 v3, 0x0

    aget-wide v4, v0, v3

    cmp-long v4, v4, p0

    if-eqz v4, :cond_19

    goto :goto_4d

    .line 285
    :cond_19
    const-wide/16 v4, 0x4

    cmp-long v4, p0, v4

    if-gtz v4, :cond_47

    .line 286
    long-to-int v4, p0

    add-int/lit8 v4, v4, -0x1

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x1

    .line 287
    aget-wide v5, v0, v4

    cmp-long v5, v5, v1

    if-eqz v5, :cond_41

    .line 288
    if-eqz p2, :cond_33

    sget-object p2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKER_RETURNS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 289
    :cond_33
    add-int/lit8 p2, v4, 0x1

    aget-wide v6, v0, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    aget-wide v10, v0, v4

    const/4 v5, 0x3

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 291
    :cond_41
    aput-wide v1, v0, v4

    add-int/lit8 v4, v4, 0x2

    aput-wide v1, v0, v4

    .line 294
    :cond_47
    const-wide/16 v1, 0x1

    sub-long/2addr p0, v1

    aput-wide p0, v0, v3

    .line 295
    goto :goto_59

    .line 284
    :cond_4d
    :goto_4d
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_52
    .catchall {:try_start_0 .. :try_end_52} :catchall_53

    return-void

    .line 295
    :catchall_53
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 296
    :goto_59
    return-void
.end method

.method public static declared-synchronized ssState(Ljava/lang/String;I)V
    .locals 9

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 687
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfState(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_c0

    .line 691
    :try_start_6
    const-string v1, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 692
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "pilot_raw"

    goto :goto_39

    .line 693
    :cond_13
    const-string v1, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 694
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "pilot_normalized"

    goto :goto_39

    .line 695
    :cond_20
    const-string v1, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 696
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "nnp_raw"

    goto :goto_39

    .line 697
    :cond_2d
    const-string v1, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bb

    .line 698
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "nnp_normalized"

    .line 702
    :goto_39
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 703
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    if-eqz v5, :cond_54

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, p1, :cond_54

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    .line 704
    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_52

    goto :goto_54

    :cond_52
    const/4 v5, 0x0

    goto :goto_55

    :cond_54
    :goto_54
    const/4 v5, 0x1

    .line 705
    :goto_55
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    .line 706
    iput-object p0, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    .line 707
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->observedAtMs:J

    .line 708
    if-nez v5, :cond_72

    iget-wide v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->loggedAtNs:J
    :try_end_67
    .catchall {:try_start_6 .. :try_end_67} :catchall_bd

    sub-long v5, v3, v5

    const-wide/32 v7, 0x3b9aca00

    cmp-long v5, v5, v7

    if-gez v5, :cond_72

    monitor-exit v0

    return-void

    .line 709
    :cond_72
    :try_start_72
    iput-wide v3, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->loggedAtNs:J

    .line 710
    const-string v3, "state"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "channel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " source="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " value="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " observed_at_ms="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v1, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->observedAtMs:J

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " result=observation_recorded vehicle_truth=unknown"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 712
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 710
    invoke-static {v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ba
    .catchall {:try_start_72 .. :try_end_ba} :catchall_bd

    .line 714
    goto :goto_be

    .line 700
    :cond_bb
    monitor-exit v0

    return-void

    .line 713
    :catchall_bd
    move-exception p0

    .line 715
    :goto_be
    monitor-exit v0

    return-void

    .line 686
    :catchall_c0
    move-exception p0

    :try_start_c1
    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_c0

    throw p0
.end method

.method public static ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    .locals 14

    .line 30
    if-nez p3, :cond_5

    :try_start_2
    const-string v0, "unknown"

    goto :goto_7

    :cond_5
    move-object/from16 v0, p3

    .line 31
    :goto_7
    if-eqz p4, :cond_24

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p4 .. p4}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_24
    move-object v3, v0

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    int-to-long v10, v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v12

    .line 32
    const-wide/16 v8, 0x0

    move v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    invoke-static/range {v0 .. v13}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemWrite(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJJ)Z

    move-result p0
    :try_end_44
    .catchall {:try_start_2 .. :try_end_44} :catchall_45

    return p0

    .line 34
    :catchall_45
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized ssTick(Ljava/lang/String;)Z
    .locals 7

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 679
    :try_start_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 680
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 681
    if-eqz v3, :cond_21

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_2d

    sub-long v3, v1, v3

    const-wide/32 v5, 0x3b9aca00

    cmp-long v3, v3, v5

    if-gez v3, :cond_21

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 682
    :cond_21
    :try_start_21
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_2d

    .line 683
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 678
    :catchall_2d
    move-exception p0

    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method private static ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V
    .locals 21

    .line 738
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 739
    sget-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerAttempts:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerAttempts:J

    .line 741
    :try_start_b
    invoke-static/range {p0 .. p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemModule(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v7, 0x4

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-wide/from16 v11, p2

    move-wide/from16 v13, p4

    move-wide/from16 v15, p6

    move-wide/from16 v17, p8

    move-wide/from16 v19, p10

    invoke-static/range {v7 .. v20}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemWrite(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJJ)Z

    move-result v0

    if-eqz v0, :cond_2f

    const-wide/16 v3, 0x0

    cmp-long v0, p6, v3

    if-eqz v0, :cond_2f

    .line 742
    sget-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writtenRecords:J

    add-long/2addr v3, v5

    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writtenRecords:J
    :try_end_2f
    .catchall {:try_start_b .. :try_end_2f} :catchall_3b

    .line 744
    :cond_2f
    :goto_2f
    const/16 v0, 0xc

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    move-wide/from16 v5, p6

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    goto :goto_42

    .line 743
    :catchall_3b
    move-exception v0

    :try_start_3c
    const-string v3, "system_dispatch"

    invoke-static {v3, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_41
    .catchall {:try_start_3c .. :try_end_41} :catchall_43

    goto :goto_2f

    .line 745
    :goto_42
    return-void

    .line 744
    :catchall_43
    move-exception v0

    move-object v7, v0

    const/16 v0, 0xc

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    move-wide/from16 v5, p6

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    throw v7
.end method

.method private static systemChunkEnd(Ljava/lang/String;II)I
    .locals 4

    .line 74
    const/4 v0, 0x0

    .line 75
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_29

    .line 76
    invoke-virtual {p0, p1}, Ljava/lang/String;->codePointAt(I)I

    move-result v1

    .line 77
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    .line 78
    const/16 v3, 0x7f

    if-gt v1, v3, :cond_15

    const/4 v1, 0x1

    goto :goto_23

    :cond_15
    const/16 v3, 0x7ff

    if-gt v1, v3, :cond_1b

    const/4 v1, 0x2

    goto :goto_23

    :cond_1b
    const v3, 0xffff

    if-gt v1, v3, :cond_22

    const/4 v1, 0x3

    goto :goto_23

    :cond_22
    const/4 v1, 0x4

    .line 79
    :goto_23
    add-int/2addr v0, v1

    if-le v0, p2, :cond_27

    goto :goto_29

    .line 80
    :cond_27
    add-int/2addr p1, v2

    .line 81
    goto :goto_1

    .line 82
    :cond_29
    :goto_29
    return p1
.end method

.method private static systemEscape(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x40

    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 61
    const/4 v1, 0x0

    :goto_12
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_52

    .line 62
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 63
    const/16 v3, 0x5c

    if-ne v2, v3, :cond_26

    const-string v2, "\\\\"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 64
    :cond_26
    const/16 v3, 0xa

    if-ne v2, v3, :cond_30

    const-string v2, "\\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 65
    :cond_30
    const/16 v3, 0xd

    if-ne v2, v3, :cond_3a

    const-string v2, "\\r"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 66
    :cond_3a
    const/16 v3, 0x9

    if-ne v2, v3, :cond_44

    const-string v2, "\\t"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 67
    :cond_44
    if-nez v2, :cond_4c

    const-string v2, "\\0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 68
    :cond_4c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 61
    :goto_4f
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 70
    :cond_52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static systemModule(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 38
    const-string v0, "core"

    if-nez p0, :cond_5

    return-object v0

    .line 39
    :cond_5
    const-string v1, "music"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "lyric"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "source"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_6e

    .line 40
    :cond_1e
    const-string v1, "resource"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6b

    const-string v1, "perf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    goto :goto_6b

    .line 41
    :cond_2f
    const-string v1, "nav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    return-object v1

    .line 42
    :cond_38
    const-string v1, "sr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "SR"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "turn"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6a

    .line 43
    const-string v2, "state"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "gate"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "geom_decision_pts"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_69

    goto :goto_6a

    .line 44
    :cond_69
    return-object v0

    .line 43
    :cond_6a
    :goto_6a
    return-object v1

    .line 40
    :cond_6b
    :goto_6b
    const-string p0, "memory"

    return-object p0

    .line 39
    :cond_6e
    :goto_6e
    return-object v1
.end method

.method private static systemToken(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    .line 48
    if-nez p0, :cond_5

    const-string p0, "unknown"

    return-object p0

    .line 49
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 51
    const/4 v1, 0x0

    :goto_13
    if-ge v1, p1, :cond_32

    .line 52
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 53
    const/16 v3, 0x21

    if-lt v2, v3, :cond_2a

    const/16 v3, 0x7e

    if-gt v2, v3, :cond_2a

    const/16 v3, 0x3d

    if-eq v2, v3, :cond_2a

    const/16 v3, 0x5c

    if-eq v2, v3, :cond_2a

    goto :goto_2c

    :cond_2a
    const/16 v2, 0x5f

    :goto_2c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 51
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 55
    :cond_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static systemWrite(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJJJ)Z
    .locals 16

    .line 88
    move/from16 v0, p0

    const/4 v1, 0x0

    if-nez p3, :cond_b

    :try_start_5
    const-string v2, "unknown"

    goto :goto_d

    .line 128
    :catchall_8
    move-exception v0

    goto/16 :goto_20f

    .line 88
    :cond_b
    move-object/from16 v2, p3

    .line 90
    :goto_d
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const v4, 0x8000

    if-le v3, v4, :cond_1c

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return v1

    .line 91
    :cond_1c
    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 92
    move v4, v1

    move v5, v4

    .line 93
    :goto_22
    const/16 v6, 0x708

    invoke-static {v3, v4, v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemChunkEnd(Ljava/lang/String;II)I

    move-result v4

    const/4 v7, 0x1

    add-int/2addr v5, v7

    .line 94
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v4, v8, :cond_205

    .line 95
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    array-length v4, v4

    mul-int/lit16 v8, v5, 0x280

    add-int/2addr v4, v8

    .line 96
    sget-object v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_RATE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v8}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v8

    if-nez v8, :cond_48

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_47
    .catchall {:try_start_5 .. :try_end_47} :catchall_8

    return v1

    .line 98
    :cond_48
    :try_start_48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    .line 99
    sget-wide v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateAt:J

    sub-long v10, v8, v10

    const-wide/32 v12, 0x3b9aca00

    cmp-long v10, v10, v12

    if-ltz v10, :cond_5d

    sput-wide v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateAt:J

    sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateParts:I

    sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateBytes:I

    .line 100
    :cond_5d
    sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateParts:I

    rsub-int v8, v8, 0x80

    if-gt v5, v8, :cond_1f3

    sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateBytes:I

    const/high16 v9, 0x40000

    sub-int/2addr v9, v8

    if-le v4, v9, :cond_6c

    goto/16 :goto_1f3

    .line 104
    :cond_6c
    sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateParts:I

    add-int/2addr v8, v5

    sput v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateParts:I

    sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateBytes:I

    add-int/2addr v8, v4

    sput v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemRateBytes:I
    :try_end_76
    .catchall {:try_start_48 .. :try_end_76} :catchall_1fe

    .line 105
    :try_start_76
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_RATE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 106
    const/4 v4, 0x4

    const/4 v8, 0x6

    if-lt v0, v8, :cond_80

    goto :goto_85

    .line 107
    :cond_80
    const/4 v8, 0x5

    if-lt v0, v8, :cond_84

    goto :goto_85

    :cond_84
    move v8, v4

    .line 108
    :goto_85
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FIRST:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0
    :try_end_8b
    .catchall {:try_start_76 .. :try_end_8b} :catchall_8

    const-string v9, " seq="

    const-string v10, " session="

    const-string v11, "MWEnhance"

    if-eqz v0, :cond_c9

    :try_start_93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "module=core event=system_log_start sink=logcat versionProfile=unknown buildId=unknown sourceRevision=l-systemlog-20261203 pid="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

    .line 110
    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " part=1 parts=1 durable=false payload_limit_bytes=3000 fragment_encoding=backslash"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-static {v4, v11, v0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    .line 111
    :cond_c9
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v12

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "module="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0x10

    move-object/from16 v14, p1

    invoke-static {v14, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemToken(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " event="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0x60

    move-object/from16 v15, p2

    invoke-static {v15, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemToken(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " sink=logcat "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "versionProfile=unknown buildId=unknown sourceRevision=l-systemlog-20261203"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " pid="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v14, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " event_seq="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v9, p8

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " wall_ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v12, p4

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " mono_ns="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v9, p6

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " tid="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v9, p10

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " java_thread="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v9, p12

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " chars="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 115
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " escaped_chars="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 116
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " encoding=backslash parts="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    nop

    .line 118
    move v4, v1

    move v2, v7

    :goto_18b
    if-gt v2, v5, :cond_1f2

    .line 119
    invoke-static {v3, v4, v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->systemChunkEnd(Ljava/lang/String;II)I

    move-result v9

    .line 120
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " part="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " offset="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " end="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " | "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 121
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    array-length v10, v10

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v10, v12

    add-int/2addr v10, v7

    const/16 v12, 0xbb8

    if-le v10, v12, :cond_1e1

    .line 122
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return v1

    .line 124
    :cond_1e1
    invoke-static {v8, v11, v4}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_1ed

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1ec
    .catchall {:try_start_93 .. :try_end_1ec} :catchall_8

    return v1

    .line 125
    :cond_1ed
    nop

    .line 118
    add-int/lit8 v2, v2, 0x1

    move v4, v9

    goto :goto_18b

    .line 127
    :cond_1f2
    return v7

    .line 101
    :cond_1f3
    :goto_1f3
    :try_start_1f3
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1f8
    .catchall {:try_start_1f3 .. :try_end_1f8} :catchall_1fe

    .line 105
    :try_start_1f8
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_RATE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 101
    return v1

    .line 105
    :catchall_1fe
    move-exception v0

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_RATE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
    :try_end_205
    .catchall {:try_start_1f8 .. :try_end_205} :catchall_8

    .line 94
    :cond_205
    move-object/from16 v14, p1

    move-object/from16 v15, p2

    move-wide/from16 v12, p4

    move-wide/from16 v9, p8

    goto/16 :goto_22

    .line 128
    :goto_20f
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return v1
.end method

.method private static writeHealth()V
    .locals 14

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 450
    const-string v1, "schema=rt_perf_v1 revision=V2.0.30 sink=logcat file_io=false old_io_metrics_applicable=false pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " session_ns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 451
    const-string v2, " writer_kernel_tid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 452
    const-string v2, " writer_java_thread_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 453
    const-string v2, " fine_enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " now_mono_ns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 454
    const-string v2, " offers="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->OFFERS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " accepted="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 455
    const-string v2, " written="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writtenRecords:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " writer_attempts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerAttempts:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 456
    const-string v2, " drop_busy="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " drop_full="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 457
    const-string v2, " drop_rate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " drop_error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 458
    const-string v2, " truncated="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->TRUNCATED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " failures="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 459
    const-string v2, " file_lock_contentions="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 460
    const-string v2, " system_dropped_records="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 461
    const-string v2, " system_failures="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SYSTEM_FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 462
    const-string v2, " callbacks="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->CALLBACKS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " workers="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKERS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 463
    const-string v2, " worker_returns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKER_RETURNS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " metric_errors="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 464
    const-string v2, " slow_dropped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 465
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 467
    :try_start_16d
    const-string v1, " queue_records="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " queue_charge_bytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " oldest_age_ns="

    .line 468
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    const/4 v3, 0x1

    if-nez v2, :cond_193

    const-wide/16 v4, 0x0

    goto :goto_1a0

    :cond_193
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    sget v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    aget-object v2, v2, v6

    aget-wide v6, v2, v3

    sub-long/2addr v4, v6

    :goto_1a0
    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    :try_end_1a3
    .catchall {:try_start_16d .. :try_end_1a3} :catchall_252

    .line 469
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 471
    const-string v1, " snapshot_atomic=false unit=ns hist=count,sum,max,b0_100us,b100us_1ms,b1_5ms,b5_20ms,b20_100ms,gt100ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    const/4 v1, 0x0

    move v2, v1

    :goto_1af
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_NAMES:[Ljava/lang/String;

    array-length v4, v4

    const/16 v5, 0x2c

    if-ge v2, v4, :cond_1e5

    .line 473
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x3d

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 474
    move v4, v1

    :goto_1ca
    const/16 v6, 0x9

    if-ge v4, v6, :cond_1e2

    .line 475
    if-eqz v4, :cond_1d3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 476
    :cond_1d3
    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    mul-int/lit8 v7, v2, 0x9

    add-int/2addr v7, v4

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicLongArray;->get(I)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 474
    add-int/lit8 v4, v4, 0x1

    goto :goto_1ca

    .line 472
    :cond_1e2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1af

    .line 480
    :cond_1e5
    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 482
    move v2, v1

    :goto_1eb
    const/16 v4, 0x8

    if-ge v2, v4, :cond_227

    :try_start_1ef
    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    if-lez v4, :cond_227

    .line 483
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    sget v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    aget-object v4, v4, v6

    .line 484
    const-string v6, " slow="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    move v6, v1

    :goto_1ff
    const/4 v7, 0x5

    if-ge v6, v7, :cond_20f

    if-eqz v6, :cond_207

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_207
    aget-wide v7, v4, v6

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1ff

    .line 486
    :cond_20f
    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    add-int/2addr v4, v3

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    array-length v6, v6

    rem-int/2addr v4, v6

    sput v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    sub-int/2addr v4, v3

    sput v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I
    :try_end_21d
    .catchall {:try_start_1ef .. :try_end_21d} :catchall_220

    .line 482
    add-int/lit8 v2, v2, 0x1

    goto :goto_1eb

    .line 488
    :catchall_220
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_227
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 489
    const-string v1, " prepared_boundary=wrapper_creation worker_boundary=wrapper_finally bridge_return_is_ack=false rendered=unknown"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    .line 491
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 492
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    int-to-long v10, v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v12

    .line 491
    const-string v2, "perf_health"

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v13}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V

    .line 493
    return-void

    .line 469
    :catchall_252
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method private static writeResourceHealth()V
    .locals 57

    .line 553
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 554
    invoke-static {}, Landroid/os/Debug;->threadCpuTimeNanos()J

    move-result-wide v3

    .line 555
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 556
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 557
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 558
    nop

    .line 559
    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x1

    :try_start_1a
    invoke-static {}, Landroid/os/Process;->getElapsedCpuTime()J

    move-result-wide v18
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2e

    cmp-long v0, v18, v13

    if-gez v0, :cond_2d

    :try_start_22
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v20, v0, v15

    add-long v20, v20, v16

    aput-wide v20, v0, v15
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2b

    goto :goto_2d

    .line 560
    :catchall_2b
    move-exception v0

    goto :goto_31

    :cond_2d
    :goto_2d
    goto :goto_39

    :catchall_2e
    move-exception v0

    const-wide/16 v18, -0x1

    :goto_31
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v20, v0, v15

    add-long v20, v20, v16

    aput-wide v20, v0, v15

    :goto_39
    move-wide/from16 v20, v13

    move-wide/from16 v13, v18

    .line 561
    cmp-long v0, v13, v20

    if-ltz v0, :cond_7d

    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    cmp-long v0, v18, v20

    if-ltz v0, :cond_7d

    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    cmp-long v0, v13, v18

    if-ltz v0, :cond_7d

    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    cmp-long v0, v9, v18

    if-lez v0, :cond_7d

    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    cmp-long v0, v5, v18

    if-ltz v0, :cond_7d

    .line 563
    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    sub-long v11, v13, v18

    .line 564
    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    move-wide/from16 v24, v3

    sub-long v3, v9, v18

    .line 565
    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    sub-long v18, v5, v18

    .line 566
    move-wide/from16 v26, v13

    long-to-double v13, v11

    const-wide v28, 0x408f400000000000L    # 1000.0

    mul-double v13, v13, v28

    move-wide/from16 v28, v11

    long-to-double v11, v3

    div-double/2addr v13, v11

    double-to-long v11, v13

    move-wide/from16 v13, v18

    move-wide/from16 v18, v11

    move-wide/from16 v11, v28

    goto :goto_89

    .line 561
    :cond_7d
    move-wide/from16 v24, v3

    move-wide/from16 v26, v13

    .line 568
    const-wide/16 v3, -0x1

    const-wide/16 v11, -0x1

    const-wide/16 v13, -0x1

    const-wide/16 v18, -0x1

    :goto_89
    sput-wide v26, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    sput-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    sput-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    .line 569
    nop

    .line 571
    const/16 v28, 0x1

    :try_start_92
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 572
    invoke-virtual {v0}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v29
    :try_end_9a
    .catchall {:try_start_92 .. :try_end_9a} :catchall_ad

    :try_start_9a
    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v31
    :try_end_9e
    .catchall {:try_start_9a .. :try_end_9e} :catchall_ab

    :try_start_9e
    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v33
    :try_end_a2
    .catchall {:try_start_9e .. :try_end_a2} :catchall_a9

    .line 573
    sub-long v35, v29, v31

    .line 574
    move-wide/from16 v41, v33

    move-wide/from16 v43, v35

    goto :goto_be

    :catchall_a9
    move-exception v0

    goto :goto_b2

    :catchall_ab
    move-exception v0

    goto :goto_b0

    :catchall_ad
    move-exception v0

    const-wide/16 v29, -0x1

    :goto_b0
    const-wide/16 v31, -0x1

    :goto_b2
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v33, v0, v28

    add-long v33, v33, v16

    aput-wide v33, v0, v28

    const-wide/16 v41, -0x1

    const-wide/16 v43, -0x1

    :goto_be
    move-wide/from16 v37, v29

    move-wide/from16 v39, v31

    .line 575
    nop

    .line 577
    const/16 v29, 0x2

    :try_start_c5
    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v30
    :try_end_c9
    .catchall {:try_start_c5 .. :try_end_c9} :catchall_d8

    .line 578
    :try_start_c9
    invoke-static {}, Landroid/os/Debug;->getNativeHeapSize()J

    move-result-wide v32
    :try_end_cd
    .catchall {:try_start_c9 .. :try_end_cd} :catchall_d6

    :try_start_cd
    invoke-static {}, Landroid/os/Debug;->getNativeHeapFreeSize()J

    move-result-wide v34
    :try_end_d1
    .catchall {:try_start_cd .. :try_end_d1} :catchall_d4

    .line 579
    move-wide/from16 v49, v34

    goto :goto_e7

    :catchall_d4
    move-exception v0

    goto :goto_dd

    :catchall_d6
    move-exception v0

    goto :goto_db

    :catchall_d8
    move-exception v0

    const-wide/16 v30, -0x1

    :goto_db
    const-wide/16 v32, -0x1

    :goto_dd
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v34, v0, v29

    add-long v34, v34, v16

    aput-wide v34, v0, v29

    const-wide/16 v49, -0x1

    :goto_e7
    move-wide/from16 v45, v30

    move-wide/from16 v47, v32

    .line 580
    nop

    .line 581
    nop

    .line 582
    :try_start_ed
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceReadStatus()I

    move-result v0
    :try_end_f1
    .catchall {:try_start_ed .. :try_end_f1} :catchall_f7

    .line 583
    move-wide/from16 v30, v13

    move/from16 v14, v28

    :goto_f5
    move v13, v0

    goto :goto_10d

    :catchall_f7
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    move-wide/from16 v30, v13

    const-wide/16 v13, -0x1

    invoke-static {v0, v13, v14}, Ljava/util/Arrays;->fill([JJ)V

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    const/4 v13, 0x3

    aget-wide v32, v0, v13

    add-long v32, v32, v16

    aput-wide v32, v0, v13

    const/4 v0, -0x1

    move v14, v15

    goto :goto_f5

    .line 584
    :goto_10d
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_KEYS:[Ljava/lang/String;

    move/from16 v32, v15

    array-length v15, v0

    move/from16 v33, v13

    new-array v13, v15, [J

    .line 585
    move-wide/from16 v34, v3

    const-wide/16 v3, -0x1

    invoke-static {v13, v3, v4}, Ljava/util/Arrays;->fill([JJ)V

    .line 586
    nop

    .line 588
    const/16 v22, 0x4

    :try_start_120
    invoke-static {}, Landroid/os/Debug;->getRuntimeStats()Ljava/util/Map;

    move-result-object v0
    :try_end_124
    .catchall {:try_start_120 .. :try_end_124} :catchall_15a

    .line 589
    if-eqz v0, :cond_14a

    .line 590
    nop

    .line 591
    move/from16 v4, v28

    move/from16 v3, v32

    :goto_12b
    if-ge v3, v15, :cond_14c

    .line 592
    :try_start_12d
    sget-object v23, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_KEYS:[Ljava/lang/String;

    move/from16 v36, v3

    aget-object v3, v23, v36

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNumber(Ljava/lang/String;)J

    move-result-wide v51

    aput-wide v51, v13, v36

    .line 593
    aget-wide v51, v13, v36

    cmp-long v3, v51, v20

    if-gez v3, :cond_147

    move/from16 v4, v32

    .line 591
    :cond_147
    add-int/lit8 v3, v36, 0x1

    goto :goto_12b

    .line 589
    :cond_14a
    move/from16 v4, v32

    .line 596
    :cond_14c
    if-nez v4, :cond_159

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v51, v0, v22

    add-long v51, v51, v16

    aput-wide v51, v0, v22
    :try_end_156
    .catchall {:try_start_12d .. :try_end_156} :catchall_157

    goto :goto_159

    .line 597
    :catchall_157
    move-exception v0

    goto :goto_15d

    :cond_159
    :goto_159
    goto :goto_165

    :catchall_15a
    move-exception v0

    move/from16 v4, v32

    :goto_15d
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v51, v0, v22

    add-long v51, v51, v16

    aput-wide v51, v0, v22

    .line 598
    :goto_165
    sget-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssNextNs:J

    cmp-long v0, v1, v22

    if-ltz v0, :cond_16e

    move/from16 v3, v28

    goto :goto_170

    :cond_16e
    move/from16 v3, v32

    .line 599
    :goto_170
    if-eqz v3, :cond_226

    .line 600
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v22

    .line 601
    sput-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssAttemptNs:J

    sput-boolean v32, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    .line 603
    :try_start_17a
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 604
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V
    :try_end_182
    .catchall {:try_start_17a .. :try_end_182} :catchall_1ea

    .line 606
    move-object/from16 v36, v13

    :try_start_184
    sget-object v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    array-length v13, v13
    :try_end_187
    .catchall {:try_start_184 .. :try_end_187} :catchall_1e6

    move/from16 v51, v3

    :try_start_189
    new-array v3, v13, [J
    :try_end_18b
    .catchall {:try_start_189 .. :try_end_18b} :catchall_1e4

    .line 607
    move/from16 v52, v15

    :try_start_18d
    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v15
    :try_end_191
    .catchall {:try_start_18d .. :try_end_191} :catchall_1e0

    move/from16 v53, v14

    int-to-long v14, v15

    :try_start_194
    aput-wide v14, v3, v32

    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateDirty()I

    move-result v14

    int-to-long v14, v14

    aput-wide v14, v3, v28

    .line 608
    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateClean()I

    move-result v14

    int-to-long v14, v14

    aput-wide v14, v3, v29

    .line 609
    aget-wide v14, v3, v32

    cmp-long v14, v14, v20

    if-lez v14, :cond_1d6

    .line 610
    move/from16 v14, v32

    :goto_1ac
    sget-object v15, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_KEYS:[Ljava/lang/String;

    array-length v15, v15

    if-ge v14, v15, :cond_1c6

    .line 611
    add-int/lit8 v15, v14, 0x3

    sget-object v29, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_KEYS:[Ljava/lang/String;

    move/from16 v54, v14

    aget-object v14, v29, v54

    invoke-virtual {v0, v14}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNumber(Ljava/lang/String;)J

    move-result-wide v55

    aput-wide v55, v3, v15

    .line 610
    add-int/lit8 v14, v54, 0x1

    goto :goto_1ac

    .line 612
    :cond_1c6
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    move/from16 v14, v32

    invoke-static {v3, v14, v0, v14, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 613
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v13

    sput-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    .line 614
    sput-boolean v28, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    .line 615
    goto :goto_1fc

    .line 609
    :cond_1d6
    new-instance v0, Ljava/io/IOException;

    const-string v3, "pss_empty"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1de
    .catchall {:try_start_194 .. :try_end_1de} :catchall_1de

    .line 615
    :catchall_1de
    move-exception v0

    goto :goto_1f3

    :catchall_1e0
    move-exception v0

    move/from16 v53, v14

    goto :goto_1f3

    :catchall_1e4
    move-exception v0

    goto :goto_1ef

    :catchall_1e6
    move-exception v0

    move/from16 v51, v3

    goto :goto_1ef

    :catchall_1ea
    move-exception v0

    move/from16 v51, v3

    move-object/from16 v36, v13

    :goto_1ef
    move/from16 v53, v14

    move/from16 v52, v15

    :goto_1f3
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    const/4 v3, 0x5

    aget-wide v13, v0, v3

    add-long v13, v13, v16

    aput-wide v13, v0, v3

    .line 616
    :goto_1fc
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v13

    .line 617
    sub-long v22, v13, v22

    sput-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    .line 618
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    if-eqz v0, :cond_218

    sget-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    const-wide/32 v54, 0x5f5e100

    cmp-long v0, v22, v54

    if-lez v0, :cond_212

    goto :goto_218

    .line 619
    :cond_212
    const-wide v22, 0xdf8475800L

    goto :goto_21d

    :cond_218
    :goto_218
    const-wide v22, 0x1bf08eb000L

    :goto_21d
    sput-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    .line 620
    sget-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    add-long v13, v13, v22

    sput-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssNextNs:J

    goto :goto_22e

    .line 599
    :cond_226
    move/from16 v51, v3

    move-object/from16 v36, v13

    move/from16 v53, v14

    move/from16 v52, v15

    .line 622
    :goto_22e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v13

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v3, 0xc00

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 624
    const-string v3, "schema=rt_resource_v1 scope=process revision=resource-candidate-20261121 sink=logcat file_io=false old_io_metrics_applicable=false pid="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v15, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 625
    const-string v15, " session_ns="

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v22, v13

    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " seq="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceSequence:J

    add-long v13, v13, v16

    sput-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceSequence:J

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 626
    const-string v13, " sample_wall_ms="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " sample_mono_ns="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 627
    const-string v13, " elapsed_ms="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " uptime_ms="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 628
    const-string v5, " cpu_total_ms="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v26

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " cpu_delta_ms="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 629
    const-string v5, " window_uptime_ms="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v34

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, " window_elapsed_ms="

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v9, v30

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 630
    const-string v11, " window_suspend_ms="

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    cmp-long v11, v9, v20

    if-gez v11, :cond_2c6

    const-wide/16 v13, -0x1

    goto :goto_2ce

    :cond_2c6
    sub-long v13, v9, v5

    move-wide/from16 v5, v20

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    :goto_2ce
    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 631
    const-string v5, " cpu_one_core_permille="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v11, v18

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 632
    const-string v5, " java_used_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v43

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " java_committed_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v37

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 633
    const-string v5, " java_free_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v39

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " java_max_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v41

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 634
    const-string v5, " native_allocated_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v45

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " native_heap_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v47

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 635
    const-string v5, " native_free_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v49

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " proc_ok="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v15, v53

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 636
    const-string v5, " proc_read_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v5, v33

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " gc_ok="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 637
    const/4 v14, 0x0

    :goto_354
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    array-length v3, v3

    const/16 v4, 0x3d

    const/16 v5, 0x20

    if-ge v14, v3, :cond_377

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_NAMES:[Ljava/lang/String;

    aget-object v5, v5, v14

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    aget-wide v4, v4, v14

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    goto :goto_354

    .line 638
    :cond_377
    const/4 v14, 0x0

    :goto_378
    move/from16 v3, v52

    if-ge v14, v3, :cond_396

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_NAMES:[Ljava/lang/String;

    aget-object v9, v9, v14

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-wide v9, v36, v14

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    move/from16 v52, v3

    goto :goto_378

    .line 639
    :cond_396
    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    const-wide/16 v20, 0x0

    cmp-long v3, v9, v20

    if-eqz v3, :cond_3a1

    move/from16 v3, v28

    goto :goto_3a2

    :cond_3a1
    const/4 v3, 0x0

    .line 640
    :goto_3a2
    const-string v6, " pss_attempted="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move/from16 v9, v51

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " pss_last_attempt_ok="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-boolean v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 641
    const-string v9, " pss_valid="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " pss_sample_mono_ns="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v3, :cond_3cf

    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    goto :goto_3d1

    :cond_3cf
    const-wide/16 v13, -0x1

    :goto_3d1
    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 642
    const-string v9, " pss_age_ns="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v3, :cond_3e2

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    sub-long v13, v22, v9

    goto :goto_3e4

    :cond_3e2
    const-wide/16 v13, -0x1

    :goto_3e4
    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 643
    const-string v9, " pss_last_attempt_mono_ns="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssAttemptNs:J

    const-wide/16 v20, 0x0

    cmp-long v9, v9, v20

    if-nez v9, :cond_3f9

    const-wide/16 v13, -0x1

    goto :goto_3fb

    :cond_3f9
    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssAttemptNs:J

    :goto_3fb
    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 644
    const-string v9, " pss_last_duration_ns="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " pss_interval_ns="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 645
    const/4 v14, 0x0

    :goto_417
    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    array-length v6, v6

    if-ge v14, v6, :cond_43b

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_NAMES:[Ljava/lang/String;

    aget-object v9, v9, v14

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v3, :cond_433

    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    aget-wide v9, v9, v14

    goto :goto_435

    :cond_433
    const-wide/16 v9, -0x1

    :goto_435
    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    goto :goto_417

    .line 646
    :cond_43b
    const-string v3, " process_append_bytes="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceAppendBytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " managed_files="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskFiles:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 647
    const-string v4, " managed_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskBytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " managed_limit_files="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v14, 0x0

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 648
    const-string v4, " managed_volume_limit_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 649
    const-string v4, " managed_observed_mono_ns="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    const-wide/16 v20, 0x0

    cmp-long v4, v4, v20

    if-nez v4, :cond_485

    const-wide/16 v4, -0x1

    goto :goto_487

    :cond_485
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    :goto_487
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 650
    const-string v4, " managed_age_ns="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    const-wide/16 v20, 0x0

    cmp-long v4, v4, v20

    if-nez v4, :cond_49c

    const-wide/16 v4, -0x1

    goto :goto_4a0

    :cond_49c
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    sub-long v4, v22, v4

    :goto_4a0
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 651
    const-string v4, " rotations="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " errors_cpu_java_native_proc_gc_pss="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 652
    move v15, v14

    :goto_4b6
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    array-length v3, v3

    if-ge v15, v3, :cond_4cc

    if-eqz v15, :cond_4c2

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4c2
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v3, v3, v15

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v15, 0x1

    goto :goto_4b6

    .line 653
    :cond_4cc
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 654
    invoke-static {}, Landroid/os/Debug;->threadCpuTimeNanos()J

    move-result-wide v1

    .line 655
    const-wide/16 v20, 0x0

    cmp-long v5, v24, v20

    if-ltz v5, :cond_4e3

    cmp-long v5, v1, v24

    if-gez v5, :cond_4e0

    goto :goto_4e3

    :cond_4e0
    sub-long v11, v1, v24

    goto :goto_4e5

    :cond_4e3
    :goto_4e3
    const-wide/16 v11, -0x1

    .line 656
    :goto_4e5
    const-string v1, " unexpected_failures="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceUnexpectedFailures:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " collect_wall_ns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 657
    const-string v2, " collect_thread_cpu_ns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 658
    const-string v2, " collect_excludes=encode_write snapshot_atomic=false graphics_scope=self_visible graphics_complete=unknown"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    .line 660
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    int-to-long v13, v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v15

    const-string v5, "resource_health"

    const-wide/16 v11, 0x0

    invoke-static/range {v5 .. v16}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V

    .line 661
    return-void
.end method

.method private static writerLoop()V
    .locals 22

    .line 410
    const-wide/16 v3, 0x0

    .line 412
    :goto_2
    nop

    .line 413
    nop

    .line 414
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 416
    :try_start_9
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    const/4 v5, 0x0

    if-eqz v0, :cond_52

    .line 417
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    .line 418
    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    aget-object v6, v6, v0

    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    aget-object v7, v7, v0

    .line 419
    sget-object v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    aget-object v8, v8, v0

    .line 420
    const/4 v9, 0x0

    aget-wide v9, v8, v9

    const/4 v11, 0x1

    aget-wide v12, v8, v11

    const/4 v14, 0x2

    aget-wide v14, v8, v14

    const/16 v16, 0x3

    aget-wide v16, v8, v16

    const/16 v18, 0x4

    aget-wide v18, v8, v18

    .line 421
    sget v20, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    const/16 v21, 0x5

    aget-wide v1, v8, v21

    long-to-int v1, v1

    sub-int v20, v20, v1

    sput v20, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    sub-int/2addr v1, v11

    sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    add-int/2addr v1, v11

    rem-int/lit16 v1, v1, 0x80

    sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    .line 422
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    aput-object v5, v1, v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    aput-object v5, v1, v0
    :try_end_4c
    .catchall {:try_start_9 .. :try_end_4c} :catchall_ca

    move-object v5, v6

    move-object v6, v7

    move-wide v7, v9

    move-wide v9, v12

    move-wide v11, v14

    goto :goto_5d

    .line 416
    :cond_52
    move-object v6, v5

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    .line 424
    :goto_5d
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 425
    move-wide v14, v11

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12

    .line 426
    if-eqz v5, :cond_7a

    .line 427
    move-wide v10, v9

    const/16 v9, 0xb

    invoke-static/range {v9 .. v15}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 428
    move-wide v0, v12

    move-wide v9, v10

    move-wide v11, v14

    move-wide/from16 v13, v16

    move-wide/from16 v15, v18

    invoke-static/range {v5 .. v16}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V

    goto :goto_7b

    .line 426
    :cond_7a
    move-wide v0, v12

    .line 430
    :goto_7b
    cmp-long v2, v0, v3

    if-ltz v2, :cond_89

    .line 431
    const-wide v2, 0x12a05f200L

    add-long v3, v0, v2

    .line 432
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writeHealth()V

    .line 434
    :cond_89
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    .line 435
    sget-wide v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    cmp-long v2, v0, v6

    if-ltz v2, :cond_bd

    .line 436
    const-wide v6, 0x6fc23ac00L

    add-long/2addr v0, v6

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    .line 437
    :try_start_9b
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writeResourceHealth()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_a6

    .line 439
    :goto_9e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    add-long/2addr v0, v6

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    goto :goto_bd

    .line 438
    :catchall_a6
    move-exception v0

    :try_start_a7
    sget-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceUnexpectedFailures:J

    const-wide/16 v8, 0x1

    add-long/2addr v1, v8

    sput-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceUnexpectedFailures:J

    const-string v1, "resource_sample"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_b3
    .catchall {:try_start_a7 .. :try_end_b3} :catchall_b4

    goto :goto_9e

    .line 439
    :catchall_b4
    move-exception v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    add-long/2addr v1, v6

    sput-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    throw v0

    .line 441
    :cond_bd
    :goto_bd
    if-nez v5, :cond_c8

    .line 442
    const-wide/32 v0, 0x5f5e100

    invoke-static {v0, v1}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V

    .line 443
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 445
    :cond_c8
    goto/16 :goto_2

    .line 424
    :catchall_ca
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method
