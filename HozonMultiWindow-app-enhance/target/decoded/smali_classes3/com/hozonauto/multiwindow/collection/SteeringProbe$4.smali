.class Lcom/hozonauto/multiwindow/collection/SteeringProbe$4;
.super Ljava/lang/Object;
.source "SteeringProbe.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/SteeringProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 133
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$200()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 134
    :try_start_5
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1800()J

    move-result-wide v1

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1900()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 135
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1100()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_32

    const-wide/16 v5, 0x0

    cmp-long v3, v1, v5

    if-lez v3, :cond_32

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1700()Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    if-nez v1, :cond_30

    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$2002(Z)Z

    :cond_30
    monitor-exit v0

    return-void

    .line 136
    :cond_32
    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$2002(Z)Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1100()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$2100()Ljava/lang/Runnable;

    move-result-object v1

    goto :goto_41

    :cond_40
    const/4 v1, 0x0

    .line 137
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_4a

    .line 138
    if-eqz v1, :cond_49

    :try_start_44
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_49

    :catchall_48
    move-exception v0

    .line 139
    :cond_49
    :goto_49
    return-void

    .line 137
    :catchall_4a
    move-exception v1

    :try_start_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    throw v1
.end method
