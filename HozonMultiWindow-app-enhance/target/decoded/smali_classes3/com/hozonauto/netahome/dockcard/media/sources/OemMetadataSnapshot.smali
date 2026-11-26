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

.field private static final NATIVE_ORDERS:[J

.field private static final RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

.field private static final RESULT_DELIVERY:Ljava/lang/Runnable;

.field private static final REVISIONS:[Ljava/lang/Object;

.field private static final WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

.field private static final WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

.field private static nativePosted:Z

.field private static pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

.field private static pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

.field private static recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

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

    new-array v1, v0, [Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    .line 22
    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    .line 23
    new-array v1, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    .line 25
    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    .line 55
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

    .line 61
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 62
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    .line 69
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 84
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

.method static synthetic access$1000()Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic access$102(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    return-object p0
.end method

.method static synthetic access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 10

    .line 17
    invoke-static/range {p0 .. p9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void
.end method

.method static synthetic access$1200()Ljava/lang/Runnable;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1300()Landroid/os/Handler;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1400(Ljava/lang/Object;)I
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

.method static synthetic access$1500(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z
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

.method static synthetic access$500()[J
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    return-object v0
.end method

.method static synthetic access$600()[Ljava/lang/Object;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    return-void
.end method

.method static synthetic access$800(Ljava/lang/Object;Ljava/lang/Object;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V
    .registers 7

    .line 17
    invoke-static/range {p0 .. p6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->dispatchReal(Ljava/lang/Object;Ljava/lang/Object;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V

    return-void
.end method

.method static synthetic access$900()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    return-object v0
.end method

.method static synthetic access$902(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    return-object p0
.end method

.method private static alignRecentNative(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eq v0, p0, :cond_c

    .line 30
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 32
    :cond_c
    return-void
.end method

.method static cancel()V
    .registers 1

    .line 262
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel(Z)V

    return-void
.end method

.method private static cancel(Z)V
    .registers 14

    .line 264
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 265
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 266
    :try_start_6
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 v2, 0x1

    if-eqz v0, :cond_36

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v7, 0xd

    const/4 v8, 0x3

    invoke-static/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iput-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 267
    :cond_36
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    if-eqz v0, :cond_52

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v5, 0x0

    const/16 v7, 0x9

    const/4 v8, 0x7

    invoke-static/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 268
    :cond_52
    move v8, v2

    :goto_53
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    array-length v0, v0

    const/4 v12, 0x0

    if-ge v8, v0, :cond_7a

    .line 269
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v0, v0, v8

    .line 270
    if-eqz v0, :cond_6d

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v4, 0x0

    const/16 v6, 0x9

    const/4 v7, 0x7

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 271
    :cond_6d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aput-object v12, v0, v8

    .line 272
    if-nez p0, :cond_77

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aput-object v12, v0, v8

    .line 268
    :cond_77
    add-int/lit8 v8, v8, 0x1

    goto :goto_53

    .line 274
    :cond_7a
    if-nez p0, :cond_7e

    sput-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 275
    :cond_7e
    sput-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    sput-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    .line 276
    sput-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    .line 277
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 278
    monitor-exit v1

    .line 279
    return-void

    .line 278
    :catchall_a2
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_a5
    .catchall {:try_start_6 .. :try_end_a5} :catchall_a2

    throw p0
.end method

.method static cancelForDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)V
    .registers 9

    .line 248
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 249
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 250
    :try_start_6
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->alignRecentNative(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 251
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v1, v1, p1

    .line 252
    const/4 v2, 0x1

    if-eqz v1, :cond_2a

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    aget-wide v5, v5, p1

    cmp-long v3, v3, v5

    if-lez v3, :cond_2a

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 253
    invoke-static {v3, p0, p1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemRetainedContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_2a

    move p0, v2

    goto :goto_2b

    :cond_2a
    const/4 p0, 0x0

    .line 254
    :goto_2b
    if-eqz p0, :cond_32

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v4, 0x0

    aput-object v4, v3, p1

    .line 255
    :cond_32
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel(Z)V

    .line 256
    if-eqz p0, :cond_52

    .line 257
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    aput-wide v3, p0, p1

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    aput-object v3, p0, p1

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aput-object v1, p0, p1

    .line 258
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    sput-boolean v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 260
    :cond_52
    monitor-exit v0

    .line 261
    return-void

    .line 260
    :catchall_54
    move-exception p0

    monitor-exit v0
    :try_end_56
    .catchall {:try_start_6 .. :try_end_56} :catchall_54

    throw p0
.end method

.method private static deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    .registers 16

    .line 211
    if-nez p0, :cond_3

    return-void

    .line 212
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->sourceAuthority:Z

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataStampCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)Z

    move-result v0

    if-nez v0, :cond_22

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v3, 0x0

    const/16 v5, 0x9

    const/4 v6, 0x1

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 213
    :cond_22
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    sub-long/2addr v0, v2

    .line 214
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1a7

    const-wide/16 v4, 0xbb8

    cmp-long v0, v0, v4

    if-lez v0, :cond_37

    goto/16 :goto_1a7

    .line 215
    :cond_37
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3a
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v0, v0, v4

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-ne v0, v4, :cond_191

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v0, v4, v2

    if-lez v0, :cond_58

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-wide v6, v0, v6

    cmp-long v0, v4, v6

    if-eqz v0, :cond_58

    goto/16 :goto_191

    :cond_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_3a .. :try_end_59} :catchall_1a3

    .line 216
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->sourceAuthority:Z

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v0, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result v0

    if-eqz v0, :cond_6b

    move v0, v4

    goto :goto_6c

    :cond_6b
    move v0, v1

    .line 217
    :goto_6c
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v5, :cond_7b

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v5

    if-eqz v5, :cond_7b

    move v1, v4

    .line 218
    :cond_7b
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v5, :cond_a0

    if-nez v0, :cond_83

    if-eqz v1, :cond_8f

    :cond_83
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    .line 219
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v1

    if-nez v1, :cond_a0

    .line 220
    :cond_8f
    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v13, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v7, 0x0

    const/16 v9, 0x9

    const/4 v10, 0x2

    invoke-static/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 222
    :cond_a0
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v1

    if-nez v1, :cond_c5

    if-eqz v0, :cond_b4

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    .line 223
    invoke-static {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v1

    if-nez v1, :cond_c5

    .line 224
    :cond_b4
    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v13, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v7, 0x0

    const/16 v9, 0x9

    const/4 v10, 0x2

    invoke-static/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 226
    :cond_c5
    if-eqz v0, :cond_d6

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v0, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result v0

    if-eqz v0, :cond_d6

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 228
    :cond_d6
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 229
    :try_start_d9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-ne v0, v1, :cond_18b

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_f7

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-wide v5, v5, v6

    cmp-long v0, v0, v5

    if-eqz v0, :cond_f7

    goto/16 :goto_18b

    .line 230
    :cond_f7
    monitor-exit v4
    :try_end_f8
    .catchall {:try_start_d9 .. :try_end_f8} :catchall_18d

    .line 231
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v12

    .line 233
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v0, :cond_117

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v0

    if-eqz v0, :cond_116

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    .line 234
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_117

    :cond_116
    return-void

    .line 236
    :cond_117
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    .line 237
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v1, :cond_12d

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-nez v1, :cond_12d

    .line 238
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    invoke-static {v0, v4, v5, v12}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureNativeMetadataPause(Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    move-result-object v0

    .line 239
    :cond_12d
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-wide v13, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v9, 0x0

    invoke-static/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeTraced(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z

    move-result v1

    if-nez v1, :cond_140

    return-void

    .line 240
    :cond_140
    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v6, 0x0

    const/16 v8, 0x9

    const/4 v9, 0x0

    invoke-static/range {v4 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 241
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 242
    :try_start_153
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v4, v4, v5

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-ne v4, v5, :cond_175

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v2, v4, v2

    if-lez v2, :cond_170

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-wide v4, v4, v5

    cmp-long v2, v2, v4

    if-eqz v2, :cond_170

    goto :goto_175

    .line 243
    :cond_170
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->acceptNativeMetadataPause(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)V

    .line 244
    monitor-exit v1

    .line 245
    return-void

    .line 242
    :cond_175
    :goto_175
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v4, 0x0

    const/16 v6, 0x9

    const/4 v7, 0x5

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    monitor-exit v1

    return-void

    .line 244
    :catchall_187
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_18a
    .catchall {:try_start_153 .. :try_end_18a} :catchall_187

    throw p0

    .line 229
    :cond_18b
    :goto_18b
    :try_start_18b
    monitor-exit v4

    return-void

    .line 230
    :catchall_18d
    move-exception v0

    move-object p0, v0

    monitor-exit v4
    :try_end_190
    .catchall {:try_start_18b .. :try_end_190} :catchall_18d

    throw p0

    .line 215
    :cond_191
    :goto_191
    :try_start_191
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v4, 0x0

    const/16 v6, 0x9

    const/4 v7, 0x4

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    monitor-exit v1

    return-void

    :catchall_1a3
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_1a6
    .catchall {:try_start_191 .. :try_end_1a6} :catchall_1a3

    throw p0

    .line 214
    :cond_1a7
    :goto_1a7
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

    .line 90
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    if-nez v2, :cond_18

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v4

    const/4 v11, 0x0

    const-wide/16 v12, -0x1

    const-wide/16 v6, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-static/range {v4 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v3

    .line 91
    :cond_18
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    const/4 v8, 0x1

    if-ne v0, v4, :cond_25

    move v9, v8

    goto :goto_26

    :cond_25
    move v9, v3

    .line 92
    :goto_26
    if-eqz v9, :cond_31

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    if-ne v0, v1, :cond_31

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    if-ne v0, v2, :cond_31

    return v3

    .line 93
    :cond_31
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v10

    .line 95
    :try_start_35
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->source(Ljava/lang/Object;)I

    move-result v16
    :try_end_39
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_35 .. :try_end_39} :catch_173
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_39} :catch_171

    .line 96
    nop

    .line 97
    invoke-static/range {v16 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-nez v0, :cond_4d

    const/16 v17, 0x0

    const-wide/16 v18, -0x1

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x3

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v3

    .line 98
    :cond_4d
    move/from16 v12, v16

    :try_start_4f
    invoke-static {v12, v2, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->metadata(ILjava/lang/Object;J)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_54

    :catchall_53
    move-exception v0

    .line 99
    :goto_54
    invoke-static {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayProofRequired(Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_97

    .line 100
    invoke-static {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureOemDisplay(Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    move-result-object v6

    .line 101
    if-nez v6, :cond_71

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v17

    const-wide/16 v18, -0x1

    move/from16 v16, v12

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x4

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v8

    .line 102
    :cond_71
    move/from16 v16, v12

    .line 103
    :try_start_73
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "isPlayState"

    new-array v5, v3, [Ljava/lang/Class;

    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v2, v4, v5, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_83
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_73 .. :try_end_83} :catch_86
    .catch Ljava/lang/RuntimeException; {:try_start_73 .. :try_end_83} :catch_84

    goto :goto_87

    .line 104
    :catch_84
    move-exception v0

    goto :goto_87

    :catch_86
    move-exception v0

    :goto_87
    move v7, v3

    .line 105
    nop

    .line 106
    nop

    .line 107
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;

    move-wide v4, v10

    move/from16 v3, v16

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$4;-><init>(Ljava/lang/Object;Ljava/lang/Object;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V

    move v12, v3

    invoke-static {v6, v12, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->enqueueOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZLjava/lang/Runnable;)V

    .line 110
    return v8

    .line 112
    :cond_97
    nop

    .line 115
    const/4 v13, -0x1

    :try_start_99
    sget-object v20, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v20
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_160

    .line 116
    :try_start_9c
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aput-object v5, v0, v12

    .line 117
    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0
    :try_end_a9
    .catchall {:try_start_9c .. :try_end_a9} :catchall_157

    if-nez v0, :cond_d2

    const/4 v1, 0x4

    :try_start_ac
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v17
    :try_end_b0
    .catchall {:try_start_ac .. :try_end_b0} :catchall_cb

    const-wide/16 v18, -0x1

    move/from16 v16, v12

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x4

    :try_start_b9
    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    monitor-exit v20
    :try_end_bd
    .catchall {:try_start_b9 .. :try_end_bd} :catchall_c8

    .line 133
    const/4 v13, -0x1

    const/4 v15, 0x0

    move v14, v1

    move/from16 v12, v16

    :try_start_c2
    invoke-static/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_c6

    goto :goto_c7

    :catchall_c6
    move-exception v0

    .line 117
    :goto_c7
    return v8

    .line 127
    :catchall_c8
    move-exception v0

    move v14, v1

    goto :goto_cf

    :catchall_cb
    move-exception v0

    move v14, v1

    move/from16 v16, v12

    :goto_cf
    move v13, v14

    goto/16 :goto_15a

    .line 118
    :cond_d2
    move/from16 v16, v12

    :try_start_d4
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4
    :try_end_da
    .catchall {:try_start_d4 .. :try_end_da} :catchall_15e

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide v6, v10

    move/from16 v3, v16

    :try_start_e1
    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;J)V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_152

    .line 119
    nop

    .line 120
    const/4 v1, 0x0

    :try_start_e6
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x0

    move-object/from16 v17, v2

    move-wide/from16 v18, v3

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 121
    if-nez v9, :cond_13c

    .line 122
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
    :try_end_fa
    .catchall {:try_start_e6 .. :try_end_fa} :catchall_c8

    if-eqz v2, :cond_121

    :try_start_fc
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    iget-wide v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v23, 0x0

    const/16 v25, 0x9

    const/16 v26, 0x6

    move-wide/from16 v21, v2

    move/from16 v27, v4

    move-object/from16 v28, v5

    move-wide/from16 v29, v6

    invoke-static/range {v21 .. v30}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    :try_end_11d
    .catchall {:try_start_fc .. :try_end_11d} :catchall_11e

    goto :goto_121

    .line 127
    :catchall_11e
    move-exception v0

    move v13, v1

    goto :goto_15a

    .line 123
    :cond_121
    :goto_121
    :try_start_121
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    .line 124
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z
    :try_end_125
    .catchall {:try_start_121 .. :try_end_125} :catchall_c8

    if-nez v0, :cond_130

    :try_start_127
    sput-boolean v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_130
    .catchall {:try_start_127 .. :try_end_130} :catchall_11e

    .line 125
    :cond_130
    :try_start_130
    monitor-exit v20
    :try_end_131
    .catchall {:try_start_130 .. :try_end_131} :catchall_c8

    .line 133
    const/4 v13, -0x1

    const/4 v15, 0x0

    move v14, v1

    move/from16 v12, v16

    :try_start_136
    invoke-static/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_139
    .catchall {:try_start_136 .. :try_end_139} :catchall_13a

    goto :goto_13b

    :catchall_13a
    move-exception v0

    .line 125
    :goto_13b
    return v8

    .line 127
    :cond_13c
    move v14, v1

    :try_start_13d
    monitor-exit v20
    :try_end_13e
    .catchall {:try_start_13d .. :try_end_13e} :catchall_14f

    .line 129
    :try_start_13e
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    :try_end_141
    .catchall {:try_start_13e .. :try_end_141} :catchall_14c

    .line 130
    nop

    .line 133
    const/4 v13, -0x1

    const/4 v15, 0x0

    move/from16 v12, v16

    :try_start_146
    invoke-static/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_14a

    goto :goto_14b

    :catchall_14a
    move-exception v0

    .line 130
    :goto_14b
    return v8

    .line 133
    :catchall_14c
    move-exception v0

    move-object v1, v0

    goto :goto_165

    .line 127
    :catchall_14f
    move-exception v0

    goto/16 :goto_cf

    :catchall_152
    move-exception v0

    move/from16 v16, v3

    move-wide v10, v6

    goto :goto_15a

    :catchall_157
    move-exception v0

    move/from16 v16, v12

    :goto_15a
    :try_start_15a
    monitor-exit v20
    :try_end_15b
    .catchall {:try_start_15a .. :try_end_15b} :catchall_15e

    :try_start_15b
    throw v0
    :try_end_15c
    .catchall {:try_start_15b .. :try_end_15c} :catchall_15c

    .line 133
    :catchall_15c
    move-exception v0

    goto :goto_163

    .line 127
    :catchall_15e
    move-exception v0

    goto :goto_15a

    .line 133
    :catchall_160
    move-exception v0

    move/from16 v16, v12

    :goto_163
    move-object v1, v0

    move v14, v13

    :goto_165
    if-ltz v14, :cond_170

    const/4 v13, -0x1

    const/4 v15, 0x0

    move/from16 v12, v16

    :try_start_16b
    invoke-static/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadata(JIIII)V
    :try_end_16e
    .catchall {:try_start_16b .. :try_end_16e} :catchall_16f

    goto :goto_170

    :catchall_16f
    move-exception v0

    .line 134
    :cond_170
    :goto_170
    throw v1

    .line 96
    :catch_171
    move-exception v0

    goto :goto_174

    :catch_173
    move-exception v0

    :goto_174
    const/16 v17, 0x0

    const-wide/16 v18, -0x1

    const-wide/16 v12, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x2

    const/16 v16, 0x0

    invoke-static/range {v10 .. v19}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return v3
.end method

.method private static dispatchReal(Ljava/lang/Object;Ljava/lang/Object;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V
    .registers 22

    .line 138
    move/from16 v6, p2

    move-object/from16 v8, p5

    move/from16 v9, p6

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 139
    invoke-static {v8, v6, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result v0

    .line 140
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_19

    invoke-static {v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v3

    if-eqz v3, :cond_19

    move v13, v1

    goto :goto_1a

    :cond_19
    move v13, v2

    .line 141
    :goto_1a
    if-nez v0, :cond_1e

    if-eqz v13, :cond_fc

    :cond_1e
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v3

    if-eqz v3, :cond_fc

    if-eqz v13, :cond_32

    .line 142
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v3

    if-nez v3, :cond_32

    goto/16 :goto_fc

    .line 147
    :cond_32
    if-eqz v0, :cond_38

    if-eqz v9, :cond_38

    move v10, v1

    goto :goto_39

    :cond_38
    move v10, v2

    .line 148
    :goto_39
    if-eqz v10, :cond_3e

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 150
    :cond_3e
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    :try_start_41
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayOrder(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)J

    move-result-wide v4

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    aget-wide v11, v0, v6

    cmp-long v0, v4, v11

    if-gez v0, :cond_4e

    goto :goto_4f

    :cond_4e
    move v1, v2

    :goto_4f
    monitor-exit v3
    :try_end_50
    .catchall {:try_start_41 .. :try_end_50} :catchall_f8

    .line 151
    if-eqz v1, :cond_68

    .line 153
    if-eqz v10, :cond_57

    invoke-static {v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    .line 154
    :cond_57
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    const-wide/16 v8, -0x1

    const-wide/16 v2, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x5

    move-wide/from16 v0, p3

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 157
    :cond_68
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v14

    .line 158
    :try_start_6b
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayOrder(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)J

    move-result-wide v11

    .line 159
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 160
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-wide/from16 v6, p3

    invoke-direct/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ZZJ)V

    move-object p0, v0

    .line 161
    invoke-static/range {p2 .. p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0

    if-nez v0, :cond_b7

    if-nez p6, :cond_b7

    .line 163
    if-eqz v13, :cond_91

    monitor-exit v14

    return-void

    .line 165
    :cond_91
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v0, v0, p2

    if-eqz v0, :cond_a1

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v0, v0, p2

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v0, v0, v11

    if-gez v0, :cond_a5

    :cond_a1
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aput-object p0, v0, p2

    .line 166
    :cond_a5
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v2, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x4

    move/from16 v6, p2

    move-wide/from16 v0, p3

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    monitor-exit v14

    return-void

    .line 168
    :cond_b7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    aput-wide v11, v0, p2

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aput-object v5, v0, p2

    .line 169
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->alignRecentNative(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aput-object p0, v0, p2

    .line 170
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v0, v0, p2

    if-eqz v0, :cond_df

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v0, v0, p2

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v0, v0, v11

    if-gtz v0, :cond_df

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WAITING_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v1, 0x0

    aput-object v1, v0, p2

    .line 171
    :cond_df
    monitor-exit v14
    :try_end_e0
    .catchall {:try_start_6b .. :try_end_e0} :catchall_f4

    .line 172
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    const-wide/16 v2, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x0

    move/from16 v6, p2

    move-wide/from16 v0, p3

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 173
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    .line 174
    return-void

    .line 171
    :catchall_f4
    move-exception v0

    move-object p0, v0

    :try_start_f6
    monitor-exit v14
    :try_end_f7
    .catchall {:try_start_f6 .. :try_end_f7} :catchall_f4

    throw p0

    .line 150
    :catchall_f8
    move-exception v0

    move-object p0, v0

    :try_start_fa
    monitor-exit v3
    :try_end_fb
    .catchall {:try_start_fa .. :try_end_fb} :catchall_f8

    throw p0

    .line 143
    :cond_fc
    :goto_fc
    invoke-static/range {p5 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayStamp(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    invoke-static/range {p5 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayReceived(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)J

    move-result-wide v8

    const-wide/16 v2, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x4

    move/from16 v6, p2

    move-wide/from16 v0, p3

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->trace(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void
.end method

.method private static invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 9

    .line 322
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 324
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_5
    const-string v2, "of.mediaserver.hz.HzMediaInfo"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 325
    const-string v3, "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "onMediaInfoChanged"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    aput-object v2, v6, v0

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 326
    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 327
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_27} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_27} :catch_2f
    .catchall {:try_start_5 .. :try_end_27} :catchall_2d

    .line 328
    nop

    .line 332
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 328
    return v5

    .line 332
    :catchall_2d
    move-exception p0

    goto :goto_43

    .line 329
    :catch_2f
    move-exception p0

    goto :goto_32

    :catch_31
    move-exception p0

    .line 330
    :goto_32
    :try_start_32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/16 p1, 0x1a

    invoke-static {p1, p0, v0, v0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_2d

    .line 331
    nop

    .line 332
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 331
    return v0

    .line 332
    :goto_43
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    throw p0
.end method

.method private static invokeTraced(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z
    .registers 30

    .line 308
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    .line 309
    sget v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 310
    sput-wide p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sput-wide p4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sput p6, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sput-object p7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-wide p8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    .line 312
    :try_start_14
    invoke-static/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 313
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

    .line 314
    nop

    .line 315
    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySequence:J

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayParent:J

    sput v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replaySource:I

    sput-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayAt:J

    .line 314
    return v0

    .line 315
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

    .line 318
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

    .line 319
    :catchall_1b
    move-exception v0

    :goto_1c
    nop

    .line 320
    return-void
.end method

.method static request(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    .registers 27

    .line 282
    move-object/from16 v2, p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 283
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 284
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

    .line 287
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

    .line 291
    nop

    .line 292
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 293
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

    .line 294
    :cond_6c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    .line 295
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object v0, v0, v5

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    .line 296
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    const-wide/16 v6, 0xbb8

    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_88
    .catchall {:try_start_35 .. :try_end_88} :catchall_d5

    .line 297
    :try_start_88
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_8d
    .catch Ljava/lang/RuntimeException; {:try_start_88 .. :try_end_8d} :catch_ac
    .catchall {:try_start_88 .. :try_end_8d} :catchall_d5

    .line 302
    nop

    .line 303
    :try_start_8e
    monitor-exit v3
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_d5

    .line 304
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

    .line 305
    const/16 v0, 0x18

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 306
    return-void

    .line 298
    :catch_ac
    move-exception v0

    .line 299
    :try_start_ad
    iput-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 300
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

    .line 301
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v8, v0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit v3

    return-void

    .line 303
    :catchall_d5
    move-exception v0

    monitor-exit v3
    :try_end_d7
    .catchall {:try_start_ad .. :try_end_d7} :catchall_d5

    throw v0

    .line 288
    :catch_d8
    move-exception v0

    goto :goto_db

    :catch_da
    move-exception v0

    .line 289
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

    .line 290
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v8, v0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void
.end method

.method static restoreForDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 16

    .line 178
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 179
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentCommitCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 181
    :cond_a
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 182
    :try_start_d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eq v0, p2, :cond_16

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->alignRecentNative(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    monitor-exit v1

    return-void

    .line 183
    :cond_16
    sput-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v0, v0, p1

    .line 184
    if-eqz v0, :cond_103

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    aget-wide v2, v2, p1

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_103

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aget-object v2, v2, p1

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v2, v3, :cond_32

    goto/16 :goto_103

    .line 185
    :cond_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_d .. :try_end_33} :catchall_105

    .line 186
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v1, :cond_102

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result v1

    if-nez v1, :cond_47

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 187
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayStamp(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    if-ne v1, v2, :cond_102

    :cond_47
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 188
    invoke-static {v1, p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentRestoreCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-nez v1, :cond_51

    goto/16 :goto_102

    .line 190
    :cond_51
    :try_start_51
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->source(Ljava/lang/Object;)I

    move-result v1

    if-ne v1, p1, :cond_ff

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    const-string v3, "isPlayState"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    new-array v4, v4, [Ljava/lang/Object;

    .line 191
    invoke-static {v2, v3, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->rawPlaying:Z
    :try_end_6e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_51 .. :try_end_6e} :catch_100
    .catch Ljava/lang/RuntimeException; {:try_start_51 .. :try_end_6e} :catch_100

    if-eq v1, v2, :cond_72

    goto/16 :goto_ff

    .line 192
    :cond_72
    nop

    .line 193
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 194
    :try_start_76
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v2, p3, :cond_f9

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object v2, v2, p1

    if-ne v2, v0, :cond_f9

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    aget-wide v2, v2, p1

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_f9

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aget-object v2, v2, p1

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v2, v3, :cond_93

    goto :goto_f9

    .line 197
    :cond_93
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    if-ne v2, v0, :cond_99

    monitor-exit v1

    return-void

    .line 198
    :cond_99
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    aput-object v3, v2, p1

    .line 199
    monitor-exit v1
    :try_end_a7
    .catchall {:try_start_76 .. :try_end_a7} :catchall_fb

    .line 200
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    .line 201
    invoke-static {v1, v2, v3, p3}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureNativeMetadataPause(Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    move-result-object v1

    .line 202
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    invoke-static {v2, p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentRestoreCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_f8

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    .line 203
    const-wide/16 v6, 0x0

    move v8, p1

    move-object v9, p3

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeTraced(Ljava/lang/Object;Ljava/lang/Object;JJILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)Z

    move-result p0

    if-nez p0, :cond_ca

    goto :goto_f8

    .line 204
    :cond_ca
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 205
    :try_start_cd
    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-eqz p1, :cond_f2

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->recentNativeStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p1, v9, :cond_f2

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RECENT_NATIVE:[Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    aget-object p1, p1, v8

    if-ne p1, v0, :cond_f2

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_ORDERS:[J

    aget-wide p1, p1, v8

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    cmp-long p1, p1, v2

    if-nez p1, :cond_f2

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aget-object p1, p1, v8

    iget-object p2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-ne p1, p2, :cond_f2

    .line 207
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->acceptNativeMetadataPause(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)V

    .line 208
    :cond_f2
    monitor-exit p0

    .line 209
    return-void

    .line 208
    :catchall_f4
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_f7
    .catchall {:try_start_cd .. :try_end_f7} :catchall_f4

    throw p1

    .line 203
    :cond_f8
    :goto_f8
    return-void

    .line 195
    :cond_f9
    :goto_f9
    :try_start_f9
    monitor-exit v1

    return-void

    .line 199
    :catchall_fb
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_fe
    .catchall {:try_start_f9 .. :try_end_fe} :catchall_fb

    throw p0

    .line 191
    :cond_ff
    :goto_ff
    return-void

    .line 192
    :catch_100
    move-exception v0

    return-void

    .line 188
    :cond_102
    :goto_102
    return-void

    .line 184
    :cond_103
    :goto_103
    :try_start_103
    monitor-exit v1

    return-void

    .line 185
    :catchall_105
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_108
    .catchall {:try_start_103 .. :try_end_108} :catchall_105

    throw p0
.end method

.method private static source(Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 86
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

    .line 43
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

    .line 45
    return-void
.end method

.method static traceGate(IIII)V
    .registers 35

    .line 48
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

    .line 49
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

    .line 50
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

    .line 51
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

    .line 49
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

    .line 53
    :catchall_69
    move-exception v0

    :goto_6a
    nop

    .line 54
    return-void
.end method
