.class public final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;
    }
.end annotation


# static fields
.field public static final AVAILABILITY:I = 0x13

.field public static final BROWSER_CLOSE:I = 0x15

.field public static final BROWSER_CONNECT:I = 0x14

.field public static final CALLBACK_DROP:I = 0x16

.field public static final CANCELLED:I = 0x10

.field public static final CANDIDATE_AMBIGUOUS:I = 0x15

.field public static final CANDIDATE_MISMATCH:I = 0x14

.field public static final CAPABILITY:I = 0x18

.field public static final CLEAR:I = 0x17

.field private static final COUNTS:[[[J

.field public static final DESTROYED:I = 0x9

.field public static final DISABLED:I = 0xc

.field private static final DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DYNAMIC_LIMIT:I = 0x40

.field public static final EXTERNAL_METADATA:I = 0x1d

.field public static final EXTERNAL_PLAYBACK:I = 0x1e

.field public static final FAILED:I = 0xf

.field private static final FIXED_KEYS:[Ljava/lang/String;

.field private static final FIXED_PACKAGES:[Ljava/lang/String;

.field public static final IDENTITY:I = 0x4

.field private static final IDS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final KEYS:[Ljava/lang/String;

.field private static final LAST:[[[J

.field private static final LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field public static final LAUNCH:I = 0xd

.field public static final METADATA:I = 0x19

.field public static final METADATA_CHANGED:I = 0x11

.field public static final METADATA_MISSING:I = 0x12

.field public static final NETWORK:I = 0x16

.field public static final NO_LYRICS:I = 0xe

.field public static final OBSERVED:I = 0x0

.field public static final OK:I = 0x1

.field private static final OWNERS:[Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/ref/WeakReference<",
            "*>;"
        }
    .end annotation
.end field

.field private static final PACKAGES:[Ljava/lang/String;

.field public static final PACKAGE_CHANGE:I = 0x1b

.field public static final PERMISSION:I = 0x3

.field public static final PLAYBACK:I = 0x1a

.field public static final PLAYBACK_MISSING:I = 0x13

.field private static final PROCESS:Ljava/lang/String;

.field public static final QUEUE_BUSY:I = 0x17

.field private static final REASONS:[Ljava/lang/String;

.field public static final REFUSED:I = 0x7

.field public static final SELECT:I = 0x12

.field public static final SERVICE:I = 0x6

.field public static final SESSION_AMBIGUOUS:I = 0x18

.field public static final SESSION_COMPAT:I = 0x1c

.field public static final SESSION_MISSING:I = 0x19

.field public static final SIGNER:I = 0x5

.field private static final STAGES:[Ljava/lang/String;

.field public static final STALE:I = 0xa

.field public static final SUSPENDED:I = 0x8

.field public static final TIMEOUT:I = 0x2

.field private static final TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field public static final UNAVAILABLE:I = 0xb

.field private static nextOwner:I

.field private static registered:I

.field private static sourceOverflow:J


# direct methods
.method static constructor <clinit>()V
    .registers 32

    .line 24
    const-string v30, "external_metadata"

    const-string v31, "external_playback"

    const-string v1, "native_received"

    const-string v2, "native_accepted"

    const-string v3, "native_rejected"

    const-string v4, "provider_started"

    const-string v5, "provider_ineligible"

    const-string v6, "request_started"

    const-string v7, "request_failed"

    const-string v8, "request_matched"

    const-string v9, "document_accepted"

    const-string v10, "document_rejected"

    const-string v11, "host_present"

    const-string v12, "host_no_document"

    const-string v13, "host_geometry"

    const-string v14, "host_hidden"

    const-string v15, "external_route"

    const-string v16, "cache_hit"

    const-string v17, "sample_rejected"

    const-string v18, "view_draw"

    const-string v19, "selection"

    const-string v20, "availability"

    const-string v21, "browser_connect"

    const-string v22, "browser_close"

    const-string v23, "callback_drop"

    const-string v24, "clear"

    const-string v25, "capability"

    const-string v26, "metadata"

    const-string v27, "playback"

    const-string v28, "package_change"

    const-string v29, "session_compat"

    filled-new-array/range {v1 .. v31}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    .line 29
    const-string v25, "session_ambiguous"

    const-string v26, "session_missing"

    const-string v1, "observed"

    const-string v2, "ok"

    const-string v3, "timeout"

    const-string v4, "permission"

    const-string v5, "identity"

    const-string v6, "signer"

    const-string v7, "service"

    const-string v8, "refused"

    const-string v9, "suspended"

    const-string v10, "destroyed"

    const-string v11, "stale"

    const-string v12, "unavailable"

    const-string v13, "disabled"

    const-string v14, "launch"

    const-string v15, "lyrics_unavailable"

    const-string v16, "failed"

    const-string v17, "cancelled"

    const-string v18, "metadata_changed"

    const-string v19, "metadata_missing"

    const-string v20, "playback_missing"

    const-string v21, "candidate_mismatch"

    const-string v22, "candidate_ambiguous"

    const-string v23, "network"

    const-string v24, "queue_busy"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    .line 33
    const-string v12, "app:com.luna.music.car"

    const-string v13, "app:com.fenghuolun.audio.player"

    const-string v1, "unknown"

    const-string v2, "oem:bluetooth"

    const-string v3, "oem:usb"

    const-string v4, "oem:fm"

    const-string v5, "oem:mini"

    const-string v6, "oem:qq"

    const-string v7, "oem:ximalaya"

    const-string v8, "oem:vohico"

    const-string v9, "oem:netease"

    const-string v10, "oem:bilibili"

    const-string v11, "oem:yunting"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    .line 37
    const-string v12, "com.luna.music.car"

    const-string v13, "com.fenghuolun.audio.player"

    const-string v1, "none"

    const-string v2, "none"

    const-string v3, "none"

    const-string v4, "none"

    const-string v5, "none"

    const-string v6, "none"

    const-string v7, "none"

    const-string v8, "none"

    const-string v9, "none"

    const-string v10, "none"

    const-string v11, "none"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_PACKAGES:[Ljava/lang/String;

    .line 40
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, 0x40

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    .line 41
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_PACKAGES:[Ljava/lang/String;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    .line 42
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    array-length v0, v0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    .line 44
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v1, v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x3

    new-array v4, v3, [I

    const/4 v5, 0x2

    aput v2, v4, v5

    const/4 v2, 0x1

    aput v1, v4, v2

    const/4 v1, 0x0

    aput v0, v4, v1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->COUNTS:[[[J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v7, v3, [I

    aput v6, v7, v5

    aput v4, v7, v2

    aput v0, v7, v1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST:[[[J

    .line 45
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v3, v3, [I

    aput v6, v3, v5

    aput v4, v3, v2

    aput v0, v3, v1

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 46
    const/16 v0, 0x10

    new-array v1, v0, [Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 47
    new-array v0, v0, [Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PROCESS:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PROCESS:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method public static capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 12

    .line 74
    :try_start_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->slot(I)I

    move-result v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const-wide/16 v6, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object v0

    .line 75
    :catchall_15
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 1

    .line 81
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object v0

    :catchall_9
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 24

    move/from16 v6, p0

    move/from16 v7, p1

    const-class v14, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v14

    .line 111
    if-ltz v6, :cond_e3

    :try_start_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v0, v0

    if-ge v6, v0, :cond_e3

    if-ltz v7, :cond_e3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v0, v0

    if-lt v7, v0, :cond_17

    goto/16 :goto_e3

    .line 112
    :cond_17
    if-nez p2, :cond_1f

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_e0

    move-object v1, v0

    goto :goto_21

    :cond_1f
    move-object/from16 v1, p2

    :goto_21
    if-nez v1, :cond_25

    monitor-exit v14

    return-void

    .line 113
    :cond_25
    :try_start_25
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 114
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->COUNTS:[[[J

    iget v8, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v8

    aget-object v0, v0, v6

    aget-wide v8, v0, v7

    .line 115
    const-wide v10, 0x7fffffffffffffffL

    cmp-long v0, v8, v10

    if-nez v0, :cond_41

    goto :goto_44

    :cond_41
    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    :goto_44
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->COUNTS:[[[J

    iget v10, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v10

    aget-object v0, v0, v6

    aput-wide v8, v0, v7

    .line 116
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST:[[[J

    iget v10, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v10

    aget-object v0, v0, v6

    aget-wide v10, v0, v7

    .line 117
    const/4 v0, 0x2

    if-le v6, v0, :cond_67

    const/16 v0, 0xa

    if-lt v6, v0, :cond_64

    const/16 v0, 0x11

    if-gt v6, v0, :cond_64

    goto :goto_67

    :cond_64
    const-wide/16 v12, 0xfa

    goto :goto_69

    :cond_67
    :goto_67
    const-wide/16 v12, 0x1388

    .line 118
    :goto_69
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v15, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v15

    aget-object v0, v0, v6

    aget-object v0, v0, v7

    .line 119
    if-eqz v0, :cond_a0

    move-wide v15, v2

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    move-wide/from16 v17, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    cmp-long v2, v17, v2

    if-nez v2, :cond_a1

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    move-wide/from16 v17, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    cmp-long v2, v17, v2

    if-nez v2, :cond_a1

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    move-wide/from16 v17, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    cmp-long v2, v17, v2

    if-nez v2, :cond_a1

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    move-wide/from16 v17, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J
    :try_end_9a
    .catchall {:try_start_25 .. :try_end_9a} :catchall_e0

    cmp-long v0, v17, v2

    if-nez v0, :cond_a1

    const/4 v0, 0x1

    goto :goto_a2

    :cond_a0
    move-wide v15, v2

    :cond_a1
    const/4 v0, 0x0

    .line 121
    :goto_a2
    if-eqz v0, :cond_b2

    const-wide/16 v2, 0x0

    cmp-long v0, v10, v2

    if-eqz v0, :cond_b2

    sub-long v2, v4, v10

    cmp-long v0, v2, v12

    if-gez v0, :cond_b2

    monitor-exit v14

    return-void

    .line 122
    :cond_b2
    :try_start_b2
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v2

    aget-object v0, v0, v6

    aput-object v1, v0, v7

    .line 123
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST:[[[J

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v2

    aget-object v0, v0, v6

    aput-wide v4, v0, v7

    .line 124
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    .line 125
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    .line 127
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    move-object v2, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;

    move-wide/from16 v19, v15

    move-object v15, v2

    move-wide/from16 v2, v19

    invoke-direct/range {v0 .. v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIIJJJ)V

    invoke-virtual {v15, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_de
    .catchall {:try_start_b2 .. :try_end_de} :catchall_e0

    .line 138
    monitor-exit v14

    return-void

    .line 110
    :catchall_e0
    move-exception v0

    :try_start_e1
    monitor-exit v14
    :try_end_e2
    .catchall {:try_start_e1 .. :try_end_e2} :catchall_e0

    throw v0

    .line 111
    :cond_e3
    :goto_e3
    monitor-exit v14

    return-void
.end method

.method public static record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 3

    .line 108
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_a

    :catchall_4
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 109
    :goto_a
    return-void
.end method

.method public static declared-synchronized request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 15

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 94
    const/4 v2, 0x0

    :try_start_4
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_3e

    if-nez v0, :cond_c

    monitor-exit v1

    return-object v2

    .line 95
    :cond_c
    :try_start_c
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v11

    const/4 v13, 0x0

    invoke-direct/range {v3 .. v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    .line 96
    const/4 v0, 0x0

    :goto_21
    const/16 v4, 0x10

    if-ge v0, v4, :cond_3c

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v4, v4, v0

    if-eqz v4, :cond_39

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p0, :cond_39

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    aput-object v3, v4, v0
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_3e

    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 97
    :cond_3c
    monitor-exit v1

    return-object v3

    .line 98
    :catchall_3e
    move-exception v0

    monitor-exit v1

    return-object v2
.end method

.method private static declared-synchronized slot(I)I
    .registers 7

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 60
    const/4 v1, 0x1

    if-lt p0, v1, :cond_c

    const/16 v1, 0xa

    if-gt p0, v1, :cond_c

    monitor-exit v0

    return p0

    .line 61
    :cond_c
    const/16 v1, -0x3e9

    if-ne p0, v1, :cond_14

    monitor-exit v0

    const/16 p0, 0xb

    return p0

    .line 62
    :cond_14
    const/16 v1, -0x3ea

    if-ne p0, v1, :cond_1c

    monitor-exit v0

    const/16 p0, 0xc

    return p0

    .line 63
    :cond_1c
    :try_start_1c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 64
    const/4 v1, 0x0

    if-eqz p0, :cond_95

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_95

    .line 65
    :cond_2a
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    .line 68
    if-eqz p0, :cond_93

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xff

    if-gt v2, v3, :cond_93

    const-string v2, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*)+"

    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3f

    goto :goto_93

    .line 69
    :cond_3f
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    array-length v2, v2

    :goto_42
    sget v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    if-ge v2, v3, :cond_55

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_4e
    .catchall {:try_start_1c .. :try_end_4e} :catchall_97

    if-eqz v3, :cond_52

    monitor-exit v0

    return v2

    :cond_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 70
    :cond_55
    :try_start_55
    sget v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-ne v2, v3, :cond_70

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long p0, v2, v4

    if-gez p0, :cond_6e

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J
    :try_end_6e
    .catchall {:try_start_55 .. :try_end_6e} :catchall_97

    :cond_6e
    monitor-exit v0

    return v1

    .line 71
    :cond_70
    :try_start_70
    sget v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    aput-object p0, v2, v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "app:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v1
    :try_end_91
    .catchall {:try_start_70 .. :try_end_91} :catchall_97

    monitor-exit v0

    return v1

    .line 68
    :cond_93
    :goto_93
    monitor-exit v0

    return v1

    .line 64
    :cond_95
    :goto_95
    monitor-exit v0

    return v1

    .line 59
    :catchall_97
    move-exception p0

    :try_start_98
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    throw p0
.end method

.method public static source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 13

    .line 78
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->slot(I)I

    move-result v2

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-wide/16 v7, 0x0

    invoke-direct/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-object v1

    .line 79
    :catchall_17
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static declared-synchronized track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 14

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 84
    if-nez p0, :cond_d

    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_b

    monitor-exit v1

    return-object p0

    .line 90
    :catchall_b
    move-exception v0

    goto :goto_5e

    .line 85
    :cond_d
    const/4 v0, 0x0

    :goto_e
    const/16 v2, 0x10

    if-ge v0, v2, :cond_2b

    :try_start_12
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v2, v2, v0

    if-eqz v2, :cond_28

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_28

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    aget-object p0, p0, v0
    :try_end_26
    .catchall {:try_start_12 .. :try_end_26} :catchall_b

    monitor-exit v1

    return-object p0

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 86
    :cond_2b
    :try_start_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 87
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->slot(I)I

    move-result v3

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v8

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    .line 88
    sget v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->nextOwner:I

    add-int/lit8 v3, v0, 0x1

    sput v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->nextOwner:I

    and-int/lit8 v0, v0, 0xf

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    aput-object v4, v3, v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    aput-object v2, p0, v0
    :try_end_5c
    .catchall {:try_start_2b .. :try_end_5c} :catchall_b

    .line 89
    monitor-exit v1

    return-object v2

    .line 90
    :goto_5e
    monitor-exit v1

    const/4 p0, 0x0

    return-object p0
.end method
