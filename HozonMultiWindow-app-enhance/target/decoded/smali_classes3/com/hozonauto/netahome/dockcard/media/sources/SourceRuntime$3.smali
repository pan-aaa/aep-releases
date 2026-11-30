.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;
.super Ljava/lang/Object;
.source "SourceRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 472
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1500()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 473
    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1600()[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    move-result-object v1

    invoke-virtual {v1}, [Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1600()[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 474
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_ad

    .line 477
    const/4 v0, 0x0

    move v2, v0

    :goto_1a
    const/4 v4, 0x1

    :try_start_1b
    array-length v5, v1

    if-ge v2, v5, :cond_51

    .line 478
    nop

    .line 479
    const/4 v5, -0x1

    move v6, v0

    :goto_21
    array-length v7, v1

    if-ge v6, v7, :cond_42

    aget-object v7, v1, v6

    if-eqz v7, :cond_3f

    if-ltz v5, :cond_3e

    aget-object v7, v1, v6

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    aget-object v9, v1, v5

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    cmp-long v7, v7, v9

    if-lez v7, :cond_3f

    .line 480
    :cond_3e
    move v5, v6

    .line 479
    :cond_3f
    add-int/lit8 v6, v6, 0x1

    goto :goto_21

    .line 481
    :cond_42
    if-gez v5, :cond_45

    goto :goto_51

    .line 482
    :cond_45
    aget-object v6, v1, v5

    aput-object v3, v1, v5

    .line 483
    iget-object v5, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->delivery:Ljava/lang/Runnable;

    invoke-interface {v5}, Ljava/lang/Runnable;->run()V
    :try_end_4e
    .catchall {:try_start_1b .. :try_end_4e} :catchall_7f

    .line 477
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 486
    :cond_51
    :goto_51
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1500()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 487
    nop

    .line 488
    :try_start_57
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1600()[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    move-result-object v2

    array-length v3, v2

    move v5, v0

    :goto_5d
    if-ge v5, v3, :cond_67

    aget-object v6, v2, v5

    if-eqz v6, :cond_64

    goto :goto_68

    :cond_64
    add-int/lit8 v5, v5, 0x1

    goto :goto_5d

    :cond_67
    move v4, v0

    .line 489
    :goto_68
    if-eqz v4, :cond_76

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$900()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1700()Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_79

    :cond_76
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1802(Z)Z

    .line 490
    :goto_79
    monitor-exit v1

    .line 491
    nop

    .line 492
    return-void

    .line 490
    :catchall_7c
    move-exception v0

    monitor-exit v1
    :try_end_7e
    .catchall {:try_start_57 .. :try_end_7e} :catchall_7c

    throw v0

    .line 486
    :catchall_7f
    move-exception v1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1500()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 487
    nop

    .line 488
    :try_start_86
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1600()[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    move-result-object v3

    array-length v5, v3

    move v6, v0

    :goto_8c
    if-ge v6, v5, :cond_96

    aget-object v7, v3, v6

    if-eqz v7, :cond_93

    goto :goto_97

    :cond_93
    add-int/lit8 v6, v6, 0x1

    goto :goto_8c

    :cond_96
    move v4, v0

    .line 489
    :goto_97
    if-eqz v4, :cond_a5

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$900()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1700()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a8

    :cond_a5
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1802(Z)Z

    .line 490
    :goto_a8
    monitor-exit v2
    :try_end_a9
    .catchall {:try_start_86 .. :try_end_a9} :catchall_aa

    .line 491
    throw v1

    .line 490
    :catchall_aa
    move-exception v0

    :try_start_ab
    monitor-exit v2
    :try_end_ac
    .catchall {:try_start_ab .. :try_end_ac} :catchall_aa

    throw v0

    .line 474
    :catchall_ad
    move-exception v1

    :try_start_ae
    monitor-exit v0
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_ad

    throw v1
.end method
