.class public Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;
.super Ljava/lang/Object;
.source "SOAServiceHandlerThreadHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper$Holder;
    }
.end annotation


# instance fields
.field private isStart:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mHandlerThread:Landroid/os/HandlerThread;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->isStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 27
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ADASServiceThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->mHandlerThread:Landroid/os/HandlerThread;

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;
    .registers 1

    .line 23
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper$Holder;->access$000()Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getLooper()Landroid/os/Looper;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public start()V
    .registers 3

    .line 31
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->isStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_13

    .line 32
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->isStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 33
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    :cond_13
    return-void
.end method
