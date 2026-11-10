.class public Lcom/hozonauto/commonbase/task/TaskManager;
.super Ljava/lang/Object;
.source "TaskManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/task/TaskManager$Holder;
    }
.end annotation


# static fields
.field private static final CPU_COUNT:I

.field private static final MAXIMUM_POOL_SIZE:I


# instance fields
.field private final mExecutorServiceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/hozonauto/commonbase/task/ExecutorServiceType;",
            "Ljava/util/concurrent/ExecutorService;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandlerThreadMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/hozonauto/commonbase/task/LooperType;",
            "Landroid/os/HandlerThread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lcom/hozonauto/commonbase/task/TaskManager;->CPU_COUNT:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    .line 24
    sput v0, Lcom/hozonauto/commonbase/task/TaskManager;->MAXIMUM_POOL_SIZE:I

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/task/TaskManager;->mHandlerThreadMap:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/task/TaskManager;->mExecutorServiceMap:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/commonbase/task/TaskManager$1;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/hozonauto/commonbase/task/TaskManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/task/TaskManager;
    .registers 1

    .line 39
    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager$Holder;->access$100()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getExecutorService(Lcom/hozonauto/commonbase/task/ExecutorServiceType;)Ljava/util/concurrent/ExecutorService;
    .registers 11

    .line 58
    iget-object v0, p0, Lcom/hozonauto/commonbase/task/TaskManager;->mExecutorServiceMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_b

    return-object v0

    .line 62
    :cond_b
    sget-object v1, Lcom/hozonauto/commonbase/task/TaskManager$1;->$SwitchMap$com$hozonauto$commonbase$task$ExecutorServiceType:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_84

    goto :goto_7d

    .line 89
    :pswitch_18
    new-instance v0, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v1, "Track"

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    goto :goto_7d

    :pswitch_24
    const/4 v0, 0x2

    .line 86
    new-instance v1, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v2, "Search"

    invoke-direct {v1, v2}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    goto :goto_7d

    .line 76
    :pswitch_31
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x3

    const v3, 0x7fffffff

    const-wide/16 v4, 0x1e

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    sget v1, Lcom/hozonauto/commonbase/task/TaskManager;->MAXIMUM_POOL_SIZE:I

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v1, "Task"

    invoke-direct {v8, v1}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    goto :goto_7d

    .line 73
    :pswitch_4e
    new-instance v0, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v1, "Schedule"

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    goto :goto_7d

    .line 70
    :pswitch_5a
    new-instance v0, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v1, "NavCtl"

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    goto :goto_7d

    .line 67
    :pswitch_66
    new-instance v0, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v1, "Adas"

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    goto :goto_7d

    .line 64
    :pswitch_72
    new-instance v0, Lcom/hozonauto/commonbase/task/MapThreadFactory;

    const-string v1, "Cache"

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/task/MapThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 94
    :goto_7d
    iget-object v1, p0, Lcom/hozonauto/commonbase/task/TaskManager;->mExecutorServiceMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_72
        :pswitch_66
        :pswitch_5a
        :pswitch_4e
        :pswitch_31
        :pswitch_24
        :pswitch_18
    .end packed-switch
.end method

.method public getLooper(Lcom/hozonauto/commonbase/task/LooperType;)Landroid/os/Looper;
    .registers 4

    .line 47
    iget-object v0, p0, Lcom/hozonauto/commonbase/task/TaskManager;->mHandlerThreadMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/HandlerThread;

    if-eqz v0, :cond_f

    .line 49
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    return-object p1

    .line 51
    :cond_f
    new-instance v0, Landroid/os/HandlerThread;

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/task/LooperType;->getThreadName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 53
    iget-object v1, p0, Lcom/hozonauto/commonbase/task/TaskManager;->mHandlerThreadMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    return-object p1
.end method
