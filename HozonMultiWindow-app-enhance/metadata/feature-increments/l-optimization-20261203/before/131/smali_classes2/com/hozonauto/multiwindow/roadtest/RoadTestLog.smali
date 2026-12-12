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

.field private static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download/zq-log/Mutwindown"

.field private static final DROP_BUSY:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEADER:Ljava/lang/String; = "# Mutwindown rolling log v1 | rotation=3 files | max_bytes=10000000 | line=timestamp | tag | params | output"

.field private static final LOG_WRITER:Ljava/lang/Thread;

.field private static final MAX_BYTES:J = 0x989680L

.field private static final MAX_CREATE_CONFLICTS:I = 0x20

.field private static final MAX_FILES:I = 0x3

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

.field private static volatile writerAttempts:J

.field private static volatile writerReady:Z

.field private static volatile writtenRecords:J


# direct methods
.method static constructor <clinit>()V
    .locals 27

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    .line 35
    const-string v0, ""

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    .line 43
    const-string v0, "none"

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    .line 46
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 47
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 48
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 49
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 56
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 57
    const/16 v0, 0x80

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    .line 58
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    .line 60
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

    .line 63
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->OFFERS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 64
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 65
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    .line 66
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

    .line 67
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

    .line 68
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    .line 69
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->TRUNCATED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 72
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    .line 73
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    sput-wide v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    .line 74
    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    .line 75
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

    .line 81
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLongArray;

    const/16 v2, 0xab

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicLongArray;-><init>(I)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    .line 82
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 83
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->CALLBACKS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 84
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKERS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 85
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKER_RETURNS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 86
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    .line 87
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    .line 88
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 90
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

    .line 92
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 97
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    const-wide v5, 0x6fc23ac00L

    add-long/2addr v0, v5

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    .line 98
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    .line 101
    new-array v2, v4, [J

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    .line 102
    const/16 v2, 0x4000

    new-array v2, v2, [B

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    .line 103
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

    .line 105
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

    .line 107
    const/16 v2, 0x8

    new-array v2, v2, [J

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    .line 108
    const-string v8, "art.gc.blocking-gc-count"

    const-string v9, "art.gc.blocking-gc-time"

    const-string v4, "art.gc.gc-count"

    const-string v5, "art.gc.gc-time"

    const-string v6, "art.gc.bytes-allocated"

    const-string v7, "art.gc.bytes-freed"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_KEYS:[Ljava/lang/String;

    .line 110
    const-string v8, "gc_blocking_count"

    const-string v9, "gc_blocking_time_ms"

    const-string v4, "gc_count"

    const-string v5, "gc_time_ms"

    const-string v6, "gc_allocated_bytes"

    const-string v7, "gc_freed_bytes"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_NAMES:[Ljava/lang/String;

    .line 112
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

    .line 114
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

    .line 118
    const/16 v2, 0xb

    new-array v2, v2, [J

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    .line 120
    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    const-wide v4, 0xdf8475800L

    sput-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    .line 122
    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskFiles:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskBytes:J

    .line 124
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;

    const-string v1, "RoadLogWriter"

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    .line 139
    :try_start_1cf
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    sput-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerReady:Z
    :try_end_1db
    .catchall {:try_start_1cf .. :try_end_1db} :catchall_1dc

    .line 140
    goto :goto_1e2

    :catchall_1dc
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 141
    :goto_1e2
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 24
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerLoop()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static boundedLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B
    .locals 7

    .line 827
    const-string v0, "unknown"

    if-nez p1, :cond_5

    move-object p1, v0

    .line 828
    :cond_5
    if-nez p2, :cond_8

    move-object p2, v0

    .line 830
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

    .line 831
    :goto_1b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 832
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 833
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

    .line 834
    nop

    .line 835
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

    .line 836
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

    .line 837
    array-length p2, p0

    if-gt p2, p3, :cond_99

    return-object p0

    .line 838
    :cond_99
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    array-length p2, p2

    sub-int/2addr p3, p2

    .line 839
    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 841
    :goto_a5
    if-lez p2, :cond_b0

    aget-byte p3, p0, p2

    and-int/lit16 p3, p3, 0xc0

    if-ne p3, v1, :cond_b0

    add-int/lit8 p2, p2, -0x1

    goto :goto_a5

    .line 842
    :cond_b0
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 843
    array-length p3, p1

    add-int/2addr p3, p2

    new-array p3, p3, [B

    .line 844
    invoke-static {p0, v2, p3, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 845
    array-length p0, p1

    invoke-static {p1, v2, p3, p2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 846
    return-object p3
.end method

.method private static checkPath(Ljava/io/File;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 783
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 784
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 785
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 786
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 788
    return-void

    .line 787
    :cond_23
    new-instance p0, Ljava/io/IOException;

    const-string p1, "log_path_redirect"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static compareVolumes(Ljava/io/File;Ljava/io/File;)I
    .locals 4

    .line 798
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 799
    if-nez v0, :cond_1a

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :cond_1a
    return v0
.end method

.method private static deleteManaged(Ljava/io/File;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 803
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 804
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 805
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_10

    .line 806
    return-void

    .line 805
    :cond_10
    new-instance p0, Ljava/io/IOException;

    const-string p1, "managed_delete_failed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 804
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "unmanaged_delete_rejected"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 809
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    .line 810
    const-string v0, "lock_contention"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    .line 811
    :cond_14
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    .line 813
    :try_start_16
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 814
    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAttempted:Z

    if-eqz v2, :cond_2a

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAtNs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x3b9aca00

    cmp-long v2, v2, v4

    if-gez v2, :cond_2a

    return-void

    .line 815
    :cond_2a
    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAttempted:Z

    .line 816
    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAtNs:J

    .line 817
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 819
    const-string v1, "RoadTestLog"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | ssLog | reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " failures="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " lock_contentions="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " error="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 821
    if-nez p1, :cond_79

    const-string p1, "none"

    goto :goto_81

    :cond_79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_81
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 819
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8c
    .catchall {:try_start_16 .. :try_end_8c} :catchall_8d

    .line 823
    goto :goto_8e

    .line 822
    :catchall_8d
    move-exception p0

    .line 824
    :goto_8e
    return-void
.end method

.method private static owned(Ljava/io/File;Ljava/io/File;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 791
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]+))?\\.log"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 792
    const/4 p0, 0x0

    return p0

    .line 793
    :cond_e
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 794
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private static perfRecord(IJJJ)V
    .locals 13

    .line 253
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-eqz v0, :cond_d7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_d7

    cmp-long v0, p3, p1

    if-gez v0, :cond_10

    goto/16 :goto_d7

    .line 255
    :cond_10
    sub-long v5, p3, p1

    .line 256
    mul-int/lit8 v0, p0, 0x9

    .line 257
    :try_start_14
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicLongArray;->incrementAndGet(I)J

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2, v5, v6}, Ljava/util/concurrent/atomic/AtomicLongArray;->addAndGet(IJ)J

    .line 258
    const/4 v7, 0x0

    move v8, v7

    :goto_22
    const/4 v9, 0x3

    const/4 v10, 0x4

    if-ge v8, v10, :cond_45

    .line 259
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    add-int/lit8 v2, v0, 0x2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicLongArray;->get(I)J

    move-result-wide v3

    .line 260
    cmp-long v1, v3, v5

    if-gez v1, :cond_45

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual/range {v1 .. v6}, Ljava/util/concurrent/atomic/AtomicLongArray;->compareAndSet(IJJ)Z

    move-result v1

    if-eqz v1, :cond_3b

    goto :goto_45

    .line 261
    :cond_3b
    if-ne v8, v9, :cond_42

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 258
    :cond_42
    add-int/lit8 v8, v8, 0x1

    goto :goto_22

    .line 263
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

    .line 264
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

    .line 265
    :goto_74
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    add-int/2addr v0, v1

    invoke-virtual {v4, v0}, Ljava/util/concurrent/atomic/AtomicLongArray;->incrementAndGet(I)J

    .line 266
    cmp-long v0, v5, v2

    if-gez v0, :cond_7f

    return-void

    .line 267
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

    .line 269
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

    .line 273
    :try_start_99
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_9e
    .catchall {:try_start_99 .. :try_end_9e} :catchall_d0

    .line 269
    return-void

    .line 270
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

    .line 271
    int-to-long v1, p0

    aput-wide v1, v0, v7

    const/4 p0, 0x1

    aput-wide p5, v0, p0

    const/4 p0, 0x2

    aput-wide p1, v0, p0

    aput-wide p3, v0, v9

    .line 272
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result p0

    int-to-long v1, p0

    aput-wide v1, v0, v10
    :try_end_c2
    .catchall {:try_start_9f .. :try_end_c2} :catchall_c8

    .line 273
    :try_start_c2
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 274
    goto :goto_d6

    .line 273
    :catchall_c8
    move-exception v0

    move-object p0, v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_d0
    .catchall {:try_start_c2 .. :try_end_d0} :catchall_d0

    .line 274
    :catchall_d0
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 275
    :goto_d6
    return-void

    .line 253
    :cond_d7
    :goto_d7
    return-void
.end method

.method private static perfState(Ljava/lang/String;)V
    .locals 9

    .line 223
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 226
    :cond_5
    :try_start_5
    const-string v0, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_10

    const/4 p0, 0x0

    goto :goto_2d

    .line 227
    :cond_10
    const-string v0, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 p0, 0x1

    goto :goto_2d

    .line 228
    :cond_1a
    const-string v0, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    move p0, v1

    goto :goto_2d

    .line 229
    :cond_24
    const-string v0, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5d

    const/4 p0, 0x3

    .line 231
    :goto_2d
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 232
    if-nez v0, :cond_3f

    const/4 v0, 0x4

    new-array v0, v0, [J

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    invoke-virtual {v2, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 233
    :cond_3f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    .line 234
    aput-wide v5, v0, p0

    .line 235
    if-lt p0, v1, :cond_5c

    add-int/lit8 v2, p0, -0x2

    aget-wide v3, v0, v2

    const-wide/16 v7, 0x0

    cmp-long v3, v3, v7

    if-eqz v3, :cond_5c

    .line 236
    add-int/lit8 p0, p0, 0x7

    sub-int/2addr p0, v1

    aget-wide v3, v0, v2

    aget-wide v7, v0, v2

    move v2, p0

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_5c
    .catchall {:try_start_5 .. :try_end_5c} :catchall_5e

    .line 237
    :cond_5c
    goto :goto_64

    .line 230
    :cond_5d
    return-void

    .line 237
    :catchall_5e
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 238
    :goto_64
    return-void
.end method

.method private static resourceNumber(Ljava/lang/String;)J
    .locals 11

    .line 396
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

    .line 397
    :cond_13
    nop

    .line 398
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_17
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_3e

    .line 399
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int/lit8 v5, v5, -0x30

    .line 400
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

    .line 401
    :cond_38
    mul-long/2addr v2, v9

    add-long/2addr v2, v5

    .line 398
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 400
    :cond_3d
    :goto_3d
    return-wide v0

    .line 403
    :cond_3e
    return-wide v2

    .line 396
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

    .line 408
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    .line 409
    nop

    .line 410
    new-instance v1, Ljava/io/FileInputStream;

    const-string v0, "/proc/self/status"

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    move v2, v0

    .line 411
    :goto_11
    :try_start_11
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    array-length v3, v3

    if-ge v2, v3, :cond_2f

    .line 412
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    array-length v4, v4

    sub-int/2addr v4, v2

    invoke-virtual {v1, v3, v2, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    .line 413
    if-gez v3, :cond_23

    goto :goto_2f

    .line 414
    :cond_23
    if-eqz v3, :cond_27

    .line 415
    add-int/2addr v2, v3

    .line 416
    goto :goto_11

    .line 414
    :cond_27
    new-instance v0, Ljava/io/IOException;

    const-string v2, "proc_zero_read"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2f
    .catchall {:try_start_11 .. :try_end_2f} :catchall_120

    .line 417
    :cond_2f
    :goto_2f
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 418
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    array-length v1, v1

    if-eq v2, v1, :cond_118

    .line 419
    move v1, v0

    move v3, v1

    .line 420
    :goto_39
    if-ge v1, v2, :cond_117

    .line 421
    const/4 v4, 0x1

    add-int/2addr v3, v4

    const/16 v5, 0x80

    if-gt v3, v5, :cond_10f

    .line 422
    move v5, v1

    .line 423
    :goto_42
    if-ge v5, v2, :cond_4f

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    aget-byte v6, v6, v5

    const/16 v7, 0xa

    if-eq v6, v7, :cond_4f

    add-int/lit8 v5, v5, 0x1

    goto :goto_42

    .line 424
    :cond_4f
    move v6, v0

    :goto_50
    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_KEYS:[Ljava/lang/String;

    array-length v7, v7

    if-ge v6, v7, :cond_10b

    .line 425
    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_KEYS:[Ljava/lang/String;

    aget-object v7, v7, v6

    .line 426
    sub-int v8, v5, v1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-gt v8, v9, :cond_62

    goto :goto_7e

    .line 427
    :cond_62
    move v8, v0

    .line 428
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

    .line 429
    :cond_78
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v8, v7, :cond_81

    .line 424
    :goto_7e
    add-int/lit8 v6, v6, 0x1

    goto :goto_50

    .line 430
    :cond_81
    add-int/2addr v8, v1

    .line 431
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

    .line 432
    :cond_97
    nop

    .line 433
    const-wide/16 v9, 0x0

    move v11, v0

    .line 434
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

    .line 435
    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_BUFFER:[B

    add-int/lit8 v14, v8, 0x1

    aget-byte v8, v12, v8

    sub-int/2addr v8, v13

    .line 436
    int-to-long v12, v8

    const-wide v15, 0x7fffffffffffffffL

    sub-long/2addr v15, v12

    const-wide/16 v17, 0xa

    div-long v15, v15, v17

    cmp-long v8, v9, v15

    if-gtz v8, :cond_ca

    .line 437
    mul-long v9, v9, v17

    add-long/2addr v9, v12

    add-int/lit8 v11, v11, 0x1

    .line 438
    move v8, v14

    goto :goto_9b

    .line 436
    :cond_ca
    new-instance v0, Ljava/io/IOException;

    const-string v1, "proc_number_overflow"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 439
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

    .line 440
    :cond_e3
    const/4 v1, 0x6

    if-ne v6, v1, :cond_eb

    if-ne v8, v5, :cond_e9

    goto :goto_103

    :cond_e9
    move v4, v0

    goto :goto_103

    .line 441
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

    .line 442
    :goto_103
    if-eqz v11, :cond_10b

    if-eqz v4, :cond_10b

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    aput-wide v9, v1, v6

    .line 445
    :cond_10b
    add-int/lit8 v1, v5, 0x1

    .line 446
    goto/16 :goto_39

    .line 421
    :cond_10f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "proc_line_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 447
    :cond_117
    return v2

    .line 418
    :cond_118
    new-instance v0, Ljava/io/IOException;

    const-string v1, "proc_size_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 410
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

    .line 617
    const/4 v1, 0x1

    :try_start_4
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot(Z)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_a

    monitor-exit v0

    return-object v1

    .line 617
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

    .line 621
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

    .line 625
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "pilot_normalized"

    .line 626
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "nnp_raw"

    .line 627
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "nnp_normalized"

    .line 628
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

    .line 621
    monitor-exit v0

    return-object p0

    .line 620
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

    .line 39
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

    .line 279
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 280
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->OFFERS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v5

    .line 282
    :try_start_a
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerReady:Z

    if-nez v0, :cond_1c

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_134

    .line 307
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 282
    return-void

    .line 283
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

    .line 307
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 283
    return-void

    .line 285
    :cond_32
    :try_start_32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    .line 286
    sget-wide v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateWindow:J

    sub-long v7, v3, v7

    const-wide/32 v9, 0x3b9aca00

    cmp-long v0, v7, v9

    const/4 v7, 0x0

    if-ltz v0, :cond_46

    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateWindow:J

    sput v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateCount:I

    .line 287
    :cond_46
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->rateCount:I

    const/16 v3, 0x100

    if-lt v0, v3, :cond_5f

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_RATE:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_51
    .catchall {:try_start_32 .. :try_end_51} :catchall_12c

    .line 304
    :try_start_51
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_56
    .catchall {:try_start_51 .. :try_end_56} :catchall_134

    .line 307
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 287
    return-void

    .line 288
    :cond_5f
    const-string v0, "unknown"

    if-nez p0, :cond_64

    move-object p0, v0

    .line 289
    :cond_64
    if-nez p1, :cond_67

    move-object p1, v0

    .line 290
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

    .line 291
    :goto_7d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {p0, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 292
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 293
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

    .line 294
    :cond_af
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v0, v3

    const/4 v3, 0x2

    mul-int/2addr v0, v3

    add-int/2addr v0, v8

    .line 295
    sget v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    if-eq v9, v8, :cond_119

    sget v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueBytes:I

    const/high16 v10, 0x100000

    sub-int/2addr v10, v9

    if-le v0, v10, :cond_c7

    goto :goto_119

    .line 298
    :cond_c7
    sget v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    sget v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    add-int/2addr v9, v10

    rem-int/2addr v9, v8

    .line 299
    sget-object v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    aput-object p0, v8, v9

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    aput-object p1, p0, v9

    .line 300
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    aget-object p0, p0, v9

    .line 301
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    aput-wide v8, p0, v7

    aput-wide v1, p0, v4

    aput-wide v5, p0, v3

    .line 302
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

    .line 303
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

    .line 304
    :try_start_10e
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 305
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->LOG_WRITER:Ljava/lang/Thread;

    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_134

    goto :goto_13a

    .line 296
    :cond_119
    :goto_119
    :try_start_119
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_FULL:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_11e
    .catchall {:try_start_119 .. :try_end_11e} :catchall_12c

    .line 304
    :try_start_11e
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_123
    .catchall {:try_start_11e .. :try_end_123} :catchall_134

    .line 307
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 296
    return-void

    .line 304
    :catchall_12c
    move-exception v0

    move-object p0, v0

    :try_start_12e
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
    :try_end_134
    .catchall {:try_start_12e .. :try_end_134} :catchall_134

    .line 306
    :catchall_134
    move-exception v0

    :try_start_135
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->DROP_ERROR:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_13a
    .catchall {:try_start_135 .. :try_end_13a} :catchall_143

    .line 307
    :goto_13a
    const/4 v0, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 308
    return-void

    .line 307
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

    .line 858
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

    .line 859
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 858
    const-string v0, "bc"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 860
    return-void
.end method

.method public static ssLogBroadcastResult(Ljava/lang/String;)V
    .locals 3

    .line 863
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

    .line 864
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

    .line 865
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

    .line 866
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

    .line 868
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

    .line 869
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 866
    const-string v0, "bc"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 870
    return-void
.end method

.method public static declared-synchronized ssLogGate(Ljava/lang/String;)V
    .locals 9

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 888
    if-nez p0, :cond_7

    .line 889
    monitor-exit v0

    return-void

    .line 892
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

    .line 893
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLast:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    const/4 v2, 0x1

    .line 894
    :cond_26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 895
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

    .line 896
    :cond_39
    :try_start_39
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLast:Ljava/lang/String;

    .line 897
    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLoggedAtNs:J

    .line 898
    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    .line 899
    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    .line 900
    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    .line 901
    sget-boolean v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    .line 903
    const/4 v5, 0x2

    if-ne v1, v5, :cond_4b

    .line 904
    const-string v5, "r1"

    goto :goto_65

    .line 905
    :cond_4b
    if-ne v2, v5, :cond_52

    if-eqz v3, :cond_52

    .line 906
    const-string v5, "r2"

    goto :goto_65

    .line 907
    :cond_52
    const/4 v5, 0x3

    if-ne v1, v5, :cond_5a

    if-eqz v4, :cond_5a

    .line 908
    const-string v5, "r3"

    goto :goto_65

    .line 909
    :cond_5a
    if-ne v2, v5, :cond_63

    if-eqz v3, :cond_63

    if-eqz v4, :cond_63

    .line 910
    const-string v5, "r4"

    goto :goto_65

    .line 912
    :cond_63
    const-string v5, "none"

    .line 914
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

    .line 915
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 914
    invoke-static {v6, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_bd
    .catchall {:try_start_39 .. :try_end_bd} :catchall_be

    .line 917
    goto :goto_bf

    .line 916
    :catchall_be
    move-exception p0

    .line 918
    :goto_bf
    monitor-exit v0

    return-void
.end method

.method public static ssLogIcons(Z)V
    .locals 2

    .line 882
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

    .line 883
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 882
    const-string v0, "icons"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 884
    return-void
.end method

.method public static ssLogNaming(I)V
    .locals 2

    .line 877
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

    .line 878
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 877
    const-string v0, "naming"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    return-void
.end method

.method public static ssLogSR(Ljava/lang/String;J)V
    .locals 4

    .line 922
    if-nez p0, :cond_3

    .line 923
    return-void

    .line 926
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

    .line 927
    :try_start_f
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    .line 928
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

    .line 929
    return-void

    .line 931
    :cond_30
    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 932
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

    .line 936
    :cond_60
    goto :goto_62

    .line 935
    :catchall_61
    move-exception p0

    .line 937
    :goto_62
    return-void
.end method

.method public static ssLogSwap(Z)V
    .locals 2

    .line 873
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

    .line 874
    return-void
.end method

.method public static ssLogSwitch(Ljava/lang/String;Z)V
    .locals 2

    .line 850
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

    .line 851
    return-void
.end method

.method public static ssLogSwitchInt(Ljava/lang/String;I)V
    .locals 2

    .line 854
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

    .line 855
    return-void
.end method

.method public static ssPerfBridgeBegin()V
    .locals 8

    .line 200
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 202
    :cond_5
    :try_start_5
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 203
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

    .line 204
    :cond_21
    aget-wide v1, v0, v1

    long-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    .line 205
    aget-wide v2, v0, v1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_38

    add-int/lit8 v1, v1, 0x2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    aput-wide v2, v0, v1
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_3a

    .line 206
    :cond_38
    goto :goto_40

    .line 203
    :cond_39
    :goto_39
    return-void

    .line 206
    :catchall_3a
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 207
    :goto_40
    return-void
.end method

.method public static ssPerfBridgeEnd()V
    .locals 13

    .line 211
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 212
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

    .line 213
    :cond_1c
    aget-wide v1, v0, v1

    long-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    .line 214
    aget-wide v2, v0, v1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_4b

    add-int/lit8 v2, v1, 0x2

    aget-wide v6, v0, v2

    cmp-long v3, v6, v4

    if-nez v3, :cond_34

    goto :goto_4b

    .line 215
    :cond_34
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    .line 216
    aget-wide v7, v0, v2

    aget-wide v11, v0, v1

    const/4 v6, 0x4

    invoke-static/range {v6 .. v12}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 217
    aget-wide v7, v0, v1

    aget-wide v11, v0, v1

    const/4 v6, 0x5

    invoke-static/range {v6 .. v12}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 218
    aput-wide v4, v0, v2
    :try_end_4a
    .catchall {:try_start_0 .. :try_end_4a} :catchall_4d

    .line 219
    goto :goto_53

    .line 214
    :cond_4b
    :goto_4b
    return-void

    .line 212
    :cond_4c
    :goto_4c
    return-void

    .line 219
    :catchall_4d
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 220
    :goto_53
    return-void
.end method

.method public static ssPerfCallback()J
    .locals 2

    .line 147
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    .line 148
    :cond_7
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->CALLBACKS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 149
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public static ssPerfCallbackEnd(J)V
    .locals 8

    .line 153
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_10

    const/4 v1, 0x6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    move-wide v6, p0

    move-wide v2, p0

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 154
    :cond_10
    return-void
.end method

.method public static ssPerfEnabled(Z)V
    .locals 0

    .line 144
    sput-boolean p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    return-void
.end method

.method public static ssPerfStateNotify(I)V
    .locals 13

    .line 243
    :try_start_0
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-eqz v0, :cond_30

    if-ltz p0, :cond_30

    const/4 v0, 0x1

    if-le p0, v0, :cond_a

    goto :goto_30

    .line 244
    :cond_a
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_STATE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 245
    if-eqz v0, :cond_2f

    add-int/lit8 v1, p0, 0x2

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2f

    .line 246
    add-int/lit8 v6, p0, 0x9

    aget-wide v7, v0, v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    aget-wide v11, v0, p0

    invoke-static/range {v6 .. v12}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 247
    aput-wide v4, v0, p0

    aput-wide v4, v0, v1
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_31

    .line 249
    :cond_2f
    goto :goto_37

    .line 243
    :cond_30
    :goto_30
    return-void

    .line 249
    :catchall_31
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 250
    :goto_37
    return-void
.end method

.method public static ssPerfWorker(JJ)J
    .locals 19

    .line 159
    const-wide/16 v1, 0x0

    :try_start_2
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 160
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

    .line 161
    :cond_1c
    if-nez v0, :cond_27

    const/16 v0, 0x11

    new-array v0, v0, [J

    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v3, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 162
    :cond_27
    aget-wide v5, v0, v4

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    .line 163
    const-wide/16 v7, 0x4

    cmp-long v3, v5, v7

    if-lez v3, :cond_3a

    .line 164
    aput-wide v5, v0, v4

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-wide v5

    .line 166
    :cond_3a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 167
    long-to-int v3, v5

    add-int/lit8 v3, v3, -0x1

    mul-int/lit8 v3, v3, 0x4

    add-int/lit8 v3, v3, 0x1

    .line 168
    sget-boolean v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfEnabled:Z

    if-eqz v7, :cond_4c

    move-wide/from16 v7, p0

    goto :goto_4d

    :cond_4c
    move-wide v7, v1

    :goto_4d
    aput-wide v7, v0, v3

    .line 169
    add-int/lit8 v7, v3, 0x1

    aput-wide v10, v0, v7

    add-int/lit8 v7, v3, 0x2

    aput-wide v1, v0, v7

    .line 170
    aput-wide v5, v0, v4

    .line 171
    aget-wide v3, v0, v3

    cmp-long v0, v3, v1

    if-eqz v0, :cond_76

    .line 172
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKERS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 173
    const/4 v12, 0x1

    move-wide/from16 v17, p0

    move-wide/from16 v13, p0

    move-wide/from16 v15, p2

    invoke-static/range {v12 .. v18}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 174
    const/4 v7, 0x2

    move-wide/from16 v12, p0

    move-wide/from16 v8, p2

    invoke-static/range {v7 .. v13}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_76
    .catchall {:try_start_2 .. :try_end_76} :catchall_78

    .line 176
    :cond_76
    return-wide v5

    .line 160
    :cond_77
    :goto_77
    return-wide v1

    .line 177
    :catchall_78
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 178
    return-wide v1
.end method

.method public static ssPerfWorkerEnd(JZ)V
    .locals 12

    .line 183
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_WORKER:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 184
    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-nez v3, :cond_f

    return-void

    .line 185
    :cond_f
    if-eqz v0, :cond_4d

    const/4 v3, 0x0

    aget-wide v4, v0, v3

    cmp-long v4, v4, p0

    if-eqz v4, :cond_19

    goto :goto_4d

    .line 186
    :cond_19
    const-wide/16 v4, 0x4

    cmp-long v4, p0, v4

    if-gtz v4, :cond_47

    .line 187
    long-to-int v4, p0

    add-int/lit8 v4, v4, -0x1

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x1

    .line 188
    aget-wide v5, v0, v4

    cmp-long v5, v5, v1

    if-eqz v5, :cond_41

    .line 189
    if-eqz p2, :cond_33

    sget-object p2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->WORKER_RETURNS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 190
    :cond_33
    add-int/lit8 p2, v4, 0x1

    aget-wide v6, v0, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    aget-wide v10, v0, v4

    const/4 v5, 0x3

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 192
    :cond_41
    aput-wide v1, v0, v4

    add-int/lit8 v4, v4, 0x2

    aput-wide v1, v0, v4

    .line 195
    :cond_47
    const-wide/16 v1, 0x1

    sub-long/2addr p0, v1

    aput-wide p0, v0, v3

    .line 196
    goto :goto_59

    .line 185
    :cond_4d
    :goto_4d
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_52
    .catchall {:try_start_0 .. :try_end_52} :catchall_53

    return-void

    .line 196
    :catchall_53
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 197
    :goto_59
    return-void
.end method

.method public static declared-synchronized ssState(Ljava/lang/String;I)V
    .locals 9

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 586
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfState(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_c0

    .line 590
    :try_start_6
    const-string v1, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 591
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "pilot_raw"

    goto :goto_39

    .line 592
    :cond_13
    const-string v1, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 593
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "pilot_normalized"

    goto :goto_39

    .line 594
    :cond_20
    const-string v1, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 595
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "nnp_raw"

    goto :goto_39

    .line 596
    :cond_2d
    const-string v1, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bb

    .line 597
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "nnp_normalized"

    .line 601
    :goto_39
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 602
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    if-eqz v5, :cond_54

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, p1, :cond_54

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    .line 603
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

    .line 604
    :goto_55
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    .line 605
    iput-object p0, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    .line 606
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->observedAtMs:J

    .line 607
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

    .line 608
    :cond_72
    :try_start_72
    iput-wide v3, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->loggedAtNs:J

    .line 609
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

    .line 611
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 609
    invoke-static {v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ba
    .catchall {:try_start_72 .. :try_end_ba} :catchall_bd

    .line 613
    goto :goto_be

    .line 599
    :cond_bb
    monitor-exit v0

    return-void

    .line 612
    :catchall_bd
    move-exception p0

    .line 614
    :goto_be
    monitor-exit v0

    return-void

    .line 585
    :catchall_c0
    move-exception p0

    :try_start_c1
    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_c0

    throw p0
.end method

.method public static declared-synchronized ssTick(Ljava/lang/String;)Z
    .locals 7

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 578
    :try_start_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 579
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 580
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

    .line 581
    :cond_21
    :try_start_21
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_2d

    .line 582
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 577
    :catchall_2d
    move-exception p0

    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method private static ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V
    .locals 27

    .line 637
    const-string v1, "lock_contention"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    .line 638
    nop

    .line 639
    nop

    .line 640
    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerAttempts:J

    const-wide/16 v9, 0x1

    add-long/2addr v5, v9

    sput-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writerAttempts:J

    .line 641
    const-string v2, "directory_create"

    .line 645
    const/16 v5, 0xd

    :try_start_13
    new-instance v0, Ljava/io/File;

    const-string v6, "/storage/emulated/0/Download/zq-log/Mutwindown"

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 646
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v6

    const/4 v11, 0x0

    if-nez v6, :cond_3e

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-nez v6, :cond_3e

    .line 647
    invoke-static {v2, v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2e
    .catchall {:try_start_13 .. :try_end_2e} :catchall_49a

    .line 776
    move v2, v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    .line 777
    move-wide/from16 v7, p6

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 778
    const/16 v2, 0xc

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 648
    return-void

    .line 650
    :cond_3e
    :try_start_3e
    const-string v2, "lock_path_check"

    .line 651
    new-instance v12, Ljava/io/File;

    const-string v6, ".mutwindown.lock"

    invoke-direct {v12, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 652
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_480

    .line 653
    invoke-virtual {v12}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v12}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_47d

    .line 654
    invoke-virtual {v12}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_71

    move-object/from16 p8, v1

    goto/16 :goto_482

    .line 658
    :cond_71
    const-string v13, "lock_open"
    :try_end_73
    .catchall {:try_start_3e .. :try_end_73} :catchall_49a

    .line 659
    :try_start_73
    new-instance v14, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v14, v12, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_477

    .line 660
    move v2, v5

    :try_start_7b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    move-wide/from16 v7, p6

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_84
    .catchall {:try_start_7b .. :try_end_84} :catchall_465

    move v5, v2

    .line 661
    :try_start_85
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6
    :try_end_89
    .catchall {:try_start_85 .. :try_end_89} :catchall_461

    .line 662
    const/16 v5, 0xe

    :try_start_8b
    const-string v2, "lock_acquire"
    :try_end_8d
    .catchall {:try_start_8b .. :try_end_8d} :catchall_459

    .line 663
    :try_start_8d
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v8
    :try_end_95
    .catchall {:try_start_8d .. :try_end_95} :catchall_451

    .line 664
    if-nez v8, :cond_c9

    .line 665
    :try_start_97
    invoke-static {v1, v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_c1

    .line 767
    if-eqz v8, :cond_a7

    :try_start_9c
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_a0

    goto :goto_a7

    .line 659
    :catchall_a0
    move-exception v0

    move-object/from16 p8, v1

    move-object v13, v2

    move-object v1, v14

    goto/16 :goto_45f

    .line 769
    :cond_a7
    :goto_a7
    :try_start_a7
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->close()V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_bc

    .line 776
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    .line 777
    move-wide/from16 v10, p6

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 778
    move-wide v5, v8

    const/16 v2, 0xc

    move-wide/from16 v7, p6

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 666
    return-void

    .line 772
    :catchall_bc
    move-exception v0

    move-object/from16 p8, v1

    goto/16 :goto_49e

    .line 663
    :catchall_c1
    move-exception v0

    move-object/from16 p8, v1

    move-object v10, v2

    move-wide v12, v6

    move-object v1, v14

    goto/16 :goto_440

    .line 668
    :cond_c9
    :try_start_c9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v15
    :try_end_cd
    .catchall {:try_start_c9 .. :try_end_cd} :catchall_438

    move-object v13, v12

    move v12, v5

    move-object v5, v13

    move-wide/from16 v17, v6

    move-object v6, v14

    move-wide/from16 v13, v17

    move-wide/from16 v17, p6

    :try_start_d7
    invoke-static/range {v12 .. v18}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_430

    move-wide v14, v13

    .line 669
    :try_start_db
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v13
    :try_end_df
    .catchall {:try_start_db .. :try_end_df} :catchall_42b

    .line 670
    :try_start_df
    const-string v2, "log_path_check"

    .line 671
    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 672
    const-string v2, "log_prepare"

    .line 673
    const-string v5, "# Mutwindown rolling log v1 | rotation=3 files | max_bytes=10000000 | line=timestamp | tag | params | output\n"

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 674
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v15, "yyyy-MM-dd HH:mm:ss.SSS"

    move-wide/from16 p4, v9

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v7, v15, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;
    :try_end_fb
    .catchall {:try_start_df .. :try_end_fb} :catchall_421

    move-wide/from16 p8, v13

    move-wide/from16 v12, p2

    :try_start_ff
    invoke-direct {v9, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 675
    array-length v9, v5

    int-to-long v9, v9

    const-wide/32 v19, 0x989680

    sub-long v9, v19, v9

    const-wide/32 v12, 0x8000

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    .line 678
    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    sget-wide v14, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogReportedFailures:J
    :try_end_119
    .catchall {:try_start_ff .. :try_end_119} :catchall_41d

    cmp-long v10, v12, v14

    const-string v21, ""

    if-eqz v10, :cond_15e

    .line 681
    :try_start_11f
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " [ssLog_recovered failures="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " lock_contentions="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " last="

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, "]"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10
    :try_end_152
    .catchall {:try_start_11f .. :try_end_152} :catchall_153

    goto :goto_160

    .line 663
    :catchall_153
    move-exception v0

    move-wide/from16 v12, p8

    move-object/from16 p8, v1

    move-object v10, v2

    move-object v1, v6

    const/16 v5, 0xf

    goto/16 :goto_440

    .line 681
    :cond_15e
    move-object/from16 v10, v21

    :goto_160
    :try_start_160
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    .line 682
    array-length v12, v10

    sub-int/2addr v9, v12

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    invoke-static {v7, v12, v13, v9}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->boundedLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v7

    .line 683
    array-length v9, v10
    :try_end_171
    .catchall {:try_start_160 .. :try_end_171} :catchall_41d

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v9, :cond_18b

    .line 685
    :try_start_175
    array-length v9, v7

    array-length v14, v10

    add-int/2addr v9, v14

    new-array v14, v9, [B

    .line 686
    array-length v15, v7

    sub-int/2addr v15, v13

    invoke-static {v7, v12, v14, v12, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 687
    array-length v7, v7

    sub-int/2addr v7, v13

    array-length v15, v10

    invoke-static {v10, v12, v14, v7, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 688
    sub-int/2addr v9, v13

    const/16 v7, 0xa

    aput-byte v7, v14, v9
    :try_end_18a
    .catchall {:try_start_175 .. :try_end_18a} :catchall_153

    .line 689
    move-object v7, v14

    .line 691
    :cond_18b
    :try_start_18b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v15
    :try_end_18f
    .catchall {:try_start_18b .. :try_end_18f} :catchall_41d

    move-wide/from16 v17, p6

    move v9, v12

    move v10, v13

    const/16 v12, 0xf

    move-wide/from16 v13, p8

    :try_start_197
    invoke-static/range {v12 .. v18}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 692
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12
    :try_end_19e
    .catchall {:try_start_197 .. :try_end_19e} :catchall_418

    .line 693
    move-object v14, v11

    :try_start_19f
    const-string v2, "log_rotate"
    :try_end_1a1
    .catchall {:try_start_19f .. :try_end_1a1} :catchall_40f

    .line 694
    :try_start_1a1
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v15

    .line 695
    if-eqz v15, :cond_3f1

    .line 696
    nop

    .line 697
    nop

    .line 698
    array-length v9, v15
    :try_end_1aa
    .catchall {:try_start_1a1 .. :try_end_1aa} :catchall_402

    const-wide/16 v22, 0x0

    move-wide/from16 v16, v22

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_1b0
    if-ge v11, v9, :cond_1dc

    :try_start_1b2
    aget-object v14, v15, v11

    .line 699
    invoke-static {v0, v14}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v24

    if-nez v24, :cond_1bb

    goto :goto_1cf

    .line 700
    :cond_1bb
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v24

    .line 701
    cmp-long v26, v24, v19

    if-lez v26, :cond_1c7

    .line 702
    invoke-static {v0, v14}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    goto :goto_1cf

    .line 704
    :cond_1c7
    add-int/lit8 v26, v10, 0x1

    aput-object v14, v15, v10
    :try_end_1cb
    .catchall {:try_start_1b2 .. :try_end_1cb} :catchall_1d3

    .line 705
    add-long v16, v16, v24

    move/from16 v10, v26

    .line 698
    :goto_1cf
    add-int/lit8 v11, v11, 0x1

    const/4 v14, 0x0

    goto :goto_1b0

    .line 663
    :catchall_1d3
    move-exception v0

    move-object/from16 p8, v1

    move-object v10, v2

    move-object v1, v6

    const/16 v5, 0x10

    goto/16 :goto_440

    .line 709
    :cond_1dc
    const/4 v9, 0x0

    :goto_1dd
    if-ge v9, v10, :cond_214

    .line 710
    nop

    .line 711
    add-int/lit8 v11, v9, 0x1

    move/from16 v24, v9

    move v14, v11

    :goto_1e5
    if-ge v14, v10, :cond_202

    .line 712
    move-object/from16 p8, v1

    :try_start_1e9
    aget-object v1, v15, v14
    :try_end_1eb
    .catchall {:try_start_1e9 .. :try_end_1eb} :catchall_1fe

    move-object/from16 p3, v2

    :try_start_1ed
    aget-object v2, v15, v24

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->compareVolumes(Ljava/io/File;Ljava/io/File;)I

    move-result v1

    if-gez v1, :cond_1f7

    move/from16 v24, v14

    .line 711
    :cond_1f7
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p3

    move-object/from16 v1, p8

    goto :goto_1e5

    .line 663
    :catchall_1fe
    move-exception v0

    move-object/from16 p3, v2

    goto :goto_230

    .line 714
    :cond_202
    move-object/from16 p8, v1

    move-object/from16 p3, v2

    aget-object v1, v15, v9

    .line 715
    aget-object v2, v15, v24

    aput-object v2, v15, v9

    .line 716
    aput-object v1, v15, v24

    .line 709
    move-object/from16 v2, p3

    move-object/from16 v1, p8

    move v9, v11

    goto :goto_1dd

    .line 718
    :cond_214
    move-object/from16 p8, v1

    move-object/from16 p3, v2

    const/4 v1, 0x0

    .line 719
    :goto_219
    sub-int v2, v10, v1

    const/4 v9, 0x3

    if-le v2, v9, :cond_238

    .line 720
    aget-object v2, v15, v1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v24

    sub-long v16, v16, v24

    .line 721
    add-int/lit8 v2, v1, 0x1

    aget-object v1, v15, v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    move v1, v2

    goto :goto_219

    .line 663
    :catchall_22f
    move-exception v0

    :goto_230
    move-object/from16 v10, p3

    move-object v2, v0

    move-object v1, v6

    const/16 v5, 0x10

    goto/16 :goto_441

    .line 723
    :cond_238
    nop

    .line 724
    nop

    .line 725
    add-int/lit8 v2, v10, -0x1

    :goto_23c
    if-lt v2, v1, :cond_269

    .line 726
    aget-object v11, v15, v2

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v24

    .line 727
    array-length v11, v7

    move/from16 p10, v10

    int-to-long v9, v11

    add-long v9, v24, v9

    cmp-long v11, v24, v22

    if-nez v11, :cond_254

    array-length v11, v5

    move/from16 p11, v1

    move v14, v2

    int-to-long v1, v11

    goto :goto_259

    :cond_254
    move/from16 p11, v1

    move v14, v2

    move-wide/from16 v1, v22

    :goto_259
    add-long/2addr v9, v1

    cmp-long v1, v9, v19

    if-gtz v1, :cond_261

    .line 728
    aget-object v11, v15, v14

    .line 729
    goto :goto_26e

    .line 725
    :cond_261
    add-int/lit8 v2, v14, -0x1

    move/from16 v10, p10

    move/from16 v1, p11

    const/4 v9, 0x3

    goto :goto_23c

    :cond_269
    move/from16 p11, v1

    move/from16 p10, v10

    const/4 v11, 0x0

    .line 732
    :goto_26e
    move/from16 v1, p11

    if-nez v11, :cond_319

    .line 734
    :goto_272
    sub-int v10, p10, v1

    const/4 v2, 0x3

    if-lt v10, v2, :cond_288

    .line 735
    aget-object v9, v15, v1

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v9

    sub-long v16, v16, v9

    .line 736
    add-int/lit8 v9, v1, 0x1

    aget-object v1, v15, v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    move v1, v9

    goto :goto_272

    .line 738
    :cond_288
    const/4 v2, 0x0

    .line 740
    :goto_289
    new-instance v9, Ljava/text/SimpleDateFormat;

    const-string v10, "yyyyMMdd-HHmm"

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v9, v10, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v10, Ljava/util/Date;

    invoke-direct {v10}, Ljava/util/Date;-><init>()V

    invoke-virtual {v9, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    .line 741
    if-nez v2, :cond_2a0

    move-object/from16 v10, v21

    goto :goto_2c3

    :cond_2a0
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v14, "%02d"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    invoke-static {v11, v14, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 742
    :goto_2c3
    new-instance v11, Ljava/io/File;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "mutwindown-"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".log"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v11, v0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 743
    invoke-static {v0, v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 744
    invoke-virtual {v11}, Ljava/io/File;->createNewFile()Z

    move-result v9

    if-eqz v9, :cond_2f9

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    add-long v9, v9, p4

    sput-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    const/4 v9, 0x1

    move-object v2, v11

    move-wide/from16 v19, v16

    goto :goto_31d

    .line 745
    :cond_2f9
    add-int/lit8 v2, v2, 0x1

    const/16 v9, 0x20

    if-ge v2, v9, :cond_300

    .line 747
    goto :goto_289

    .line 746
    :cond_300
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "create_conflict_limit conflicts="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_319
    .catchall {:try_start_1ed .. :try_end_319} :catchall_22f

    .line 732
    :cond_319
    const/4 v9, 0x0

    move-object v2, v11

    move-wide/from16 v19, v16

    .line 749
    :goto_31d
    :try_start_31d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v14
    :try_end_321
    .catchall {:try_start_31d .. :try_end_321} :catchall_3ef

    move-wide/from16 v16, p6

    const/16 v11, 0x10

    :try_start_325
    invoke-static/range {v11 .. v17}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 750
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12
    :try_end_32c
    .catchall {:try_start_325 .. :try_end_32c} :catchall_3ec

    .line 751
    :try_start_32c
    const-string v10, "log_write"
    :try_end_32e
    .catchall {:try_start_32c .. :try_end_32e} :catchall_3e7

    .line 752
    :try_start_32e
    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 753
    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_3d5

    .line 754
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v0, v14, v22

    if-nez v0, :cond_341

    const/4 v0, 0x1

    goto :goto_342

    :cond_341
    const/4 v0, 0x0

    .line 755
    :goto_342
    new-instance v14, Ljava/io/FileOutputStream;

    const/4 v15, 0x1

    invoke-direct {v14, v2, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_348
    .catchall {:try_start_32e .. :try_end_348} :catchall_3e2

    .line 756
    if-eqz v0, :cond_355

    :try_start_34a
    invoke-virtual {v14, v5}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_34d
    .catchall {:try_start_34a .. :try_end_34d} :catchall_34e

    goto :goto_355

    .line 755
    :catchall_34e
    move-exception v0

    move-object v2, v0

    move-object v1, v6

    const/16 v11, 0x11

    goto/16 :goto_3cc

    .line 757
    :cond_355
    :goto_355
    :try_start_355
    invoke-virtual {v14, v7}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_358
    .catchall {:try_start_355 .. :try_end_358} :catchall_3c7

    .line 758
    :try_start_358
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V

    .line 759
    array-length v2, v7
    :try_end_35c
    .catchall {:try_start_358 .. :try_end_35c} :catchall_3e2

    if-eqz v0, :cond_367

    :try_start_35e
    array-length v0, v5
    :try_end_35f
    .catchall {:try_start_35e .. :try_end_35f} :catchall_360

    goto :goto_368

    .line 663
    :catchall_360
    move-exception v0

    move-object v2, v0

    move-object v1, v6

    const/16 v5, 0x11

    goto/16 :goto_441

    .line 759
    :cond_367
    const/4 v0, 0x0

    :goto_368
    add-int/2addr v2, v0

    move-wide/from16 p1, v12

    int-to-long v11, v2

    .line 760
    :try_start_36c
    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceAppendBytes:J

    add-long/2addr v13, v11

    sput-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceAppendBytes:J

    .line 761
    sub-int v0, p10, v1

    if-eqz v9, :cond_376

    goto :goto_377

    :cond_376
    const/4 v15, 0x0

    :goto_377
    add-int/2addr v0, v15

    int-to-long v0, v0

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskFiles:J

    .line 762
    add-long v19, v19, v11

    sput-wide v19, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskBytes:J

    .line 763
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    .line 764
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v14
    :try_end_389
    .catchall {:try_start_36c .. :try_end_389} :catchall_3c3

    move-wide/from16 v12, p1

    move-wide/from16 v16, p6

    const/16 v11, 0x11

    :try_start_38f
    invoke-static/range {v11 .. v17}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V
    :try_end_392
    .catchall {:try_start_38f .. :try_end_392} :catchall_3c0

    .line 765
    move-object v1, v6

    :try_start_393
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6
    :try_end_397
    .catchall {:try_start_393 .. :try_end_397} :catchall_3e0

    .line 766
    const/16 v5, 0x12

    :try_start_399
    const-string v2, "lock_release"
    :try_end_39b
    .catchall {:try_start_399 .. :try_end_39b} :catchall_3bb

    .line 767
    if-eqz v8, :cond_3a0

    :try_start_39d
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V

    .line 768
    :cond_3a0
    const-string v2, "lock_close"
    :try_end_3a2
    .catchall {:try_start_39d .. :try_end_3a2} :catchall_3b8

    .line 769
    :try_start_3a2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 770
    cmp-long v0, p6, v22

    if-eqz v0, :cond_3af

    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writtenRecords:J

    add-long v0, v0, p4

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writtenRecords:J

    .line 771
    :cond_3af
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogReportedFailures:J
    :try_end_3b3
    .catchall {:try_start_3a2 .. :try_end_3b3} :catchall_3b5

    goto/16 :goto_4a9

    .line 772
    :catchall_3b5
    move-exception v0

    goto/16 :goto_49e

    .line 659
    :catchall_3b8
    move-exception v0

    goto/16 :goto_457

    .line 663
    :catchall_3bb
    move-exception v0

    move-object v2, v0

    move-wide v12, v6

    goto/16 :goto_441

    :catchall_3c0
    move-exception v0

    move-object v1, v6

    goto :goto_40c

    :catchall_3c3
    move-exception v0

    move-wide/from16 v12, p1

    goto :goto_3e3

    .line 755
    :catchall_3c7
    move-exception v0

    move-object v1, v6

    const/16 v11, 0x11

    move-object v2, v0

    :goto_3cc
    :try_start_3cc
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_3cf
    .catchall {:try_start_3cc .. :try_end_3cf} :catchall_3d0

    goto :goto_3d4

    :catchall_3d0
    move-exception v0

    :try_start_3d1
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3d4
    throw v2

    .line 753
    :cond_3d5
    move-object v1, v6

    const/16 v11, 0x11

    new-instance v0, Ljava/io/IOException;

    const-string v2, "unmanaged_append_rejected"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3e0
    .catchall {:try_start_3d1 .. :try_end_3e0} :catchall_3e0

    .line 663
    :catchall_3e0
    move-exception v0

    goto :goto_40c

    :catchall_3e2
    move-exception v0

    :goto_3e3
    move-object v1, v6

    const/16 v11, 0x11

    goto :goto_40c

    :catchall_3e7
    move-exception v0

    move-object v1, v6

    const/16 v11, 0x11

    goto :goto_40a

    :catchall_3ec
    move-exception v0

    move-object v1, v6

    goto :goto_40a

    :catchall_3ef
    move-exception v0

    goto :goto_407

    .line 695
    :cond_3f1
    move-object/from16 p8, v1

    move-object/from16 p3, v2

    move-object v1, v6

    const/16 v11, 0x10

    :try_start_3f8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "list_failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_400
    .catchall {:try_start_3f8 .. :try_end_400} :catchall_400

    .line 663
    :catchall_400
    move-exception v0

    goto :goto_40a

    :catchall_402
    move-exception v0

    move-object/from16 p8, v1

    move-object/from16 p3, v2

    :goto_407
    move-object v1, v6

    const/16 v11, 0x10

    :goto_40a
    move-object/from16 v10, p3

    :goto_40c
    move-object v2, v0

    move v5, v11

    goto :goto_441

    :catchall_40f
    move-exception v0

    move-object/from16 p8, v1

    move-object v1, v6

    const/16 v11, 0x10

    move-object v10, v2

    move v5, v11

    goto :goto_440

    :catchall_418
    move-exception v0

    move-object/from16 p8, v1

    move-object v1, v6

    goto :goto_427

    :catchall_41d
    move-exception v0

    move-wide/from16 v13, p8

    goto :goto_422

    :catchall_421
    move-exception v0

    :goto_422
    move-object/from16 p8, v1

    move-object v1, v6

    const/16 v12, 0xf

    :goto_427
    move-object v10, v2

    move v5, v12

    move-wide v12, v13

    goto :goto_440

    :catchall_42b
    move-exception v0

    move-object/from16 p8, v1

    move-object v1, v6

    goto :goto_435

    :catchall_430
    move-exception v0

    move-object/from16 p8, v1

    move-object v1, v6

    move-wide v14, v13

    :goto_435
    move-object v10, v2

    move v5, v12

    goto :goto_43f

    :catchall_438
    move-exception v0

    move-object/from16 p8, v1

    move v12, v5

    move-object v1, v14

    move-wide v14, v6

    move-object v10, v2

    :goto_43f
    move-wide v12, v14

    :goto_440
    move-object v2, v0

    :goto_441
    if-eqz v8, :cond_44b

    :try_start_443
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V
    :try_end_446
    .catchall {:try_start_443 .. :try_end_446} :catchall_447

    goto :goto_44b

    :catchall_447
    move-exception v0

    :try_start_448
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44b
    :goto_44b
    throw v2
    :try_end_44c
    .catchall {:try_start_448 .. :try_end_44c} :catchall_44c

    .line 659
    :catchall_44c
    move-exception v0

    move-object v2, v0

    move-wide v6, v12

    move-object v13, v10

    goto :goto_46c

    :catchall_451
    move-exception v0

    move-object/from16 p8, v1

    move v12, v5

    move-object v1, v14

    move-wide v14, v6

    :goto_457
    move-object v13, v2

    goto :goto_45f

    :catchall_459
    move-exception v0

    move-object/from16 p8, v1

    move v12, v5

    move-object v1, v14

    move-wide v14, v6

    :goto_45f
    move-object v2, v0

    goto :goto_46c

    :catchall_461
    move-exception v0

    move-object/from16 p8, v1

    goto :goto_469

    :catchall_465
    move-exception v0

    move-object/from16 p8, v1

    move v5, v2

    :goto_469
    move-object v1, v14

    move-object v2, v0

    move-wide v6, v3

    :goto_46c
    :try_start_46c
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_46f
    .catchall {:try_start_46c .. :try_end_46f} :catchall_470

    goto :goto_474

    :catchall_470
    move-exception v0

    :try_start_471
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_474
    throw v2
    :try_end_475
    .catchall {:try_start_471 .. :try_end_475} :catchall_475

    .line 772
    :catchall_475
    move-exception v0

    goto :goto_47b

    :catchall_477
    move-exception v0

    move-object/from16 p8, v1

    move-wide v6, v3

    :goto_47b
    move-object v2, v13

    goto :goto_49e

    .line 653
    :cond_47d
    move-object/from16 p8, v1

    goto :goto_482

    .line 652
    :cond_480
    move-object/from16 p8, v1

    .line 655
    :goto_482
    :try_start_482
    const-string v0, "lock_path_redirect"

    const/4 v14, 0x0

    invoke-static {v0, v14}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_488
    .catchall {:try_start_482 .. :try_end_488} :catchall_498

    .line 776
    move v2, v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    .line 777
    move-wide/from16 v7, p6

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 778
    const/16 v2, 0xc

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 656
    return-void

    .line 772
    :catchall_498
    move-exception v0

    goto :goto_49d

    :catchall_49a
    move-exception v0

    move-object/from16 p8, v1

    :goto_49d
    move-wide v6, v3

    .line 773
    :goto_49e
    :try_start_49e
    instance-of v1, v0, Ljava/nio/channels/OverlappingFileLockException;

    if-eqz v1, :cond_4a5

    .line 774
    move-object/from16 v1, p8

    goto :goto_4a6

    :cond_4a5
    move-object v1, v2

    .line 773
    :goto_4a6
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4a9
    .catchall {:try_start_49e .. :try_end_4a9} :catchall_4bc

    .line 776
    :goto_4a9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    .line 777
    move-wide/from16 v10, p6

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 778
    move-wide v5, v8

    const/16 v2, 0xc

    move-wide/from16 v7, p6

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 779
    nop

    .line 780
    return-void

    .line 776
    :catchall_4bc
    move-exception v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    .line 777
    move-wide/from16 v10, p6

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 778
    move-wide v5, v8

    const/16 v2, 0xc

    move-wide/from16 v7, p6

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 779
    throw v0
.end method

.method private static writeHealth()V
    .locals 14

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 351
    const-string v1, "schema=rt_perf_v1 revision=V2.0.30 pid="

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

    .line 352
    const-string v2, " writer_kernel_tid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 353
    const-string v2, " writer_java_thread_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 354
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

    .line 355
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

    .line 356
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

    .line 357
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

    .line 358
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

    .line 359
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

    .line 360
    const-string v2, " file_lock_contentions="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 361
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

    .line 362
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

    .line 363
    const-string v2, " slow_dropped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 364
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 366
    :try_start_14d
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

    .line 367
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    const/4 v3, 0x1

    if-nez v2, :cond_173

    const-wide/16 v4, 0x0

    goto :goto_180

    :cond_173
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    sget v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    aget-object v2, v2, v6

    aget-wide v6, v2, v3

    sub-long/2addr v4, v6

    :goto_180
    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    :try_end_183
    .catchall {:try_start_14d .. :try_end_183} :catchall_232

    .line 368
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 370
    const-string v1, " snapshot_atomic=false unit=ns hist=count,sum,max,b0_100us,b100us_1ms,b1_5ms,b5_20ms,b20_100ms,gt100ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    const/4 v1, 0x0

    move v2, v1

    :goto_18f
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_NAMES:[Ljava/lang/String;

    array-length v4, v4

    const/16 v5, 0x2c

    if-ge v2, v4, :cond_1c5

    .line 372
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x3d

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 373
    move v4, v1

    :goto_1aa
    const/16 v6, 0x9

    if-ge v4, v6, :cond_1c2

    .line 374
    if-eqz v4, :cond_1b3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 375
    :cond_1b3
    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PERF:Ljava/util/concurrent/atomic/AtomicLongArray;

    mul-int/lit8 v7, v2, 0x9

    add-int/2addr v7, v4

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicLongArray;->get(I)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 373
    add-int/lit8 v4, v4, 0x1

    goto :goto_1aa

    .line 371
    :cond_1c2
    add-int/lit8 v2, v2, 0x1

    goto :goto_18f

    .line 379
    :cond_1c5
    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 381
    move v2, v1

    :goto_1cb
    const/16 v4, 0x8

    if-ge v2, v4, :cond_207

    :try_start_1cf
    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    if-lez v4, :cond_207

    .line 382
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    sget v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    aget-object v4, v4, v6

    .line 383
    const-string v6, " slow="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    move v6, v1

    :goto_1df
    const/4 v7, 0x5

    if-ge v6, v7, :cond_1ef

    if-eqz v6, :cond_1e7

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1e7
    aget-wide v7, v4, v6

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1df

    .line 385
    :cond_1ef
    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    add-int/2addr v4, v3

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW:[[J

    array-length v6, v6

    rem-int/2addr v4, v6

    sput v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowHead:I

    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I

    sub-int/2addr v4, v3

    sput v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->slowSize:I
    :try_end_1fd
    .catchall {:try_start_1cf .. :try_end_1fd} :catchall_200

    .line 381
    add-int/lit8 v2, v2, 0x1

    goto :goto_1cb

    .line 387
    :catchall_200
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_207
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SLOW_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 388
    const-string v1, " prepared_boundary=wrapper_creation worker_boundary=wrapper_finally bridge_return_is_ack=false rendered=unknown"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    .line 390
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 391
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    int-to-long v10, v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v12

    .line 390
    const-string v2, "perf_health"

    const-wide/16 v8, 0x0

    invoke-static/range {v2 .. v13}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V

    .line 392
    return-void

    .line 368
    :catchall_232
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method private static writeResourceHealth()V
    .locals 58

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    .line 453
    invoke-static {}, Landroid/os/Debug;->threadCpuTimeNanos()J

    move-result-wide v3

    .line 454
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 455
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 456
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 457
    nop

    .line 458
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

    .line 459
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

    .line 460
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

    .line 462
    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    sub-long v11, v13, v18

    .line 463
    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    move-wide/from16 v24, v3

    sub-long v3, v9, v18

    .line 464
    sget-wide v18, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    sub-long v18, v5, v18

    .line 465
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

    .line 460
    :cond_7d
    move-wide/from16 v24, v3

    move-wide/from16 v26, v13

    .line 467
    const-wide/16 v3, -0x1

    const-wide/16 v11, -0x1

    const-wide/16 v13, -0x1

    const-wide/16 v18, -0x1

    :goto_89
    sput-wide v26, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousCpuMs:J

    sput-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousUptimeMs:J

    sput-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePreviousElapsedMs:J

    .line 468
    nop

    .line 470
    const/16 v28, 0x1

    :try_start_92
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 471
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

    .line 472
    sub-long v35, v29, v31

    .line 473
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

    .line 474
    nop

    .line 476
    const/16 v29, 0x2

    :try_start_c5
    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v30
    :try_end_c9
    .catchall {:try_start_c5 .. :try_end_c9} :catchall_d8

    .line 477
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

    .line 478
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

    .line 479
    nop

    .line 480
    nop

    .line 481
    move/from16 v30, v15

    const/4 v15, 0x3

    :try_start_f0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceReadStatus()I

    move-result v0
    :try_end_f4
    .catchall {:try_start_f0 .. :try_end_f4} :catchall_fa

    .line 482
    move-wide/from16 v31, v13

    move/from16 v14, v28

    :goto_f8
    move v13, v0

    goto :goto_110

    :catchall_fa
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    move-wide/from16 v31, v13

    const-wide/16 v13, -0x1

    invoke-static {v0, v13, v14}, Ljava/util/Arrays;->fill([JJ)V

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v13, v0, v15

    add-long v13, v13, v16

    aput-wide v13, v0, v15

    const/4 v0, -0x1

    move/from16 v14, v30

    goto :goto_f8

    .line 483
    :goto_110
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_KEYS:[Ljava/lang/String;

    array-length v15, v0

    move/from16 v34, v13

    new-array v13, v15, [J

    .line 484
    move-wide/from16 v35, v3

    const-wide/16 v3, -0x1

    invoke-static {v13, v3, v4}, Ljava/util/Arrays;->fill([JJ)V

    .line 485
    nop

    .line 487
    const/16 v22, 0x4

    :try_start_121
    invoke-static {}, Landroid/os/Debug;->getRuntimeStats()Ljava/util/Map;

    move-result-object v0
    :try_end_125
    .catchall {:try_start_121 .. :try_end_125} :catchall_15b

    .line 488
    if-eqz v0, :cond_14b

    .line 489
    nop

    .line 490
    move/from16 v4, v28

    move/from16 v3, v30

    :goto_12c
    if-ge v3, v15, :cond_14d

    .line 491
    :try_start_12e
    sget-object v23, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_KEYS:[Ljava/lang/String;

    move/from16 v51, v3

    aget-object v3, v23, v51

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNumber(Ljava/lang/String;)J

    move-result-wide v52

    aput-wide v52, v13, v51

    .line 492
    aget-wide v52, v13, v51

    cmp-long v3, v52, v20

    if-gez v3, :cond_148

    move/from16 v4, v30

    .line 490
    :cond_148
    add-int/lit8 v3, v51, 0x1

    goto :goto_12c

    .line 488
    :cond_14b
    move/from16 v4, v30

    .line 495
    :cond_14d
    if-nez v4, :cond_15a

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v51, v0, v22

    add-long v51, v51, v16

    aput-wide v51, v0, v22
    :try_end_157
    .catchall {:try_start_12e .. :try_end_157} :catchall_158

    goto :goto_15a

    .line 496
    :catchall_158
    move-exception v0

    goto :goto_15e

    :cond_15a
    :goto_15a
    goto :goto_166

    :catchall_15b
    move-exception v0

    move/from16 v4, v30

    :goto_15e
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v51, v0, v22

    add-long v51, v51, v16

    aput-wide v51, v0, v22

    .line 497
    :goto_166
    sget-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssNextNs:J

    cmp-long v0, v1, v22

    if-ltz v0, :cond_16f

    move/from16 v3, v28

    goto :goto_171

    :cond_16f
    move/from16 v3, v30

    .line 498
    :goto_171
    if-eqz v3, :cond_22d

    .line 499
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v22

    .line 500
    sput-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssAttemptNs:J

    sput-boolean v30, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    .line 502
    :try_start_17b
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 503
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V
    :try_end_183
    .catchall {:try_start_17b .. :try_end_183} :catchall_1ef

    .line 505
    move-object/from16 v51, v13

    :try_start_185
    sget-object v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    array-length v13, v13
    :try_end_188
    .catchall {:try_start_185 .. :try_end_188} :catchall_1eb

    move/from16 v52, v3

    :try_start_18a
    new-array v3, v13, [J
    :try_end_18c
    .catchall {:try_start_18a .. :try_end_18c} :catchall_1e9

    .line 506
    move/from16 v53, v15

    :try_start_18e
    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v15
    :try_end_192
    .catchall {:try_start_18e .. :try_end_192} :catchall_1e5

    move/from16 v54, v14

    int-to-long v14, v15

    :try_start_195
    aput-wide v14, v3, v30

    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateDirty()I

    move-result v14

    int-to-long v14, v14

    aput-wide v14, v3, v28

    .line 507
    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateClean()I

    move-result v14

    int-to-long v14, v14

    aput-wide v14, v3, v29

    .line 508
    aget-wide v14, v3, v30

    cmp-long v14, v14, v20

    if-lez v14, :cond_1d7

    .line 509
    move/from16 v14, v30

    :goto_1ad
    sget-object v15, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_KEYS:[Ljava/lang/String;

    array-length v15, v15

    if-ge v14, v15, :cond_1c7

    .line 510
    add-int/lit8 v15, v14, 0x3

    sget-object v29, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_KEYS:[Ljava/lang/String;

    move/from16 v55, v14

    aget-object v14, v29, v55

    invoke-virtual {v0, v14}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNumber(Ljava/lang/String;)J

    move-result-wide v56

    aput-wide v56, v3, v15

    .line 509
    add-int/lit8 v14, v55, 0x1

    goto :goto_1ad

    .line 511
    :cond_1c7
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J
    :try_end_1c9
    .catchall {:try_start_195 .. :try_end_1c9} :catchall_1e3

    move/from16 v14, v30

    :try_start_1cb
    invoke-static {v3, v14, v0, v14, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 512
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v29

    sput-wide v29, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    .line 513
    sput-boolean v28, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    .line 514
    goto :goto_203

    .line 508
    :cond_1d7
    move/from16 v14, v30

    new-instance v0, Ljava/io/IOException;

    const-string v3, "pss_empty"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1e1
    .catchall {:try_start_1cb .. :try_end_1e1} :catchall_1e1

    .line 514
    :catchall_1e1
    move-exception v0

    goto :goto_1fa

    :catchall_1e3
    move-exception v0

    goto :goto_1f8

    :catchall_1e5
    move-exception v0

    move/from16 v54, v14

    goto :goto_1f8

    :catchall_1e9
    move-exception v0

    goto :goto_1f4

    :catchall_1eb
    move-exception v0

    move/from16 v52, v3

    goto :goto_1f4

    :catchall_1ef
    move-exception v0

    move/from16 v52, v3

    move-object/from16 v51, v13

    :goto_1f4
    move/from16 v54, v14

    move/from16 v53, v15

    :goto_1f8
    move/from16 v14, v30

    :goto_1fa
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    const/4 v3, 0x5

    aget-wide v29, v0, v3

    add-long v29, v29, v16

    aput-wide v29, v0, v3

    .line 515
    :goto_203
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v29

    .line 516
    sub-long v22, v29, v22

    sput-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    .line 517
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    if-eqz v0, :cond_21f

    sget-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    const-wide/32 v55, 0x5f5e100

    cmp-long v0, v22, v55

    if-lez v0, :cond_219

    goto :goto_21f

    .line 518
    :cond_219
    const-wide v22, 0xdf8475800L

    goto :goto_224

    :cond_21f
    :goto_21f
    const-wide v22, 0x1bf08eb000L

    :goto_224
    sput-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    .line 519
    sget-wide v22, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    add-long v29, v29, v22

    sput-wide v29, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssNextNs:J

    goto :goto_237

    .line 498
    :cond_22d
    move/from16 v52, v3

    move-object/from16 v51, v13

    move/from16 v54, v14

    move/from16 v53, v15

    move/from16 v14, v30

    .line 521
    :goto_237
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v22

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v3, 0xc00

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 523
    const-string v3, "schema=rt_resource_v1 scope=process revision=resource-candidate-20261121 pid="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->PID:I

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 524
    const-string v13, " session_ns="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v14, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->SESSION_NS:J

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " seq="

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceSequence:J

    add-long v13, v13, v16

    sput-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceSequence:J

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 525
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

    .line 526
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

    .line 527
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

    .line 528
    const-string v5, " window_uptime_ms="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v35

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, " window_elapsed_ms="

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v9, v31

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 529
    const-string v11, " window_suspend_ms="

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    cmp-long v11, v9, v20

    if-gez v11, :cond_2cd

    const-wide/16 v13, -0x1

    goto :goto_2d5

    :cond_2cd
    sub-long v13, v9, v5

    move-wide/from16 v5, v20

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    :goto_2d5
    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 530
    const-string v5, " cpu_one_core_permille="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v11, v18

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 531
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

    .line 532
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

    .line 533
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

    .line 534
    const-string v5, " native_free_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v5, v49

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " proc_ok="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v5, v54

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 535
    const-string v5, " proc_read_bytes="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v5, v34

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " gc_ok="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 536
    const/4 v3, 0x0

    :goto_35b
    sget-object v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    array-length v4, v4

    const/16 v5, 0x3d

    const/16 v6, 0x20

    if-ge v3, v4, :cond_37e

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_STATUS:[J

    aget-wide v5, v5, v3

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_35b

    .line 537
    :cond_37e
    const/4 v3, 0x0

    :goto_37f
    move/from16 v4, v53

    if-ge v3, v4, :cond_39d

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_GC_NAMES:[Ljava/lang/String;

    aget-object v10, v10, v3

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-wide v10, v51, v3

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    move/from16 v53, v4

    goto :goto_37f

    .line 538
    :cond_39d
    sget-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    const-wide/16 v20, 0x0

    cmp-long v3, v3, v20

    if-eqz v3, :cond_3a8

    move/from16 v3, v28

    goto :goto_3a9

    :cond_3a8
    const/4 v3, 0x0

    .line 539
    :goto_3a9
    const-string v4, " pss_attempted="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v9, v52

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " pss_last_attempt_ok="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-boolean v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssLastOk:Z

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 540
    const-string v9, " pss_valid="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " pss_sample_mono_ns="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_3d6

    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    goto :goto_3d8

    :cond_3d6
    const-wide/16 v13, -0x1

    :goto_3d8
    invoke-virtual {v4, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 541
    const-string v9, " pss_age_ns="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_3e9

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssSuccessNs:J

    sub-long v13, v22, v9

    goto :goto_3eb

    :cond_3e9
    const-wide/16 v13, -0x1

    :goto_3eb
    invoke-virtual {v4, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 542
    const-string v9, " pss_last_attempt_mono_ns="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssAttemptNs:J

    const-wide/16 v20, 0x0

    cmp-long v9, v9, v20

    if-nez v9, :cond_400

    const-wide/16 v13, -0x1

    goto :goto_402

    :cond_400
    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssAttemptNs:J

    :goto_402
    invoke-virtual {v4, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 543
    const-string v9, " pss_last_duration_ns="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssDurationNs:J

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " pss_interval_ns="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourcePssIntervalNs:J

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 544
    const/4 v4, 0x0

    :goto_41e
    sget-object v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    array-length v9, v9

    if-ge v4, v9, :cond_442

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS_NAMES:[Ljava/lang/String;

    aget-object v10, v10, v4

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v3, :cond_43a

    sget-object v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_PSS:[J

    aget-wide v13, v10, v4

    goto :goto_43c

    :cond_43a
    const-wide/16 v13, -0x1

    :goto_43c
    invoke-virtual {v9, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_41e

    .line 545
    :cond_442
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

    .line 546
    const-string v4, " managed_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskBytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " managed_limit_files="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 547
    const-string v4, " managed_volume_limit_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-wide/32 v4, 0x989680

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 548
    const-string v4, " managed_observed_mono_ns="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    const-wide/16 v20, 0x0

    cmp-long v4, v4, v20

    if-nez v4, :cond_48f

    const-wide/16 v13, -0x1

    goto :goto_491

    :cond_48f
    sget-wide v13, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    :goto_491
    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 549
    const-string v4, " managed_age_ns="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    const-wide/16 v20, 0x0

    cmp-long v4, v4, v20

    if-nez v4, :cond_4a6

    const-wide/16 v13, -0x1

    goto :goto_4aa

    :cond_4a6
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceDiskObservedNs:J

    sub-long v13, v22, v4

    :goto_4aa
    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 550
    const-string v4, " rotations="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " errors_cpu_java_native_proc_gc_pss="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    const/4 v15, 0x0

    :goto_4c0
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    array-length v3, v3

    if-ge v15, v3, :cond_4d6

    if-eqz v15, :cond_4cc

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4cc
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->RESOURCE_ERRORS:[J

    aget-wide v3, v3, v15

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v15, 0x1

    goto :goto_4c0

    .line 552
    :cond_4d6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 553
    invoke-static {}, Landroid/os/Debug;->threadCpuTimeNanos()J

    move-result-wide v1

    .line 554
    const-wide/16 v20, 0x0

    cmp-long v5, v24, v20

    if-ltz v5, :cond_4ed

    cmp-long v5, v1, v24

    if-gez v5, :cond_4ea

    goto :goto_4ed

    :cond_4ea
    sub-long v11, v1, v24

    goto :goto_4ef

    :cond_4ed
    :goto_4ed
    const-wide/16 v11, -0x1

    .line 555
    :goto_4ef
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

    .line 556
    const-string v2, " collect_thread_cpu_ns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 557
    const-string v2, " collect_excludes=encode_write snapshot_atomic=false graphics_scope=self_visible graphics_complete=unknown"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    .line 559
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

    .line 560
    return-void
.end method

.method private static writerLoop()V
    .locals 22

    .line 311
    const-wide/16 v3, 0x0

    .line 313
    :goto_2
    nop

    .line 314
    nop

    .line 315
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 317
    :try_start_9
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueSize:I

    const/4 v5, 0x0

    if-eqz v0, :cond_52

    .line 318
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->queueHead:I

    .line 319
    sget-object v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_TAGS:[Ljava/lang/String;

    aget-object v6, v6, v0

    sget-object v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_MESSAGES:[Ljava/lang/String;

    aget-object v7, v7, v0

    .line 320
    sget-object v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_META:[[J

    aget-object v8, v8, v0

    .line 321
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

    .line 322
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

    .line 323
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

    .line 317
    :cond_52
    move-object v6, v5

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    .line 325
    :goto_5d
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 326
    move-wide v14, v11

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12

    .line 327
    if-eqz v5, :cond_7a

    .line 328
    move-wide v10, v9

    const/16 v9, 0xb

    invoke-static/range {v9 .. v15}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->perfRecord(IJJJ)V

    .line 329
    move-wide v0, v12

    move-wide v9, v10

    move-wide v11, v14

    move-wide/from16 v13, v16

    move-wide/from16 v15, v18

    invoke-static/range {v5 .. v16}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssWrite(Ljava/lang/String;Ljava/lang/String;JJJJJ)V

    goto :goto_7b

    .line 327
    :cond_7a
    move-wide v0, v12

    .line 331
    :goto_7b
    cmp-long v2, v0, v3

    if-ltz v2, :cond_89

    .line 332
    const-wide v2, 0x12a05f200L

    add-long v3, v0, v2

    .line 333
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writeHealth()V

    .line 335
    :cond_89
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    .line 336
    sget-wide v6, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    cmp-long v2, v0, v6

    if-ltz v2, :cond_bd

    .line 337
    const-wide v6, 0x6fc23ac00L

    add-long/2addr v0, v6

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    .line 338
    :try_start_9b
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->writeResourceHealth()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_a6

    .line 340
    :goto_9e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    add-long/2addr v0, v6

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    goto :goto_bd

    .line 339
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

    .line 340
    :catchall_b4
    move-exception v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    add-long/2addr v1, v6

    sput-wide v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->resourceNextNs:J

    throw v0

    .line 342
    :cond_bd
    :goto_bd
    if-nez v5, :cond_c8

    .line 343
    const-wide/32 v0, 0x5f5e100

    invoke-static {v0, v1}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V

    .line 344
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 346
    :cond_c8
    goto/16 :goto_2

    .line 325
    :catchall_ca
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->QUEUE_LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method
