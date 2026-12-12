.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    }
.end annotation


# static fields
.field private static final DEADLINE_MS:J = 0xbb8L

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final NATIVE_DELIVERY:Ljava/lang/Runnable;

.field private static final RESULT_DELIVERY:Ljava/lang/Runnable;

.field private static final REVISIONS:[Ljava/lang/Object;

.field private static final WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

.field private static nativePosted:Z

.field private static pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

.field private static pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

.field private static replayAt:J

.field private static replayCallback:Ljava/lang/Object;

.field private static replayParent:J

.field private static replaySequence:J

.field private static replaySource:I

.field private static replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static replayValue:Ljava/lang/Object;

.field private static resultPosted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    .line 20
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    .line 21
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    .line 44
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$1;

    invoke-direct {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 50
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 51
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    .line 58
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    return-object v0
.end method

.method static synthetic access$1000()Landroid/os/Handler;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$102(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    return-object p0
.end method

.method static synthetic access$1100()[Ljava/lang/Object;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1200(Ljava/lang/Object;)I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 17
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->source(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z
    .registers 10

    .line 17
    invoke-static/range {p0 .. p9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeTraced(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200()Z
    .registers 1

    .line 17
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 17
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    return p0
.end method

.method static synthetic access$300()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    return-object v0
.end method

.method static synthetic access$302(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    return-object p0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 17
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    return-void
.end method

.method static synthetic access$600()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    return-object v0
.end method

.method static synthetic access$602(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    return-object p0
.end method

.method static synthetic access$700()Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic access$800(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 10

    .line 17
    invoke-static/range {p0 .. p9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void
.end method

.method static synthetic access$900()Ljava/lang/Runnable;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    return-object v0
.end method

.method static cancel()V
    .registers 12

    .line 119
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 120
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 121
    :try_start_6
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    if-eqz v0, :cond_36

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v6, 0xd

    const/4 v7, 0x3

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 122
    :cond_36
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    if-eqz v0, :cond_52

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v4, 0x0

    const/16 v6, 0x9

    const/4 v7, 0x7

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 123
    :cond_52
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->clear()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    .line 124
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    .line 125
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 126
    monitor-exit v1

    .line 127
    return-void

    .line 126
    :catchall_77
    move-exception v0

    monitor-exit v1
    :try_end_79
    .catchall {:try_start_6 .. :try_end_79} :catchall_77

    throw v0
.end method

.method private static deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    .registers 14

    .line 105
    if-nez p0, :cond_3

    return-void

    .line 106
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v3, 0x0

    const/16 v5, 0x9

    const/4 v6, 0x1

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 107
    :cond_1c
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0

    if-nez v0, :cond_35

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v3, 0x0

    const/16 v5, 0x9

    const/4 v6, 0x2

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 108
    :cond_35
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    sub-long/2addr v0, v2

    .line 109
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_bc

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_49

    goto :goto_bc

    .line 110
    :cond_49
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_4c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v0, v0, v2

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v0, v2, :cond_68

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v5, 0x0

    const/16 v7, 0x9

    const/4 v8, 0x4

    invoke-static/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    monitor-exit v1

    return-void

    :cond_68
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_4c .. :try_end_69} :catchall_b8

    .line 111
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v6, 0x0

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeTraced(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z

    move-result v0

    if-nez v0, :cond_7e

    return-void

    .line 112
    :cond_7e
    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v3, 0x0

    const/16 v5, 0x9

    const/4 v6, 0x0

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 113
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 114
    :try_start_91
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v0, v1, :cond_ad

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v5, 0x0

    const/16 v7, 0x9

    const/4 v8, 0x5

    invoke-static/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    monitor-exit v2

    return-void

    .line 115
    :cond_ad
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->acceptNativeMetadataPause(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)V

    .line 116
    monitor-exit v2

    .line 117
    return-void

    .line 116
    :catchall_b4
    move-exception v0

    move-object p0, v0

    monitor-exit v2
    :try_end_b7
    .catchall {:try_start_91 .. :try_end_b7} :catchall_b4

    throw p0

    .line 110
    :catchall_b8
    move-exception v0

    move-object p0, v0

    :try_start_ba
    monitor-exit v1
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_b8

    throw p0

    .line 109
    :cond_bc
    :goto_bc
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v4, 0x0

    const/16 v6, 0x9

    const/4 v7, 0x3

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void
.end method

.method static dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 33

    .line 71
    move-object/from16 v2, p1

    const/4 v1, 0x0

    if-nez v2, :cond_16

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v2

    const/4 v9, 0x0

    const-wide/16 v10, -0x1

    const-wide/16 v4, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v1

    .line 72
    :cond_16
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    const/4 v8, 0x1

    if-ne v0, v3, :cond_23

    move v9, v8

    goto :goto_24

    :cond_23
    move v9, v1

    .line 73
    :goto_24
    if-eqz v9, :cond_31

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    move-object/from16 v3, p0

    if-ne v0, v3, :cond_33

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    if-ne v0, v2, :cond_33

    return v1

    :cond_31
    move-object/from16 v3, p0

    .line 74
    :cond_33
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v10

    .line 76
    :try_start_37
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->source(Ljava/lang/Object;)I

    move-result v4
    :try_end_3b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_37 .. :try_end_3b} :catch_11d
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_3b} :catch_11b

    .line 77
    nop

    .line 78
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-nez v0, :cond_51

    const/16 v17, 0x0

    const-wide/16 v18, -0x1

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x3

    move/from16 v16, v4

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v1

    .line 79
    :cond_51
    :try_start_51
    invoke-static {v4, v2, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->metadata(ILjava/lang/Object;J)V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_56

    :catchall_55
    move-exception v0

    .line 80
    :goto_56
    nop

    .line 83
    const/4 v12, -0x1

    :try_start_58
    sget-object v20, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v20
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_10d

    .line 84
    :try_start_5b
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aput-object v5, v0, v4

    .line 85
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0
    :try_end_68
    .catchall {:try_start_5b .. :try_end_68} :catchall_10a

    if-nez v0, :cond_8d

    const/4 v6, 0x4

    :try_start_6b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v17
    :try_end_6f
    .catchall {:try_start_6b .. :try_end_6f} :catchall_89

    const-wide/16 v18, -0x1

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x4

    move/from16 v16, v4

    :try_start_78
    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_85

    :try_start_7b
    monitor-exit v20
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_89

    .line 101
    const/4 v5, -0x1

    const/4 v7, 0x0

    move-wide v2, v10

    :try_start_7f
    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_84

    :catchall_83
    move-exception v0

    .line 85
    :goto_84
    return v8

    .line 95
    :catchall_85
    move-exception v0

    move/from16 v4, v16

    goto :goto_8a

    :catchall_89
    move-exception v0

    :goto_8a
    move v12, v6

    goto/16 :goto_10b

    .line 86
    :cond_8d
    :try_start_8d
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
    :try_end_8f
    .catchall {:try_start_8d .. :try_end_8f} :catchall_10a

    move/from16 v16, v4

    :try_start_91
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_106

    move-object v1, v3

    move-wide v6, v10

    move/from16 v3, v16

    :try_start_99
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;J)V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_102

    move v4, v3

    .line 87
    nop

    .line 88
    const/4 v6, 0x0

    :try_start_9f
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J
    :try_end_a3
    .catchall {:try_start_9f .. :try_end_a3} :catchall_89

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x0

    move-object/from16 v17, v1

    move-wide/from16 v18, v2

    move/from16 v16, v4

    :try_start_ae
    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    :try_end_b1
    .catchall {:try_start_ae .. :try_end_b1} :catchall_85

    .line 89
    if-nez v9, :cond_f1

    .line 90
    :try_start_b3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    if-eqz v1, :cond_d8

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v12, v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v23, 0x0

    const/16 v25, 0x9

    const/16 v26, 0x6

    move-wide/from16 v21, v1

    move/from16 v27, v3

    move-object/from16 v28, v5

    move-wide/from16 v29, v12

    invoke-static/range {v21 .. v30}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 91
    :cond_d8
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    .line 92
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    if-nez v0, :cond_e7

    sput-boolean v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 93
    :cond_e7
    monitor-exit v20
    :try_end_e8
    .catchall {:try_start_b3 .. :try_end_e8} :catchall_89

    .line 101
    const/4 v5, -0x1

    const/4 v7, 0x0

    move-wide v2, v10

    :try_start_eb
    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_ef

    goto :goto_f0

    :catchall_ef
    move-exception v0

    .line 93
    :goto_f0
    return v8

    .line 95
    :cond_f1
    :try_start_f1
    monitor-exit v20
    :try_end_f2
    .catchall {:try_start_f1 .. :try_end_f2} :catchall_89

    .line 97
    :try_start_f2
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    :try_end_f5
    .catchall {:try_start_f2 .. :try_end_f5} :catchall_ff

    .line 98
    nop

    .line 101
    const/4 v5, -0x1

    const/4 v7, 0x0

    move-wide v2, v10

    :try_start_f9
    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_fd

    goto :goto_fe

    :catchall_fd
    move-exception v0

    .line 98
    :goto_fe
    return v8

    .line 101
    :catchall_ff
    move-exception v0

    move-object v1, v0

    goto :goto_110

    .line 95
    :catchall_102
    move-exception v0

    move v4, v3

    move-wide v10, v6

    goto :goto_10b

    :catchall_106
    move-exception v0

    move/from16 v4, v16

    goto :goto_10b

    :catchall_10a
    move-exception v0

    :goto_10b
    :try_start_10b
    monitor-exit v20
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_10a

    :try_start_10c
    throw v0
    :try_end_10d
    .catchall {:try_start_10c .. :try_end_10d} :catchall_10d

    .line 101
    :catchall_10d
    move-exception v0

    move-object v1, v0

    move v6, v12

    :goto_110
    if-ltz v6, :cond_11a

    const/4 v5, -0x1

    const/4 v7, 0x0

    move-wide v2, v10

    :try_start_115
    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_119

    goto :goto_11a

    :catchall_119
    move-exception v0

    .line 102
    :cond_11a
    :goto_11a
    throw v1

    .line 77
    :catch_11b
    move-exception v0

    goto :goto_11e

    :catch_11d
    move-exception v0

    :goto_11e
    const/16 v17, 0x0

    const-wide/16 v18, -0x1

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x2

    const/16 v16, 0x0

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v1
.end method

.method private static invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 9

    .line 170
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 172
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_5
    const-string v2, "of.mediaserver.hz.HzMediaInfo"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 173
    const-string v3, "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "onMediaInfoChanged"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    aput-object v2, v6, v0

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 174
    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 175
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_27} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_27} :catch_2f
    .catchall {:try_start_5 .. :try_end_27} :catchall_2d

    .line 176
    nop

    .line 180
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 176
    return v5

    .line 180
    :catchall_2d
    move-exception p0

    goto :goto_43

    .line 177
    :catch_2f
    move-exception p0

    goto :goto_32

    :catch_31
    move-exception p0

    .line 178
    :goto_32
    :try_start_32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/16 p1, 0x1a

    invoke-static {p1, p0, v0, v0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_2d

    .line 179
    nop

    .line 180
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 179
    return v0

    .line 180
    :goto_43
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    throw p0
.end method

.method private static invokeTraced(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z
    .registers 30

    .line 156
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    .line 157
    sget v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 158
    sput-wide p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sput-wide p4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sput p6, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sput-object p7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-wide p8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    .line 160
    :try_start_14
    invoke-static/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 161
    if-eqz v0, :cond_1c

    const/4 v9, 0x0

    goto :goto_1d

    :cond_1c
    const/4 v9, 0x1

    :goto_1d
    move v15, v9

    const/16 v14, 0xa

    move-wide/from16 v10, p2

    move-wide/from16 v12, p4

    move/from16 v16, p6

    move-object/from16 v17, p7

    move-wide/from16 v18, p8

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    :try_end_2d
    .catchall {:try_start_14 .. :try_end_2d} :catchall_39

    .line 162
    nop

    .line 163
    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sput v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sput-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    .line 162
    return v0

    .line 163
    :catchall_39
    move-exception v0

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sput v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sput-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    throw v0
.end method

.method static observePlaying(IZ)V
    .registers 10

    .line 166
    :try_start_0
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_9

    move p1, v3

    move v3, v2

    goto :goto_a

    :cond_9
    move p1, v3

    :goto_a
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_14

    move v5, p1

    goto :goto_15

    :cond_14
    move v5, v2

    :goto_15
    const/4 v4, -0x1

    move v2, p0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    goto :goto_1c

    .line 167
    :catchall_1b
    move-exception v0

    :goto_1c
    nop

    .line 168
    return-void
.end method

.method static request(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    .registers 27

    .line 130
    move-object/from16 v2, p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 131
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 132
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v0

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    const-wide/16 v9, -0x1

    const/16 v5, 0xd

    const/4 v6, 0x4

    move-object/from16 v8, p1

    move-wide v1, v0

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 135
    :cond_1f
    const/16 v8, 0x1a

    const/4 v9, 0x0

    :try_start_22
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_22 .. :try_end_31} :catch_da
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_31} :catch_d8

    .line 139
    nop

    .line 140
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 141
    :try_start_35
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 v4, 0x1

    if-eqz v0, :cond_6c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v14, 0xd

    const/16 v15, 0xe

    move/from16 v16, v0

    move-object/from16 v17, v5

    move-wide/from16 v18, v6

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iput-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 142
    :cond_6c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    .line 143
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object v0, v0, v5

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    .line 144
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    const-wide/16 v6, 0xbb8

    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_88
    .catchall {:try_start_35 .. :try_end_88} :catchall_d5

    .line 145
    :try_start_88
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_8d
    .catch Ljava/lang/RuntimeException; {:try_start_88 .. :try_end_8d} :catch_ac
    .catchall {:try_start_88 .. :try_end_8d} :catchall_d5

    .line 150
    nop

    .line 151
    :try_start_8e
    monitor-exit v3
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_d5

    .line 152
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-wide v13, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v15, 0xd

    const/16 v16, 0x0

    move-object/from16 v18, p1

    move/from16 v17, v0

    move-wide/from16 v19, v3

    invoke-static/range {v11 .. v20}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 153
    const/16 v0, 0x18

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 154
    return-void

    .line 146
    :catch_ac
    move-exception v0

    .line 147
    :try_start_ad
    iput-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-wide v13, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v15, 0xd

    const/16 v16, 0x6

    move-object/from16 v18, p1

    move/from16 v17, v0

    move-wide/from16 v19, v4

    invoke-static/range {v11 .. v20}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 149
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v8, v0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit v3

    return-void

    .line 151
    :catchall_d5
    move-exception v0

    monitor-exit v3
    :try_end_d7
    .catchall {:try_start_ad .. :try_end_d7} :catchall_d5

    throw v0

    .line 136
    :catch_d8
    move-exception v0

    goto :goto_db

    :catch_da
    move-exception v0

    .line 137
    :goto_db
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v11

    iget-wide v13, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    const-wide/16 v19, -0x1

    const/16 v15, 0xd

    const/16 v16, 0x5

    move-object/from16 v18, p1

    move/from16 v17, v0

    invoke-static/range {v11 .. v20}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 138
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v8, v0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void
.end method

.method private static source(Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 67
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "getSourceType"

    invoke-static {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 34

    .line 32
    const/16 v22, -0x1

    const/16 v23, -0x1

    const/4 v0, 0x2

    const-wide/16 v9, -0x1

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    move-wide/from16 v1, p0

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-wide/from16 v11, p8

    invoke-static/range {v0 .. v23}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 34
    return-void
.end method

.method static traceGate(IIII)V
    .registers 35

    .line 37
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-ne v0, v1, :cond_15

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    move v0, v4

    .line 38
    :goto_16
    if-eqz v0, :cond_1b

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    goto :goto_1f

    :cond_1b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v5

    :goto_1f
    move-wide v8, v5

    if-eqz v0, :cond_24

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    :cond_24
    move-wide v10, v2

    .line 39
    const/16 v1, 0xc

    move/from16 v12, p0

    if-ne v12, v1, :cond_33

    if-eqz v0, :cond_31

    sget v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    move v14, v1

    goto :goto_35

    :cond_31
    move v14, v4

    goto :goto_35

    :cond_33
    move/from16 v14, p2

    .line 40
    :goto_35
    if-eqz v0, :cond_3a

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    goto :goto_3e

    :cond_3a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    :goto_3e
    move-object v15, v1

    if-eqz v0, :cond_44

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    goto :goto_48

    :cond_44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    :goto_48
    move-wide/from16 v18, v0

    .line 38
    const/4 v7, 0x2

    const-wide/16 v16, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v26, -0x1

    const/16 v27, -0x1

    const/16 v28, -0x1

    const/16 v30, -0x1

    move/from16 v13, p1

    move/from16 v29, p3

    invoke-static/range {v7 .. v30}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V
    :try_end_68
    .catchall {:try_start_0 .. :try_end_68} :catchall_69

    goto :goto_6a

    .line 42
    :catchall_69
    move-exception v0

    :goto_6a
    nop

    .line 43
    return-void
.end method
