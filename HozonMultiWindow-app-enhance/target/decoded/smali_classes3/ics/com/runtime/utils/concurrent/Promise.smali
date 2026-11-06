.class public Lics/com/runtime/utils/concurrent/Promise;
.super Lics/com/runtime/utils/concurrent/AbstractFuture;
.source "Promise.java"

# interfaces
.implements Lics/com/runtime/utils/concurrent/IPromise;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;,
        Lics/com/runtime/utils/concurrent/Promise$CauseHolder;,
        Lics/com/runtime/utils/concurrent/Promise$LeanCancellationException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Lics/com/runtime/utils/concurrent/AbstractFuture<",
        "TV;>;",
        "Lics/com/runtime/utils/concurrent/IPromise<",
        "TV;>;"
    }
.end annotation


# static fields
.field private static final CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

.field private static final CANCELLATION_STACK:[Ljava/lang/StackTraceElement;

.field private static final RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lics/com/runtime/utils/concurrent/Promise;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUCCESS:Ljava/lang/Object;

.field private static final UNCANCELLABLE:Ljava/lang/Object;


# instance fields
.field private listeners:Ljava/lang/Object;

.field private notifyingListeners:Z

.field private volatile result:Ljava/lang/Object;

.field private waiters:S


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 16
    const-class v0, Lics/com/runtime/utils/concurrent/Promise;

    const-class v1, Ljava/lang/Object;

    const-string v2, "result"

    .line 17
    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 18
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    .line 20
    new-instance v0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const-class v1, Lics/com/runtime/utils/concurrent/Promise;

    const-string v2, "cancel(...)"

    .line 21
    invoke-static {v1, v2}, Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;->newInstance(Ljava/lang/Class;Ljava/lang/String;)Lics/com/runtime/utils/concurrent/Promise$StacklessCancellationException;

    move-result-object v1

    invoke-direct {v0, v1}, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;-><init>(Ljava/lang/Throwable;)V

    sput-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    .line 22
    iget-object v0, v0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    sput-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_STACK:[Ljava/lang/StackTraceElement;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/AbstractFuture;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/StackTraceElement;
    .locals 1

    .line 14
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_STACK:[Ljava/lang/StackTraceElement;

    return-object v0
.end method

.method private addListener0(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "-TV;>;>;)V"
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 468
    iput-object p1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    goto :goto_0

    .line 469
    :cond_0
    instance-of v1, v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    if-eqz v1, :cond_1

    .line 470
    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    invoke-virtual {v0, p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->add(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    goto :goto_0

    .line 472
    :cond_1
    new-instance v1, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBase;

    invoke-direct {v1, v0, p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;-><init>(Lics/com/runtime/utils/concurrent/FutureListenerBase;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    iput-object v1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private await0(JZ)Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 535
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-gtz v0, :cond_1

    .line 540
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result p1

    return p1

    :cond_1
    if-eqz p3, :cond_3

    .line 543
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 544
    :cond_2
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 549
    :cond_3
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 550
    monitor-enter p0

    const/4 v0, 0x0

    move-wide v6, p1

    .line 554
    :goto_1
    :try_start_0
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v8

    if-nez v8, :cond_7

    cmp-long v8, v6, v2

    if-lez v8, :cond_7

    .line 555
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->incWaiters()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-wide/32 v8, 0xf4240

    .line 557
    :try_start_1
    div-long v10, v6, v8

    rem-long/2addr v6, v8

    long-to-int v6, v6

    invoke-virtual {p0, v10, v11, v6}, Ljava/lang/Object;->wait(JI)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 565
    :try_start_2
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception v6

    if-nez p3, :cond_6

    :try_start_3
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move v0, v1

    .line 568
    :goto_2
    :try_start_4
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v6, :cond_5

    if-eqz v0, :cond_4

    .line 578
    :try_start_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return v1

    .line 573
    :cond_5
    :try_start_6
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    sub-long/2addr v6, v4

    sub-long v6, p1, v6

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_4

    .line 560
    :cond_6
    :try_start_7
    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 565
    :goto_3
    :try_start_8
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V

    .line 566
    throw p1

    .line 575
    :cond_7
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v0, :cond_8

    .line 578
    :try_start_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    :cond_8
    monitor-exit p0

    return p1

    :catchall_2
    move-exception p1

    move v1, v0

    :goto_4
    if-eqz v1, :cond_9

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 580
    :cond_9
    throw p1

    :catchall_3
    move-exception p1

    .line 581
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    throw p1
.end method

.method private cause0(Ljava/lang/Object;)Ljava/lang/Throwable;
    .locals 3

    .line 114
    instance-of v0, p1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 117
    :cond_0
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    if-ne p1, v0, :cond_2

    .line 118
    new-instance p1, Lics/com/runtime/utils/concurrent/Promise$LeanCancellationException;

    invoke-direct {p1, v1}, Lics/com/runtime/utils/concurrent/Promise$LeanCancellationException;-><init>(Lics/com/runtime/utils/concurrent/Promise$1;)V

    .line 119
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    new-instance v2, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    invoke-direct {v2, p1}, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    .line 122
    :cond_1
    iget-object p1, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 124
    :cond_2
    check-cast p1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    iget-object p1, p1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    return-object p1
.end method

.method private declared-synchronized checkNotifyWaiters()Z
    .locals 1

    monitor-enter p0

    .line 508
    :try_start_0
    iget-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    if-lez v0, :cond_0

    .line 509
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 511
    :cond_0
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private decWaiters()V
    .locals 1

    .line 522
    iget-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    iput-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    return-void
.end method

.method private incWaiters()V
    .locals 3

    .line 515
    iget-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    const/16 v1, 0x7fff

    if-eq v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    .line 518
    iput-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    return-void

    .line 516
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "too many waiters: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static isCancelled0(Ljava/lang/Object;)Z
    .locals 1

    .line 585
    instance-of v0, p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    if-eqz v0, :cond_0

    check-cast p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    iget-object p0, p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    instance-of p0, p0, Ljava/util/concurrent/CancellationException;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isDone0(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 589
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static notifyListener0(Lics/com/runtime/utils/concurrent/Future;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V
    .locals 0

    .line 457
    :try_start_0
    invoke-interface {p1, p0}, Lics/com/runtime/utils/concurrent/FutureListenerBase;->operationComplete(Lics/com/runtime/utils/concurrent/Future;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 459
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private notifyListeners()V
    .locals 0

    .line 413
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListenersNow()V

    return-void
.end method

.method private notifyListeners0(Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;)V
    .locals 3

    .line 447
    invoke-virtual {p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->listeners()[Lics/com/runtime/utils/concurrent/FutureListenerBase;

    move-result-object v0

    .line 448
    invoke-virtual {p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 450
    aget-object v2, v0, v1

    invoke-static {p0, v2}, Lics/com/runtime/utils/concurrent/Promise;->notifyListener0(Lics/com/runtime/utils/concurrent/Future;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyListenersNow()V
    .locals 3

    .line 418
    monitor-enter p0

    .line 420
    :try_start_0
    iget-boolean v0, p0, Lics/com/runtime/utils/concurrent/Promise;->notifyingListeners:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x1

    .line 423
    iput-boolean v0, p0, Lics/com/runtime/utils/concurrent/Promise;->notifyingListeners:Z

    .line 424
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 425
    iput-object v1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    .line 426
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 428
    :goto_0
    instance-of v2, v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    if-eqz v2, :cond_1

    .line 429
    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners0(Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;)V

    goto :goto_1

    .line 431
    :cond_1
    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBase;

    invoke-static {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListener0(Lics/com/runtime/utils/concurrent/Future;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    .line 433
    :goto_1
    monitor-enter p0

    .line 434
    :try_start_1
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 437
    iput-boolean v0, p0, Lics/com/runtime/utils/concurrent/Promise;->notifyingListeners:Z

    .line 438
    monitor-exit p0

    return-void

    .line 440
    :cond_2
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    .line 441
    iput-object v1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    .line 442
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 421
    :cond_3
    :goto_2
    :try_start_2
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    .line 426
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private setFailure0(Ljava/lang/Throwable;)Z
    .locals 2

    .line 489
    new-instance v0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const-string v1, "cause"

    invoke-static {p1, v1}, Lics/com/runtime/utils/CheckUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, p1}, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;-><init>(Ljava/lang/Throwable;)V

    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->setValue0(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private setSuccess0(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 485
    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    :cond_0
    invoke-direct {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->setValue0(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private setValue0(Ljava/lang/Object;)Z
    .locals 2

    .line 493
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    .line 494
    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 495
    :cond_1
    :goto_0
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->checkNotifyWaiters()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 496
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners()V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public bridge synthetic addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Future;
    .locals 0

    .line 14
    invoke-virtual {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Promise;

    return-object p0
.end method

.method public addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Promise;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lics/com/runtime/utils/concurrent/FutureListenerBase<",
            "+",
            "Lics/com/runtime/utils/concurrent/Future<",
            "-TV;>;>;)",
            "Lics/com/runtime/utils/concurrent/Promise<",
            "TV;>;"
        }
    .end annotation

    const-string v0, "listener"

    .line 129
    invoke-static {p1, v0}, Lics/com/runtime/utils/CheckUtil;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 131
    monitor-enter p0

    .line 132
    :try_start_0
    invoke-direct {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->addListener0(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    .line 133
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 136
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners()V

    :cond_0
    return-object p0

    :catchall_0
    move-exception p1

    .line 133
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public await()Lics/com/runtime/utils/concurrent/Promise;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lics/com/runtime/utils/concurrent/Promise<",
            "TV;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 191
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 195
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_2

    .line 199
    monitor-enter p0

    .line 200
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v0

    if-nez v0, :cond_1

    .line 201
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->incWaiters()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 203
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 205
    :try_start_2
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V

    .line 206
    throw v0

    .line 208
    :cond_1
    monitor-exit p0

    return-object p0

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 196
    :cond_2
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public await(JLjava/util/concurrent/TimeUnit;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 242
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide p1

    const/4 p3, 0x1

    invoke-direct {p0, p1, p2, p3}, Lics/com/runtime/utils/concurrent/Promise;->await0(JZ)Z

    move-result p1

    return p1
.end method

.method public cancel(Z)Z
    .locals 2

    .line 331
    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 332
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->checkNotifyWaiters()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 333
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners()V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public get()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    .line 283
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 284
    invoke-static {v0}, Lics/com/runtime/utils/concurrent/Promise;->isDone0(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 285
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->await()Lics/com/runtime/utils/concurrent/Promise;

    .line 286
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 288
    :cond_0
    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    if-eq v0, v1, :cond_4

    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 291
    :cond_1
    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->cause0(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    .line 295
    :cond_2
    instance-of v0, v1, Ljava/util/concurrent/CancellationException;

    if-eqz v0, :cond_3

    .line 296
    check-cast v1, Ljava/util/concurrent/CancellationException;

    throw v1

    .line 298
    :cond_3
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    invoke-direct {v0, v1}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_4
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 304
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 305
    invoke-static {v0}, Lics/com/runtime/utils/concurrent/Promise;->isDone0(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 306
    invoke-virtual {p0, p1, p2, p3}, Lics/com/runtime/utils/concurrent/Promise;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 309
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    goto :goto_0

    .line 307
    :cond_0
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    invoke-direct {p1}, Ljava/util/concurrent/TimeoutException;-><init>()V

    throw p1

    .line 311
    :cond_1
    :goto_0
    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    if-eq v0, p1, :cond_5

    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-ne v0, p1, :cond_2

    goto :goto_1

    .line 314
    :cond_2
    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->cause0(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_3

    return-object v0

    .line 318
    :cond_3
    instance-of p2, p1, Ljava/util/concurrent/CancellationException;

    if-eqz p2, :cond_4

    .line 319
    check-cast p1, Ljava/util/concurrent/CancellationException;

    throw p1

    .line 321
    :cond_4
    new-instance p2, Ljava/util/concurrent/ExecutionException;

    invoke-direct {p2, p1}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_5
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public isCancelled()Z
    .locals 1

    .line 342
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    invoke-static {v0}, Lics/com/runtime/utils/concurrent/Promise;->isCancelled0(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isDone()Z
    .locals 1

    .line 347
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    invoke-static {v0}, Lics/com/runtime/utils/concurrent/Promise;->isDone0(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isSuccess()Z
    .locals 2

    .line 83
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 84
    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    instance-of v0, v0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setError(Ljava/lang/Throwable;)Lics/com/runtime/utils/concurrent/Promise;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lics/com/runtime/utils/concurrent/Promise<",
            "TV;>;"
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->setFailure0(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 64
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "complete already: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setValue(Ljava/lang/Object;)Lics/com/runtime/utils/concurrent/Promise;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lics/com/runtime/utils/concurrent/Promise<",
            "TV;>;"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->setSuccess0(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    .line 51
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "complete already: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 374
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->toStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected toStringBuilder()Ljava/lang/StringBuilder;
    .locals 4

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 379
    invoke-static {p0}, Lics/com/runtime/utils/StringUtil;->simpleClassName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    iget-object v1, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 384
    sget-object v2, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    if-ne v1, v2, :cond_0

    const-string v1, "(success)"

    .line 385
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 386
    :cond_0
    sget-object v2, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-ne v1, v2, :cond_1

    const-string v1, "(uncancellable)"

    .line 387
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 388
    :cond_1
    instance-of v2, v1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const/16 v3, 0x29

    if-eqz v2, :cond_2

    const-string v2, "(failure: "

    .line 389
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    iget-object v1, v1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    .line 390
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 391
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    const-string v2, "(success: "

    .line 393
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 395
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const-string v1, "(incomplete)"

    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    return-object v0
.end method
