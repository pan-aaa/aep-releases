.class public final Lcom/hozonauto/commonbase/task/TaskProxy;
.super Ljava/lang/Object;
.source "TaskProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/task/TaskProxy$Task;,
        Lcom/hozonauto/commonbase/task/TaskProxy$Holder;
    }
.end annotation


# static fields
.field private static final sDisposableMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Runnable;",
            "Lio/reactivex/disposables/Disposable;",
            ">;"
        }
    .end annotation
.end field

.field private static final sExecutorService:Ljava/util/concurrent/ExecutorService;

.field private static final sScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskProxy;->sDisposableMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager;->getInstance()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Scheduled:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/task/TaskManager;->getExecutorService(Lcom/hozonauto/commonbase/task/ExecutorServiceType;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ScheduledExecutorService;

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskProxy;->sScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 29
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager;->getInstance()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->TaskProxy:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/task/TaskManager;->getExecutorService(Lcom/hozonauto/commonbase/task/ExecutorServiceType;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskProxy;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$300()Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 23
    sget-object v0, Lcom/hozonauto/commonbase/task/TaskProxy;->sDisposableMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static cancel(Ljava/lang/Runnable;)V
    .registers 2

    if-eqz p0, :cond_15

    .line 143
    sget-object v0, Lcom/hozonauto/commonbase/task/TaskProxy;->sDisposableMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/reactivex/disposables/Disposable;

    if-eqz p0, :cond_15

    .line 144
    invoke-interface {p0}, Lio/reactivex/disposables/Disposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_15

    .line 145
    invoke-interface {p0}, Lio/reactivex/disposables/Disposable;->dispose()V

    :cond_15
    return-void
.end method

.method public static execute(Ljava/lang/Runnable;)V
    .registers 4

    .line 99
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->execute(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V

    return-void
.end method

.method public static execute(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    .registers 7

    if-nez p0, :cond_3

    return-void

    .line 113
    :cond_3
    new-instance v0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;-><init>(ILjava/lang/Runnable;)V

    const-wide/16 v1, 0x0

    cmp-long p0, p1, v1

    if-gtz p0, :cond_16

    .line 116
    sget-object p0, Lcom/hozonauto/commonbase/task/TaskProxy;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p0

    goto :goto_1c

    .line 118
    :cond_16
    sget-object p0, Lcom/hozonauto/commonbase/task/TaskProxy;->sScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {p0, v0, p1, p2, p3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p0

    .line 120
    :goto_1c
    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;->setFuture(Ljava/util/concurrent/Future;)V

    return-void
.end method

.method public static post(Ljava/lang/Runnable;)V
    .registers 3

    const-wide/16 v0, 0x0

    .line 57
    invoke-static {p0, v0, v1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static post(Ljava/lang/Runnable;J)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 71
    :cond_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_17

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_17

    .line 72
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_24

    .line 74
    :cond_17
    new-instance v0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;-><init>(ILjava/lang/Runnable;)V

    .line 75
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->access$100()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_24
    return-void
.end method

.method public static postBackgroundTask(Ljava/lang/Runnable;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    .line 47
    :cond_3
    new-instance v0, Lcom/hozonauto/commonbase/task/TaskProxy$Task;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/hozonauto/commonbase/task/TaskProxy$Task;-><init>(ILjava/lang/Runnable;)V

    .line 48
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->access$000()Landroid/os/Handler;

    move-result-object p0

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
