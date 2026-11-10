.class public Lcom/hozonauto/libs/carmanager/utils/RunUtils;
.super Ljava/lang/Object;
.source "RunUtils.java"


# static fields
.field private static final executorService:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 10
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    new-instance v1, Lcom/hozonauto/libs/carmanager/utils/RunUtils$1;

    invoke-direct {v1}, Lcom/hozonauto/libs/carmanager/utils/RunUtils$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/libs/carmanager/utils/RunUtils;->executorService:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static async(Ljava/lang/Runnable;)V
    .registers 2

    .line 22
    sget-object v0, Lcom/hozonauto/libs/carmanager/utils/RunUtils;->executorService:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
