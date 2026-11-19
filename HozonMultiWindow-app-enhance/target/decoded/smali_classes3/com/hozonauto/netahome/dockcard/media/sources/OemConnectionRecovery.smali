.class public final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;
.super Ljava/lang/Object;
.source "OemConnectionRecovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connected;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Refresh;
    }
.end annotation


# static fields
.field private static final COMMON:Ljava/lang/String; = "mIMediaSourceCommonCMDAidlInterface"

.field private static final GLOBAL_FIELDS:[Ljava/lang/String;

.field private static final HOST:Ljava/lang/String; = "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final REFRESH:Ljava/lang/Runnable;

.field private static volatile active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

.field private static volatile connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

.field private static nextGeneration:J

.field private static origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 14
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    .line 16
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Refresh;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Refresh;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->REFRESH:Ljava/lang/Runnable;

    .line 17
    const-string v0, "qqRepeatMode"

    const-string v1, "netEaseRepeatMode"

    const-string v2, "mBtConnectState"

    const-string v3, "mUsbConnectState"

    const-string v4, "usbRepeatMode"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->GLOBAL_FIELDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acceptConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V
    .registers 5

    .line 124
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 125
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-ne v0, p0, :cond_4e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_4e

    .line 126
    :cond_e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    .line 128
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_22

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez v3, :cond_22

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_22

    .line 129
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->fresh:Z

    .line 130
    :cond_22
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->globalStarted:Z

    if-nez v0, :cond_4a

    .line 131
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->globalStarted:Z

    .line 133
    :try_start_28
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result v0

    if-nez v0, :cond_2f

    return-void

    .line 134
    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 136
    const-string v2, "mBtConnectState"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 137
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$1;)V

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->queue(Ljava/lang/Object;Ljava/lang/Runnable;)V
    :try_end_47
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_28 .. :try_end_47} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_47} :catch_48

    goto :goto_49

    .line 139
    :catch_48
    move-exception p0

    :goto_49
    nop

    .line 141
    :cond_4a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->capture()V

    .line 142
    return-void

    .line 125
    :cond_4e
    :goto_4e
    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V
    .registers 1

    .line 11
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->acceptConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z
    .registers 1

    .line 11
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200()[Ljava/lang/String;
    .registers 1

    .line 11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->GLOBAL_FIELDS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z
    .registers 1

    .line 11
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->mainCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400()V
    .registers 0

    .line 11
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->capture()V

    return-void
.end method

.method private static capture()V
    .registers 9

    .line 202
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 203
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    .line 204
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 205
    :cond_c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    .line 206
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoveryCardLease(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v3

    .line 207
    if-nez v3, :cond_17

    return-void

    .line 209
    :cond_17
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 210
    :try_start_1a
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-ne v0, v1, :cond_df

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    if-eqz v0, :cond_24

    goto/16 :goto_df

    .line 211
    :cond_24
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->fresh:Z

    const/4 v5, 0x0

    iput-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->fresh:Z

    .line 212
    monitor-exit v4
    :try_end_2a
    .catchall {:try_start_1a .. :try_end_2a} :catchall_e1

    .line 213
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoveryOemMember(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v4

    if-eqz v4, :cond_c8

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    if-eqz v4, :cond_c8

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    invoke-virtual {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->matches(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v4

    if-nez v4, :cond_3e

    goto/16 :goto_c8

    .line 217
    :cond_3e
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    .line 218
    if-eqz v4, :cond_5b

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z

    move-result v6

    if-nez v6, :cond_5b

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v6

    if-ne v6, v1, :cond_5b

    .line 219
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v6

    if-ne v6, v2, :cond_5b

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v4

    if-ne v4, v3, :cond_5b

    return-void

    .line 220
    :cond_5b
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    .line 222
    :try_start_61
    const-string v4, "mIAudioSourceCallback"

    invoke-static {v7, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 223
    if-eqz v4, :cond_ad

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result v6

    if-nez v6, :cond_70

    goto :goto_ad

    .line 224
    :cond_70
    move v6, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    if-eqz v6, :cond_7d

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    iget v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->kind:I

    const/4 v8, 0x1

    if-ne v6, v8, :cond_7d

    move v5, v8

    :cond_7d
    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;ZLcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$1;)V

    .line 226
    const-string v3, "mCurrentPlaySource"

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->source:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v7, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 227
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_8f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_61 .. :try_end_8f} :catch_b0
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_8f} :catch_ae

    .line 228
    :try_start_8f
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-ne v4, v1, :cond_a8

    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    if-nez v4, :cond_a8

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-nez v2, :cond_9e

    goto :goto_a8

    .line 229
    :cond_9e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    .line 230
    monitor-exit v3
    :try_end_a4
    .catchall {:try_start_8f .. :try_end_a4} :catchall_aa

    .line 231
    :try_start_a4
    invoke-static {v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->queue(Ljava/lang/Object;Ljava/lang/Runnable;)V
    :try_end_a7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a4 .. :try_end_a7} :catch_b0
    .catch Ljava/lang/RuntimeException; {:try_start_a4 .. :try_end_a7} :catch_ae

    .line 234
    goto :goto_c4

    .line 228
    :cond_a8
    :goto_a8
    :try_start_a8
    monitor-exit v3

    return-void

    .line 230
    :catchall_aa
    move-exception v0

    monitor-exit v3
    :try_end_ac
    .catchall {:try_start_a8 .. :try_end_ac} :catchall_aa

    :try_start_ac
    throw v0
    :try_end_ad
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_ac .. :try_end_ad} :catch_b0
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_ad} :catch_ae

    .line 223
    :cond_ad
    :goto_ad
    return-void

    .line 232
    :catch_ae
    move-exception v0

    goto :goto_b1

    :catch_b0
    move-exception v0

    .line 233
    :goto_b1
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    :try_start_b4
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    if-eqz v0, :cond_c3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v0

    if-ne v0, v1, :cond_c3

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    :cond_c3
    monitor-exit v2

    .line 235
    :goto_c4
    return-void

    .line 233
    :catchall_c5
    move-exception v0

    monitor-exit v2
    :try_end_c7
    .catchall {:try_start_b4 .. :try_end_c7} :catchall_c5

    throw v0

    .line 214
    :cond_c8
    :goto_c8
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    :try_start_cb
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    if-eqz v0, :cond_da

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v0

    if-ne v0, v1, :cond_da

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    :cond_da
    monitor-exit v2

    .line 215
    return-void

    .line 214
    :catchall_dc
    move-exception v0

    monitor-exit v2
    :try_end_de
    .catchall {:try_start_cb .. :try_end_de} :catchall_dc

    throw v0

    .line 210
    :cond_df
    :goto_df
    :try_start_df
    monitor-exit v4

    return-void

    .line 212
    :catchall_e1
    move-exception v0

    monitor-exit v4
    :try_end_e3
    .catchall {:try_start_df .. :try_end_e3} :catchall_e1

    throw v0
.end method

.method static cardReleased()V
    .registers 3

    .line 158
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 159
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_6
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    .line 161
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-eqz v1, :cond_12

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->fresh:Z

    .line 162
    :cond_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_1b

    .line 163
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 164
    return-void

    .line 162
    :catchall_1b
    move-exception v1

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method public static connected(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 10

    .line 101
    if-eqz p0, :cond_66

    :try_start_2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->singleton()Ljava/lang/Object;

    move-result-object v0

    if-ne p0, v0, :cond_66

    instance-of v0, p1, Landroid/os/IInterface;

    if-eqz v0, :cond_66

    const-string v0, "mIMediaSourceCommonCMDAidlInterface"

    .line 102
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_15

    goto :goto_66

    .line 103
    :cond_15
    move-object v0, p1

    check-cast v0, Landroid/os/IInterface;

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v4

    .line 104
    if-eqz v4, :cond_62

    invoke-interface {v4}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_62

    .line 106
    :cond_25
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v7
    :try_end_28
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_28} :catch_63
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_28} :catch_63

    .line 107
    :try_start_28
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    .line 108
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-eqz v0, :cond_34

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    .line 109
    :cond_34
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->nextGeneration:J

    const-wide/16 v5, 0x1

    add-long/2addr v5, v2

    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->nextGeneration:J

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;-><init>(Ljava/lang/Object;Ljava/lang/Object;Landroid/os/IBinder;J)V

    .line 110
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    .line 111
    monitor-exit v7
    :try_end_45
    .catchall {:try_start_28 .. :try_end_45} :catchall_5e

    .line 112
    :try_start_45
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_53

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->acceptConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V

    goto :goto_64

    .line 113
    :cond_53
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connected;

    invoke-direct {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connected;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_45 .. :try_end_5d} :catch_63
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_5d} :catch_63

    goto :goto_64

    .line 111
    :catchall_5e
    move-exception v0

    move-object p0, v0

    :try_start_60
    monitor-exit v7
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_5e

    :try_start_61
    throw p0
    :try_end_62
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_61 .. :try_end_62} :catch_63
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_62} :catch_63

    .line 104
    :cond_62
    :goto_62
    return-void

    .line 114
    :catch_63
    move-exception v0

    :goto_64
    nop

    .line 115
    return-void

    .line 102
    :cond_66
    :goto_66
    return-void
.end method

.method public static current(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)Z
    .registers 9

    .line 260
    const/4 v0, 0x0

    if-eqz p0, :cond_42

    if-eqz p1, :cond_42

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z

    move-result v1

    if-nez v1, :cond_42

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    if-eq v1, p0, :cond_10

    goto :goto_42

    .line 261
    :cond_10
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    .line 262
    if-ne v1, v2, :cond_40

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    if-nez v3, :cond_40

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->generation:J

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->generation:J

    cmp-long v2, v3, v5

    if-nez v2, :cond_40

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    .line 263
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_40

    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->binder:Landroid/os/IBinder;

    invoke-interface {p1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p1

    if-eqz p1, :cond_40

    .line 264
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_40

    const/4 v0, 0x1

    goto :goto_41

    :cond_40
    nop

    .line 262
    :goto_41
    return v0

    .line 260
    :cond_42
    :goto_42
    return v0
.end method

.method public static currentGlobal(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;Ljava/lang/Object;)Z
    .registers 8

    .line 268
    const/4 v0, 0x0

    if-eqz p0, :cond_2e

    if-nez p1, :cond_6

    goto :goto_2e

    .line 269
    :cond_6
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    .line 270
    if-ne p0, v1, :cond_2c

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    if-nez v2, :cond_2c

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->generation:J

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->generation:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_2c

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    .line 271
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_2c

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->binder:Landroid/os/IBinder;

    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 v0, 0x1

    goto :goto_2d

    :cond_2c
    nop

    .line 270
    :goto_2d
    return v0

    .line 268
    :cond_2e
    :goto_2e
    return v0
.end method

.method public static deliver(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)V
    .registers 4

    .line 310
    if-eqz p0, :cond_1e

    if-eqz p1, :cond_1e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->current(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 311
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Delivery;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 312
    :cond_1e
    return-void
.end method

.method public static disconnected(Ljava/lang/Object;)V
    .registers 6

    .line 147
    if-eqz p0, :cond_34

    :try_start_2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->singleton()Ljava/lang/Object;

    move-result-object v0

    if-eq p0, v0, :cond_9

    goto :goto_34

    .line 148
    :cond_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_c} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_31

    .line 149
    :try_start_c
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    .line 150
    if-eqz v1, :cond_1a

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p0, :cond_1a

    monitor-exit v0

    return-void

    .line 151
    :cond_1a
    if-eqz v1, :cond_1f

    const/4 p0, 0x1

    iput-boolean p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    .line 152
    :cond_1f
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->nextGeneration:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->nextGeneration:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    .line 153
    monitor-exit v0

    goto :goto_32

    :catchall_2e
    move-exception p0

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_c .. :try_end_30} :catchall_2e

    :try_start_30
    throw p0
    :try_end_31
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_30 .. :try_end_31} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_31} :catch_31

    .line 154
    :catch_31
    move-exception p0

    :goto_32
    nop

    .line 155
    return-void

    .line 147
    :cond_34
    :goto_34
    return-void
.end method

.method private static liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z
    .registers 5

    .line 248
    const/4 v0, 0x0

    if-eqz p0, :cond_4e

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->revoked:Z

    if-nez v1, :cond_4e

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-ne p0, v1, :cond_4e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->binder:Landroid/os/IBinder;

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_4e

    .line 249
    :cond_14
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 251
    if-eqz v1, :cond_4c

    :try_start_1c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->singleton()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_4c

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "mediaConnected"

    .line 252
    invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4c

    const-string v2, "mIMediaSourceCommonCMDAidlInterface"

    .line 253
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->common:Ljava/lang/Object;

    if-ne v1, v2, :cond_4c

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->common:Ljava/lang/Object;

    check-cast v1, Landroid/os/IInterface;

    .line 254
    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->binder:Landroid/os/IBinder;
    :try_end_44
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1c .. :try_end_44} :catch_4a
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_44} :catch_48

    if-ne v1, p0, :cond_4c

    const/4 v0, 0x1

    goto :goto_4d

    .line 255
    :catch_48
    move-exception p0

    goto :goto_4b

    :catch_4a
    move-exception p0

    :goto_4b
    return v0

    .line 254
    :cond_4c
    nop

    .line 251
    :goto_4d
    return v0

    .line 248
    :cond_4e
    :goto_4e
    return v0
.end method

.method private static mainCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Z
    .registers 5

    .line 275
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 276
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 277
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->current(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4d

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->liveConnection(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 278
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoveryCardLease(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v1

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v3

    if-ne v1, v3, :cond_4d

    .line 279
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoveryOemMember(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v1

    if-nez v1, :cond_3b

    goto :goto_4d

    .line 280
    :cond_3b
    :try_start_3b
    const-string v1, "mIAudioSourceCallback"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Ljava/lang/Object;

    move-result-object p0
    :try_end_45
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3b .. :try_end_45} :catch_4b
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_45} :catch_49

    if-ne v0, p0, :cond_48

    const/4 v2, 0x1

    :cond_48
    return v2

    .line 281
    :catch_49
    move-exception p0

    goto :goto_4c

    :catch_4b
    move-exception p0

    :goto_4c
    return v2

    .line 279
    :cond_4d
    :goto_4d
    return v2
.end method

.method private static queue(Ljava/lang/Object;Ljava/lang/Runnable;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 238
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/Runnable;

    aput-object v4, v2, v3

    const-string v3, "runOnThread"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 239
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    return-void
.end method

.method public static readOnlyRefresh(Ljava/lang/Object;)V
    .registers 3

    .line 188
    if-eqz p0, :cond_3e

    :try_start_2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->singleton()Ljava/lang/Object;

    move-result-object v0

    if-eq p0, v0, :cond_9

    goto :goto_3e

    .line 189
    :cond_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    .line 190
    if-eqz v0, :cond_3a

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p0, :cond_16

    goto :goto_3a

    .line 191
    :cond_16
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_19
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_19} :catch_3b
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_19} :catch_3b

    :try_start_19
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    if-ne v1, v0, :cond_20

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->fresh:Z

    :cond_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_37

    .line 192
    :try_start_21
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p0, v0, :cond_2f

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->ready()V

    goto :goto_3c

    .line 193
    :cond_2f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_36
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_21 .. :try_end_36} :catch_3b
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_36} :catch_3b

    goto :goto_3c

    .line 191
    :catchall_37
    move-exception v0

    :try_start_38
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_37

    :try_start_39
    throw v0
    :try_end_3a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_39 .. :try_end_3a} :catch_3b
    .catch Ljava/lang/RuntimeException; {:try_start_39 .. :try_end_3a} :catch_3b

    .line 190
    :cond_3a
    :goto_3a
    return-void

    .line 194
    :catch_3b
    move-exception p0

    :goto_3c
    nop

    .line 195
    return-void

    .line 188
    :cond_3e
    :goto_3e
    return-void
.end method

.method static ready()V
    .registers 2

    .line 181
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 182
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 183
    return-void
.end method

.method private static revokePlanLocked()V
    .registers 2

    .line 243
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    if-eqz v0, :cond_a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$602(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;Z)Z

    .line 244
    :cond_a
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    .line 245
    return-void
.end method

.method static selected(I)V
    .registers 4

    .line 168
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 169
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 170
    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eq p0, v1, :cond_11

    const/4 v1, 0x2

    if-eq p0, v1, :cond_11

    if-eq p0, v2, :cond_11

    .line 171
    return-void

    .line 172
    :cond_11
    if-ne p0, v2, :cond_1f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    if-eqz v1, :cond_1f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;->matches(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 173
    :cond_1f
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    invoke-direct {v1, v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->origin:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Origin;

    .line 174
    :cond_26
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 175
    :try_start_29
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    if-eqz v1, :cond_38

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Plan;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    if-eq v1, v0, :cond_38

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->revokePlanLocked()V

    .line 176
    :cond_38
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_29 .. :try_end_39} :catchall_3d

    .line 177
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->ready()V

    .line 178
    return-void

    .line 176
    :catchall_3d
    move-exception v0

    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw v0
.end method

.method private static singleton()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 95
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static state(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;IILjava/lang/Runnable;)V
    .registers 6

    .line 286
    if-eqz p0, :cond_24

    const/4 v0, 0x1

    if-lt p1, v0, :cond_24

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->GLOBAL_FIELDS:[Ljava/lang/String;

    array-length v0, v0

    if-gt p1, v0, :cond_24

    .line 287
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;)Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->currentGlobal(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 288
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalState;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$GlobalPlan;IILjava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 289
    :cond_24
    return-void
.end method
