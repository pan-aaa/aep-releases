.class public Lcom/hozonauto/commonbase/utils/ThreadUtils;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# static fields
.field static handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 14
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/commonbase/utils/ThreadUtils;->handler:Landroid/os/Handler;

    return-void
.end method

.method public static removeCallbacks(Ljava/lang/Runnable;)V
    .registers 2

    .line 53
    sget-object v0, Lcom/hozonauto/commonbase/utils/ThreadUtils;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static runOnMainThread(Ljava/lang/Runnable;)V
    .registers 2

    .line 22
    sget-object v0, Lcom/hozonauto/commonbase/utils/ThreadUtils;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static runOnMainThread(Ljava/lang/Runnable;J)V
    .registers 4

    .line 32
    sget-object v0, Lcom/hozonauto/commonbase/utils/ThreadUtils;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
