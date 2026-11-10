.class Lcom/hozonauto/commonbase/task/TaskProxy$Holder;
.super Ljava/lang/Object;
.source "TaskProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/task/TaskProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final sBackgroundHandler:Landroid/os/Handler;

.field private static final sBizUIHandler:Landroid/os/Handler;

.field private static final sMainHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->sMainHandler:Landroid/os/Handler;

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager;->getInstance()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/commonbase/task/LooperType;->BizUILooper:Lcom/hozonauto/commonbase/task/LooperType;

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/task/TaskManager;->getLooper(Lcom/hozonauto/commonbase/task/LooperType;)Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->sBizUIHandler:Landroid/os/Handler;

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager;->getInstance()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/commonbase/task/LooperType;->CommonBackGroundLooper:Lcom/hozonauto/commonbase/task/LooperType;

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/task/TaskManager;->getLooper(Lcom/hozonauto/commonbase/task/LooperType;)Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->sBackgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000()Landroid/os/Handler;
    .registers 1

    .line 31
    sget-object v0, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->sBackgroundHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .registers 1

    .line 31
    sget-object v0, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->sMainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 31
    sget-object v0, Lcom/hozonauto/commonbase/task/TaskProxy$Holder;->sBizUIHandler:Landroid/os/Handler;

    return-object v0
.end method
