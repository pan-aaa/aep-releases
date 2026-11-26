.class Lcom/hozonauto/multiwindow/collection/SteeringProbe$3;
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

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 126
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$200()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_5
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1100()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1208()J

    :cond_e
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1300()Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    move-result-object v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_61

    .line 127
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_38

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$200()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    :try_start_1c
    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$300(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v4

    if-eqz v4, :cond_2d

    iget-boolean v4, v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->configured:Z

    if-eqz v4, :cond_2d

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1400()Z

    move-result v4

    if-eqz v4, :cond_2d

    goto :goto_2e

    :cond_2d
    move v0, v2

    :goto_2e
    monitor-exit v3
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_35

    if-eqz v0, :cond_51

    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1500(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    goto :goto_51

    :catchall_35
    move-exception v0

    :try_start_36
    monitor-exit v3
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw v0

    .line 128
    :cond_38
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$200()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_3d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1100()Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1000()Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_4b

    :cond_4a
    move v0, v2

    :goto_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_5e

    if-eqz v0, :cond_51

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$900()V

    .line 129
    :cond_51
    :goto_51
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1600()V

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$1700()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 130
    return-void

    .line 128
    :catchall_5e
    move-exception v0

    :try_start_5f
    monitor-exit v1
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v0

    .line 126
    :catchall_61
    move-exception v1

    :try_start_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v1
.end method
