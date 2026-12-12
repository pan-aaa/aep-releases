.class public final Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;
.super Ljava/lang/Object;
.source "LyricDiagnostics.java"


# static fields
.field public static final CACHE_HIT:I = 0xf

.field private static final COUNTS:[I

.field public static final DOCUMENT_ACCEPTED:I = 0x8

.field public static final DOCUMENT_REJECTED:I = 0x9

.field public static final EXTERNAL_ROUTE:I = 0xe

.field public static final HOST_GEOMETRY:I = 0xc

.field public static final HOST_HIDDEN:I = 0xd

.field public static final HOST_NO_DOCUMENT:I = 0xb

.field public static final HOST_PRESENT:I = 0xa

.field private static final LAST:[J

.field private static final NAMES:[Ljava/lang/String;

.field public static final NATIVE_ACCEPTED:I = 0x1

.field public static final NATIVE_RECEIVED:I = 0x0

.field public static final NATIVE_REJECTED:I = 0x2

.field public static final PROVIDER_INELIGIBLE:I = 0x4

.field public static final PROVIDER_STARTED:I = 0x3

.field public static final REQUEST_FAILED:I = 0x6

.field public static final REQUEST_MATCHED:I = 0x7

.field public static final REQUEST_STARTED:I = 0x5

.field public static final SAMPLE_REJECTED:I = 0x10

.field public static final VIEW_DRAW:I = 0x11


# direct methods
.method static constructor <clinit>()V
    .registers 19

    .line 13
    const-string v17, "sample_rejected"

    const-string v18, "view_draw"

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

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->NAMES:[Ljava/lang/String;

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->NAMES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->COUNTS:[I

    .line 18
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->NAMES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->LAST:[J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized logcat(I)V
    .registers 8

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;

    monitor-enter v0

    .line 27
    if-ltz p0, :cond_6b

    :try_start_5
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->NAMES:[Ljava/lang/String;

    array-length v1, v1

    if-lt p0, v1, :cond_b

    goto :goto_6b

    .line 28
    :cond_b
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->COUNTS:[I

    aget v1, v1, p0

    const v2, 0xf4240

    if-ge v1, v2, :cond_1c

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->COUNTS:[I

    aget v2, v1, p0

    add-int/lit8 v2, v2, 0x1

    aput v2, v1, p0

    .line 29
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 30
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->LAST:[J

    aget-wide v3, v3, p0

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_38

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->LAST:[J

    aget-wide v3, v3, p0
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_68

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1388

    cmp-long v3, v3, v5

    if-gez v3, :cond_38

    monitor-exit v0

    return-void

    .line 31
    :cond_38
    :try_start_38
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->LAST:[J

    aput-wide v1, v3, p0

    .line 32
    const-string v1, "McLyricFlow"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "event="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->NAMES:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->COUNTS:[I

    aget p0, v3, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catchall {:try_start_38 .. :try_end_66} :catchall_68

    .line 33
    monitor-exit v0

    return-void

    .line 26
    :catchall_68
    move-exception p0

    :try_start_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    throw p0

    .line 27
    :cond_6b
    :goto_6b
    monitor-exit v0

    return-void
.end method

.method public static record(I)V
    .registers 2

    .line 21
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void
.end method

.method public static record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 3

    .line 23
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 24
    :try_start_4
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->logcat(I)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception p0

    .line 25
    :goto_9
    return-void
.end method
