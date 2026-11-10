.class public final Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;
.super Ljava/lang/Object;
.source "OemCoverGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;,
        Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;,
        Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;
    }
.end annotation


# static fields
.field private static final CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

.field private static final EMPTY:Ljava/lang/Runnable;

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->MAIN:Landroid/os/Handler;

    .line 16
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    .line 17
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    .line 18
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$1;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->EMPTY:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .line 14
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z
    .registers 1

    .line 14
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->freshLocked(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroid/graphics/Bitmap;)V
    .registers 1

    .line 14
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->recycle(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 14
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500()V
    .registers 0

    .line 14
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->main()V

    return-void
.end method

.method public static begin(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Object;
    .registers 21

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->main()V

    .line 28
    const/4 v0, 0x1

    if-lt p0, v0, :cond_74

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    array-length v1, v1

    if-ge p0, v1, :cond_74

    if-nez p1, :cond_f

    goto/16 :goto_74

    .line 29
    :cond_f
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 30
    :try_start_12
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    aget-object v2, v2, p0

    .line 31
    const/4 v3, 0x0

    if-eqz v2, :cond_1f

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-eqz v4, :cond_1f

    move v6, v0

    goto :goto_20

    :cond_1f
    move v6, v3

    .line 32
    :goto_20
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v5

    .line 33
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;

    move-object v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move/from16 v12, p6

    invoke-direct/range {v7 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 35
    if-nez p7, :cond_56

    if-eqz v2, :cond_56

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p1, :cond_56

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v4, v5, :cond_56

    .line 36
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->freshLocked(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result v4

    if-eqz v4, :cond_56

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->track:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;

    .line 37
    invoke-virtual {v7, v4}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;->same(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;)Z

    move-result v4

    if-eqz v4, :cond_56

    iget-boolean v2, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->pendingNewSong:Z

    if-eqz v2, :cond_56

    move v2, v0

    goto :goto_57

    :cond_56
    move v2, v3

    .line 38
    :goto_57
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateLocked(I)V

    .line 39
    move v4, v2

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    if-nez p7, :cond_64

    if-eqz v4, :cond_62

    goto :goto_64

    :cond_62
    move v8, v3

    goto :goto_65

    :cond_64
    :goto_64
    move v8, v0

    :goto_65
    move v3, p0

    move-object v4, p1

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;-><init>(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;ZLcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;Z)V

    .line 40
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    aput-object v2, p1, p0

    .line 41
    monitor-exit v1

    return-object v2

    .line 42
    :catchall_70
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_73
    .catchall {:try_start_12 .. :try_end_73} :catchall_70

    throw p0

    .line 28
    :cond_74
    :goto_74
    const/4 p0, 0x0

    return-object p0
.end method

.method private static freshLocked(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z
    .registers 3

    .line 114
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    aget-object v0, v0, v1

    if-ne v0, p0, :cond_22

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    .line 115
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 114
    :goto_23
    return p0
.end method

.method private static invalidateLocked(I)V
    .registers 4

    .line 65
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    aget-object v0, v0, p0

    .line 66
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    const/4 v2, 0x0

    aput-object v2, v1, p0

    .line 67
    if-eqz v0, :cond_10

    .line 68
    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->pendingNewSong:Z

    .line 69
    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->track:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;

    .line 71
    :cond_10
    if-eqz v0, :cond_2d

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-eqz p0, :cond_2d

    .line 72
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 73
    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 74
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->cancelled:Z

    .line 75
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->encoded:[B

    .line 76
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 77
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->decoded:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->recycle(Landroid/graphics/Bitmap;)V

    .line 78
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->decoded:Landroid/graphics/Bitmap;

    .line 80
    :cond_2d
    return-void
.end method

.method public static invalidateSource(I)V
    .registers 2

    .line 52
    const/4 v0, 0x1

    if-lt p0, v0, :cond_14

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    array-length v0, v0

    if-lt p0, v0, :cond_9

    goto :goto_14

    .line 53
    :cond_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateLocked(I)V

    monitor-exit v0

    .line 54
    return-void

    .line 53
    :catchall_11
    move-exception p0

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_11

    throw p0

    .line 52
    :cond_14
    :goto_14
    return-void
.end method

.method public static invalidateTarget(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
    .registers 4

    .line 57
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 58
    const/4 v1, 0x1

    :goto_4
    :try_start_4
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    array-length v2, v2

    if-ge v1, v2, :cond_1d

    .line 59
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->CURRENT:[Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    aget-object v2, v2, v1

    .line 60
    if-eqz v2, :cond_1a

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_1a

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->invalidateLocked(I)V

    .line 58
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 62
    :cond_1d
    monitor-exit v0

    .line 63
    return-void

    .line 62
    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method private static main()V
    .registers 2

    .line 22
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_b

    .line 23
    return-void

    .line 22
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Main metadata ingress required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static notifyCurrent(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZLjava/lang/Object;)V
    .registers 6

    .line 95
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->main()V

    .line 96
    if-nez p0, :cond_6

    return-void

    .line 97
    :cond_6
    instance-of v0, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    if-nez v0, :cond_e

    .line 99
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V

    .line 100
    return-void

    .line 103
    :cond_e
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    monitor-enter p2

    .line 104
    :try_start_11
    check-cast p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    .line 105
    iget v0, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    if-ne v0, p1, :cond_38

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->freshLocked(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 106
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    iget-object v1, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq v0, v1, :cond_2e

    goto :goto_38

    .line 107
    :cond_2e
    iget-boolean v0, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->pendingNewSong:Z

    .line 108
    const/4 v1, 0x0

    iput-boolean v1, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->pendingNewSong:Z

    .line 109
    monitor-exit p2
    :try_end_34
    .catchall {:try_start_11 .. :try_end_34} :catchall_3a

    .line 111
    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V

    .line 112
    return-void

    .line 106
    :cond_38
    :goto_38
    :try_start_38
    monitor-exit p2

    return-void

    .line 109
    :catchall_3a
    move-exception p0

    monitor-exit p2
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3a

    throw p0
.end method

.method private static recycle(Landroid/graphics/Bitmap;)V
    .registers 1

    .line 118
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 119
    :cond_5
    return-void
.end method

.method public static replacesPending(Ljava/lang/Object;)Z
    .registers 3

    .line 46
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 47
    :try_start_3
    instance-of v1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    if-eqz v1, :cond_18

    move-object v1, p0

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->freshLocked(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result v1

    if-eqz v1, :cond_18

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->replacesPending:Z

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    monitor-exit v0

    return p0

    .line 48
    :catchall_1b
    move-exception p0

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public static work(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I[BLjava/lang/Object;)Ljava/lang/Runnable;
    .registers 6

    .line 83
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->main()V

    .line 84
    instance-of v0, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    if-eqz v0, :cond_2e

    if-nez p2, :cond_a

    goto :goto_2e

    .line 85
    :cond_a
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_d
    check-cast p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;

    .line 87
    iget v1, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    if-ne v1, p1, :cond_27

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->freshLocked(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;)Z

    move-result p1

    if-eqz p1, :cond_27

    iget-object p1, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    if-eqz p1, :cond_1e

    goto :goto_27

    .line 88
    :cond_1e
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    invoke-direct {p1, p0, p3, p2}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;[B)V

    .line 89
    iput-object p1, p3, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    .line 90
    monitor-exit v0

    return-object p1

    .line 87
    :cond_27
    :goto_27
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->EMPTY:Ljava/lang/Runnable;

    monitor-exit v0

    return-object p0

    .line 91
    :catchall_2b
    move-exception p0

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_d .. :try_end_2d} :catchall_2b

    throw p0

    .line 84
    :cond_2e
    :goto_2e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;->EMPTY:Ljava/lang/Runnable;

    return-object p0
.end method
