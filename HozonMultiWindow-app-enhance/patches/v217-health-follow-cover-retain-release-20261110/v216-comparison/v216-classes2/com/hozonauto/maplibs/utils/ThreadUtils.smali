.class public Lcom/hozonauto/maplibs/utils/ThreadUtils;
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

    sput-object v0, Lcom/hozonauto/maplibs/utils/ThreadUtils;->handler:Landroid/os/Handler;

    return-void
.end method

.method public static post(Ljava/lang/Runnable;)V
    .registers 3

    const-wide/16 v0, 0x0

    .line 36
    invoke-static {p0, v0, v1}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static post(Ljava/lang/Runnable;J)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 43
    :cond_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_17

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_17

    .line 44
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_1c

    .line 46
    :cond_17
    sget-object v0, Lcom/hozonauto/maplibs/utils/ThreadUtils;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1c
    return-void
.end method

.method public static removeCallbacks(Ljava/lang/Runnable;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    .line 54
    :cond_3
    sget-object v0, Lcom/hozonauto/maplibs/utils/ThreadUtils;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
