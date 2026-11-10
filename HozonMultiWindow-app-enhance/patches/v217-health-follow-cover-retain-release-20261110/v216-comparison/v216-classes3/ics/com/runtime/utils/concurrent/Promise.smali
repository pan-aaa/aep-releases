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
    .registers 3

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
    .registers 1

    .line 43
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/AbstractFuture;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/StackTraceElement;
    .registers 1

    .line 14
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_STACK:[Ljava/lang/StackTraceElement;

    return-object v0
.end method

.method private addListener0(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V
    .registers 4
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

    if-nez v0, :cond_7

    .line 468
    iput-object p1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    goto :goto_1a

    .line 469
    :cond_7
    instance-of v1, v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    if-eqz v1, :cond_11

    .line 470
    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    invoke-virtual {v0, p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->add(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    goto :goto_1a

    .line 472
    :cond_11
    new-instance v1, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBase;

    invoke-direct {v1, v0, p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;-><init>(Lics/com/runtime/utils/concurrent/FutureListenerBase;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    iput-object v1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    :goto_1a
    return-void
.end method

.method private await0(JZ)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 535
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-gtz v0, :cond_13

    .line 540
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result p1

    return p1

    :cond_13
    if-eqz p3, :cond_26

    .line 543
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_26

    .line 544
    :cond_1c
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 549
    :cond_26
    :goto_26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 550
    monitor-enter p0

    const/4 v0, 0x0

    move-wide v6, p1

    .line 554
    :goto_2d
    :try_start_2d
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v8

    if-nez v8, :cond_71

    cmp-long v8, v6, v2

    if-lez v8, :cond_71

    .line 555
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->incWaiters()V
    :try_end_3a
    .catchall {:try_start_2d .. :try_end_3a} :catchall_80

    const-wide/32 v8, 0xf4240

    .line 557
    :try_start_3d
    div-long v10, v6, v8

    rem-long/2addr v6, v8

    long-to-int v6, v6

    invoke-virtual {p0, v10, v11, v6}, Ljava/lang/Object;->wait(JI)V
    :try_end_44
    .catch Ljava/lang/InterruptedException; {:try_start_3d .. :try_end_44} :catch_4a
    .catchall {:try_start_3d .. :try_end_44} :catchall_48

    .line 565
    :try_start_44
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_80

    goto :goto_51

    :catchall_48
    move-exception p1

    goto :goto_6d

    :catch_4a
    move-exception v6

    if-nez p3, :cond_6c

    :try_start_4d
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_6a

    move v0, v1

    .line 568
    :goto_51
    :try_start_51
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v6
    :try_end_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_80

    if-eqz v6, :cond_62

    if-eqz v0, :cond_60

    .line 578
    :try_start_59
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :cond_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_59 .. :try_end_61} :catchall_8c

    return v1

    .line 573
    :cond_62
    :try_start_62
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6
    :try_end_66
    .catchall {:try_start_62 .. :try_end_66} :catchall_80

    sub-long/2addr v6, v4

    sub-long v6, p1, v6

    goto :goto_2d

    :catchall_6a
    move-exception p1

    goto :goto_82

    .line 560
    :cond_6c
    :try_start_6c
    throw v6
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_48

    .line 565
    :goto_6d
    :try_start_6d
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V

    .line 566
    throw p1

    .line 575
    :cond_71
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result p1
    :try_end_75
    .catchall {:try_start_6d .. :try_end_75} :catchall_80

    if-eqz v0, :cond_7e

    .line 578
    :try_start_77
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    :cond_7e
    monitor-exit p0

    return p1

    :catchall_80
    move-exception p1

    move v1, v0

    :goto_82
    if-eqz v1, :cond_8b

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 580
    :cond_8b
    throw p1

    :catchall_8c
    move-exception p1

    .line 581
    monitor-exit p0
    :try_end_8e
    .catchall {:try_start_77 .. :try_end_8e} :catchall_8c

    throw p1
.end method

.method private cause0(Ljava/lang/Object;)Ljava/lang/Throwable;
    .registers 5

    .line 114
    instance-of v0, p1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 117
    :cond_6
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    if-ne p1, v0, :cond_21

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

    if-eqz v0, :cond_1f

    return-object p1

    .line 122
    :cond_1f
    iget-object p1, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 124
    :cond_21
    check-cast p1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    iget-object p1, p1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    return-object p1
.end method

.method private declared-synchronized checkNotifyWaiters()Z
    .registers 2

    monitor-enter p0

    .line 508
    :try_start_1
    iget-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    if-lez v0, :cond_8

    .line 509
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 511
    :cond_8
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_11

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    monitor-exit p0

    return v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private decWaiters()V
    .registers 2

    .line 522
    iget-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    iput-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    return-void
.end method

.method private incWaiters()V
    .registers 4

    .line 515
    iget-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    const/16 v1, 0x7fff

    if-eq v0, v1, :cond_c

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    .line 518
    iput-short v0, p0, Lics/com/runtime/utils/concurrent/Promise;->waiters:S

    return-void

    .line 516
    :cond_c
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
    .registers 2

    .line 585
    instance-of v0, p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    if-eqz v0, :cond_e

    check-cast p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    iget-object p0, p0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    instance-of p0, p0, Ljava/util/concurrent/CancellationException;

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static isDone0(Ljava/lang/Object;)Z
    .registers 2

    if-eqz p0, :cond_8

    .line 589
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-eq p0, v0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static notifyListener0(Lics/com/runtime/utils/concurrent/Future;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V
    .registers 2

    .line 457
    :try_start_0
    invoke-interface {p1, p0}, Lics/com/runtime/utils/concurrent/FutureListenerBase;->operationComplete(Lics/com/runtime/utils/concurrent/Future;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception p0

    .line 459
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_8
    return-void
.end method

.method private notifyListeners()V
    .registers 1

    .line 413
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListenersNow()V

    return-void
.end method

.method private notifyListeners0(Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;)V
    .registers 5

    .line 447
    invoke-virtual {p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->listeners()[Lics/com/runtime/utils/concurrent/FutureListenerBase;

    move-result-object v0

    .line 448
    invoke-virtual {p1}, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, p1, :cond_13

    .line 450
    aget-object v2, v0, v1

    invoke-static {p0, v2}, Lics/com/runtime/utils/concurrent/Promise;->notifyListener0(Lics/com/runtime/utils/concurrent/Future;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_13
    return-void
.end method

.method private notifyListenersNow()V
    .registers 4

    .line 418
    monitor-enter p0

    .line 420
    :try_start_1
    iget-boolean v0, p0, Lics/com/runtime/utils/concurrent/Promise;->notifyingListeners:Z

    if-nez v0, :cond_35

    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    if-nez v0, :cond_a

    goto :goto_35

    :cond_a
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
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_37

    .line 428
    :goto_13
    instance-of v2, v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    if-eqz v2, :cond_1d

    .line 429
    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;

    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners0(Lics/com/runtime/utils/concurrent/FutureListenerBaseArray;)V

    goto :goto_22

    .line 431
    :cond_1d
    check-cast v0, Lics/com/runtime/utils/concurrent/FutureListenerBase;

    invoke-static {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListener0(Lics/com/runtime/utils/concurrent/Future;Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    .line 433
    :goto_22
    monitor-enter p0

    .line 434
    :try_start_23
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    if-nez v0, :cond_2c

    const/4 v0, 0x0

    .line 437
    iput-boolean v0, p0, Lics/com/runtime/utils/concurrent/Promise;->notifyingListeners:Z

    .line 438
    monitor-exit p0

    return-void

    .line 440
    :cond_2c
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    .line 441
    iput-object v1, p0, Lics/com/runtime/utils/concurrent/Promise;->listeners:Ljava/lang/Object;

    .line 442
    monitor-exit p0

    goto :goto_13

    :catchall_32
    move-exception v0

    monitor-exit p0
    :try_end_34
    .catchall {:try_start_23 .. :try_end_34} :catchall_32

    throw v0

    .line 421
    :cond_35
    :goto_35
    :try_start_35
    monitor-exit p0

    return-void

    :catchall_37
    move-exception v0

    .line 426
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_37

    throw v0
.end method

.method private setFailure0(Ljava/lang/Throwable;)Z
    .registers 4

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
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    if-nez p1, :cond_4

    .line 485
    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    :cond_4
    invoke-direct {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->setValue0(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private setValue0(Ljava/lang/Object;)Z
    .registers 4

    .line 493
    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    .line 494
    invoke-virtual {v0, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p1, 0x0

    return p1

    .line 495
    :cond_16
    :goto_16
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->checkNotifyWaiters()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 496
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners()V

    :cond_1f
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public bridge synthetic addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Future;
    .registers 2

    .line 14
    invoke-virtual {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Promise;

    return-object p0
.end method

.method public addListener(Lics/com/runtime/utils/concurrent/FutureListenerBase;)Lics/com/runtime/utils/concurrent/Promise;
    .registers 3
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
    :try_start_6
    invoke-direct {p0, p1}, Lics/com/runtime/utils/concurrent/Promise;->addListener0(Lics/com/runtime/utils/concurrent/FutureListenerBase;)V

    .line 133
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_14

    .line 135
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 136
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners()V

    :cond_13
    return-object p0

    :catchall_14
    move-exception p1

    .line 133
    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public await()Lics/com/runtime/utils/concurrent/Promise;
    .registers 3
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

    if-eqz v0, :cond_7

    return-object p0

    .line 195
    :cond_7
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_28

    .line 199
    monitor-enter p0

    .line 200
    :goto_e
    :try_start_e
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->isDone()Z

    move-result v0

    if-nez v0, :cond_23

    .line 201
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->incWaiters()V
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_25

    .line 203
    :try_start_17
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1e

    .line 205
    :try_start_1a
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V

    goto :goto_e

    :catchall_1e
    move-exception v0

    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->decWaiters()V

    .line 206
    throw v0

    .line 208
    :cond_23
    monitor-exit p0

    return-object p0

    :catchall_25
    move-exception v0

    monitor-exit p0
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_25

    throw v0

    .line 196
    :cond_28
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public await(JLjava/util/concurrent/TimeUnit;)Z
    .registers 4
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
    .registers 4

    .line 331
    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->RESULT_UPDATER:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v0, Lics/com/runtime/utils/concurrent/Promise;->CANCELLATION_CAUSE_HOLDER:Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 332
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->checkNotifyWaiters()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 333
    invoke-direct {p0}, Lics/com/runtime/utils/concurrent/Promise;->notifyListeners()V

    :cond_14
    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public get()Ljava/lang/Object;
    .registers 3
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

    if-nez v1, :cond_d

    .line 285
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->await()Lics/com/runtime/utils/concurrent/Promise;

    .line 286
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    .line 288
    :cond_d
    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    if-eq v0, v1, :cond_2a

    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-ne v0, v1, :cond_16

    goto :goto_2a

    .line 291
    :cond_16
    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->cause0(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_1d

    return-object v0

    .line 295
    :cond_1d
    instance-of v0, v1, Ljava/util/concurrent/CancellationException;

    if-eqz v0, :cond_24

    .line 296
    check-cast v1, Ljava/util/concurrent/CancellationException;

    throw v1

    .line 298
    :cond_24
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    invoke-direct {v0, v1}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_2a
    :goto_2a
    const/4 v0, 0x0

    return-object v0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 6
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

    if-nez v1, :cond_17

    .line 306
    invoke-virtual {p0, p1, p2, p3}, Lics/com/runtime/utils/concurrent/Promise;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 309
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    goto :goto_17

    .line 307
    :cond_11
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    invoke-direct {p1}, Ljava/util/concurrent/TimeoutException;-><init>()V

    throw p1

    .line 311
    :cond_17
    :goto_17
    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->SUCCESS:Ljava/lang/Object;

    if-eq v0, p1, :cond_34

    sget-object p1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-ne v0, p1, :cond_20

    goto :goto_34

    .line 314
    :cond_20
    invoke-direct {p0, v0}, Lics/com/runtime/utils/concurrent/Promise;->cause0(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_27

    return-object v0

    .line 318
    :cond_27
    instance-of p2, p1, Ljava/util/concurrent/CancellationException;

    if-eqz p2, :cond_2e

    .line 319
    check-cast p1, Ljava/util/concurrent/CancellationException;

    throw p1

    .line 321
    :cond_2e
    new-instance p2, Ljava/util/concurrent/ExecutionException;

    invoke-direct {p2, p1}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_34
    :goto_34
    const/4 p1, 0x0

    return-object p1
.end method

.method public isCancelled()Z
    .registers 2

    .line 342
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    invoke-static {v0}, Lics/com/runtime/utils/concurrent/Promise;->isCancelled0(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isDone()Z
    .registers 2

    .line 347
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    invoke-static {v0}, Lics/com/runtime/utils/concurrent/Promise;->isDone0(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isSuccess()Z
    .registers 3

    .line 83
    iget-object v0, p0, Lics/com/runtime/utils/concurrent/Promise;->result:Ljava/lang/Object;

    if-eqz v0, :cond_e

    .line 84
    sget-object v1, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-eq v0, v1, :cond_e

    instance-of v0, v0, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public setError(Ljava/lang/Throwable;)Lics/com/runtime/utils/concurrent/Promise;
    .registers 5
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

    if-eqz v0, :cond_7

    return-object p0

    .line 64
    :cond_7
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
    .registers 4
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

    if-eqz p1, :cond_7

    return-object p0

    .line 51
    :cond_7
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
    .registers 2

    .line 374
    invoke-virtual {p0}, Lics/com/runtime/utils/concurrent/Promise;->toStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected toStringBuilder()Ljava/lang/StringBuilder;
    .registers 5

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

    if-ne v1, v2, :cond_28

    const-string v1, "(success)"

    .line 385
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5b

    .line 386
    :cond_28
    sget-object v2, Lics/com/runtime/utils/concurrent/Promise;->UNCANCELLABLE:Ljava/lang/Object;

    if-ne v1, v2, :cond_32

    const-string v1, "(uncancellable)"

    .line 387
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5b

    .line 388
    :cond_32
    instance-of v2, v1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    const/16 v3, 0x29

    if-eqz v2, :cond_48

    const-string v2, "(failure: "

    .line 389
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;

    iget-object v1, v1, Lics/com/runtime/utils/concurrent/Promise$CauseHolder;->cause:Ljava/lang/Throwable;

    .line 390
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 391
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5b

    :cond_48
    if-eqz v1, :cond_56

    const-string v2, "(success: "

    .line 393
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 395
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5b

    :cond_56
    const-string v1, "(incomplete)"

    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5b
    return-object v0
.end method
