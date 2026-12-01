.class public final Lcom/hozonauto/sr/util/SrWorkerTiming;
.super Ljava/lang/Object;
.source "SrWorkerTiming.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static wrap(Ljava/lang/Runnable;J)Ljava/lang/Runnable;
    .registers 11

    .line 11
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    :goto_b
    move-wide v5, v0

    .line 12
    new-instance v2, Lcom/hozonauto/sr/util/SrWorkerTiming$1;

    move-object v7, p0

    move-wide v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/sr/util/SrWorkerTiming$1;-><init>(JJLjava/lang/Runnable;)V

    return-object v2
.end method
