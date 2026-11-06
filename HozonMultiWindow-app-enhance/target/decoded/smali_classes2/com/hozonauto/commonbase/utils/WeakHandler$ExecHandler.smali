.class Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;
.super Landroid/os/Handler;
.source "WeakHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/utils/WeakHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExecHandler"
.end annotation


# instance fields
.field private final mBase:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/commonbase/utils/WeakHandler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/utils/WeakHandler;)V
    .locals 1

    .line 410
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 411
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;->mBase:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method constructor <init>(Lcom/hozonauto/commonbase/utils/WeakHandler;Landroid/os/Looper;)V
    .locals 0

    .line 415
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 416
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;->mBase:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 421
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/WeakHandler$ExecHandler;->mBase:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/utils/WeakHandler;

    if-eqz v0, :cond_1

    .line 423
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->access$000(Lcom/hozonauto/commonbase/utils/WeakHandler;)Landroid/os/Handler$Callback;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 424
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->access$000(Lcom/hozonauto/commonbase/utils/WeakHandler;)Landroid/os/Handler$Callback;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/os/Handler$Callback;->handleMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 426
    :cond_0
    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->handleMessage(Landroid/os/Message;)V

    :cond_1
    :goto_0
    return-void
.end method
