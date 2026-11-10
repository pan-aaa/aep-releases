.class public final Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;
.super Ljava/lang/Object;
.source "SrSurfacePositionDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;,
        Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;
    }
.end annotation


# static fields
.field private static final MISSING:J = -0x8000000000000000L

.field private static volatile state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 20
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0

    return v0
.end method

.method static synthetic access$200()Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;
    .registers 1

    .line 20
    sget-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    return-object v0
.end method

.method static synthetic access$300(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V
    .registers 8

    .line 20
    invoke-static/range {p0 .. p7}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    .registers 3

    .line 20
    invoke-static {p0, p1, p2}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->finish(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V

    return-void
.end method

.method static synthetic access$500()V
    .registers 0

    .line 20
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->failActive()V

    return-void
.end method

.method public static animationEnd(Ljava/lang/Object;Landroid/view/View;)V
    .registers 11

    .line 48
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/4 v3, 0x5

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->observe(Ljava/lang/Object;Landroid/view/View;IIIIIZ)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 49
    :cond_11
    goto :goto_16

    :catchall_12
    move-exception v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->failActive()V

    .line 50
    :goto_16
    return-void
.end method

.method public static card(Landroid/view/View;Landroid/view/View;IIIII)V
    .registers 16

    .line 39
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v0, 0x1

    if-lt p2, v0, :cond_1d

    const/4 v1, 0x3

    if-le p2, v1, :cond_d

    goto :goto_1d

    .line 40
    :cond_d
    if-eq p2, v1, :cond_10

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    move v8, v0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->observe(Ljava/lang/Object;Landroid/view/View;IIIIIZ)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1e

    .line 41
    goto :goto_22

    .line 39
    :cond_1d
    :goto_1d
    return-void

    .line 41
    :catchall_1e
    move-exception v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->failActive()V

    .line 42
    :goto_22
    return-void
.end method

.method private static data()Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;
    .registers 2

    .line 30
    sget-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    .line 31
    if-nez v0, :cond_c

    new-instance v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;-><init>(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$1;)V

    sput-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    .line 32
    :cond_c
    return-object v0
.end method

.method public static detach(Ljava/lang/Object;)V
    .registers 3

    .line 53
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 54
    :cond_7
    sget-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    .line 55
    if-eqz v0, :cond_1f

    iget-object v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-eqz v1, :cond_1f

    iget-object v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    iget-object v1, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_1f

    .line 56
    iget-object p0, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    const/4 v1, 0x3

    invoke-static {v0, p0, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->finish(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    :try_end_1f
    .catchall {:try_start_0 .. :try_end_1f} :catchall_20

    .line 57
    :cond_1f
    goto :goto_24

    :catchall_20
    move-exception p0

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->failActive()V

    .line 58
    :goto_24
    return-void
.end method

.method private static failActive()V
    .registers 3

    .line 62
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 63
    :cond_7
    sget-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    .line 64
    if-eqz v0, :cond_1f

    .line 65
    iget v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    invoke-static {v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result v1

    iput v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    .line 66
    iget-object v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-eqz v1, :cond_1f

    iget-object v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->finish(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    goto :goto_1f

    .line 68
    :catchall_1e
    move-exception v0

    :cond_1f
    :goto_1f
    nop

    .line 69
    return-void
.end method

.method private static find(Landroid/view/View;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;I)Landroid/view/SurfaceView;
    .registers 10

    .line 72
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_43

    const/16 v2, 0x8

    if-gt p2, v2, :cond_43

    iget v2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->walk:I

    const/16 v3, 0x40

    if-lt v2, v3, :cond_f

    goto :goto_43

    .line 73
    :cond_f
    iget v2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->walk:I

    add-int/2addr v2, v1

    iput v2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->walk:I

    .line 74
    instance-of v2, p0, Landroid/view/SurfaceView;

    if-eqz v2, :cond_1b

    check-cast p0, Landroid/view/SurfaceView;

    return-object p0

    .line 75
    :cond_1b
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_42

    .line 76
    check-cast p0, Landroid/view/ViewGroup;

    .line 77
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v4, 0x0

    :goto_26
    if-ge v4, v2, :cond_3c

    iget v5, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->walk:I

    if-ge v5, v3, :cond_3c

    .line 78
    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    add-int/lit8 v6, p2, 0x1

    invoke-static {v5, p1, v6}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;I)Landroid/view/SurfaceView;

    move-result-object v5

    .line 79
    if-eqz v5, :cond_39

    return-object v5

    .line 77
    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 81
    :cond_3c
    iget p0, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->walk:I

    if-lt p0, v3, :cond_42

    iput-boolean v1, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->searchTruncated:Z

    .line 83
    :cond_42
    return-object v0

    .line 72
    :cond_43
    :goto_43
    iput-boolean v1, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->searchTruncated:Z

    return-object v0
.end method

.method private static finish(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    .registers 8

    .line 219
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-eq v0, p1, :cond_5

    return-void

    .line 220
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    .line 221
    :try_start_8
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->handler:Landroid/os/Handler;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_e

    goto :goto_17

    :catchall_e
    move-exception v1

    iget v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    invoke-static {v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    .line 222
    :goto_17
    iget-object v1, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->observer:Ljava/lang/ref/WeakReference;

    if-nez v1, :cond_1c

    goto :goto_24

    :cond_1c
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->observer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewTreeObserver;

    .line 223
    :goto_24
    if-eqz v0, :cond_3a

    :try_start_26
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-virtual {v0, p1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    :try_end_2f
    .catchall {:try_start_26 .. :try_end_2f} :catchall_30

    goto :goto_3a

    .line 224
    :catchall_30
    move-exception v0

    iget v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    goto :goto_3b

    :cond_3a
    :goto_3a
    nop

    .line 225
    :goto_3b
    iget-object v0, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    .line 226
    if-eqz v0, :cond_53

    :try_start_45
    invoke-virtual {v0, p1}, Landroid/view/SurfaceView;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_53

    .line 227
    :catchall_49
    move-exception v0

    iget v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    goto :goto_54

    :cond_53
    :goto_53
    nop

    .line 228
    :goto_54
    iget v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    mul-int/lit16 v0, v0, 0x80

    .line 229
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit16 v2, v0, 0x80

    const-wide/high16 v3, -0x8000000000000000L

    invoke-static {v1, v0, v2, v3, v4}, Ljava/util/Arrays;->fill([JIIJ)V

    .line 230
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    aput-wide v2, v1, v0

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit8 v2, v0, 0x1

    iget-object v3, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    aget-wide v3, v3, v0

    aput-wide v3, v1, v2

    .line 231
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit8 v2, v0, 0x2

    const-wide/16 v3, 0x8

    aput-wide v3, v1, v2

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit8 v2, v0, 0x38

    iget v3, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    int-to-long v3, v3

    aput-wide v3, v1, v2

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit8 v2, v0, 0x39

    iget v3, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    int-to-long v3, v3

    aput-wide v3, v1, v2

    .line 232
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit8 v2, v0, 0x3a

    int-to-long v3, p2

    aput-wide v3, v1, v2

    iget-object p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit8 v0, v0, 0x7e

    const-wide/16 v1, 0x1

    aput-wide v1, p2, v0

    .line 233
    iget-object p2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->clear()V

    iget-object p2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->clear()V

    iget-object p2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->scope:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->clear()V

    .line 234
    iget-object p2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->observer:Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_b8

    iget-object p2, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->observer:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->clear()V

    .line 235
    :cond_b8
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pending:Z

    .line 236
    nop

    .line 237
    const/4 p2, 0x0

    :try_start_bd
    iget-wide v0, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->token:J

    iget-object p1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    iget v2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    iget v3, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pendingDropped:I

    invoke-static {v0, v1, p1, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPositionCommit(J[JII)Z

    move-result p1
    :try_end_c9
    .catchall {:try_start_bd .. :try_end_c9} :catchall_ce

    .line 238
    if-nez p1, :cond_cd

    iput-boolean p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pending:Z

    .line 239
    :cond_cd
    return-void

    .line 238
    :catchall_ce
    move-exception p1

    iput-boolean p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pending:Z

    throw p1
.end method

.method public static isUiThread()Z
    .registers 1

    .line 27
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return v0

    :catchall_5
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method private static observe(Ljava/lang/Object;Landroid/view/View;IIIIIZ)V
    .registers 17

    .line 88
    sget-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    .line 89
    if-nez p7, :cond_b

    if-eqz v0, :cond_a

    iget-object v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-nez v1, :cond_b

    :cond_a
    return-void

    .line 90
    :cond_b
    if-nez v0, :cond_11

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->data()Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    move-result-object v0

    :cond_11
    move-object v1, v0

    .line 91
    iget-boolean v0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pending:Z

    if-eqz v0, :cond_1f

    iget p0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pendingDropped:I

    invoke-static {p0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result p0

    iput p0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pendingDropped:I

    return-void

    .line 92
    :cond_1f
    const/4 v0, 0x0

    iput v0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->walk:I

    iput-boolean v0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->searchTruncated:Z

    .line 93
    invoke-static {p1, v1, v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->find(Landroid/view/View;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;I)Landroid/view/SurfaceView;

    move-result-object v4

    .line 94
    iget-object v2, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    .line 95
    if-eqz v2, :cond_6b

    .line 96
    iget-object p0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v4, :cond_62

    if-nez v4, :cond_37

    goto :goto_62

    .line 97
    :cond_37
    const/4 p0, 0x1

    if-eqz p7, :cond_52

    .line 98
    iget v0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result v0

    iput v0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    .line 99
    iget-boolean v0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->extraCaptured:Z

    if-nez v0, :cond_61

    iput-boolean p0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->extraCaptured:Z

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V

    goto :goto_61

    .line 100
    :cond_52
    iget-boolean v0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->layoutCaptured:Z

    if-nez v0, :cond_61

    .line 101
    iput-boolean p0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->layoutCaptured:Z

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V

    .line 103
    :cond_61
    :goto_61
    return-void

    .line 96
    :cond_62
    :goto_62
    iget p0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    invoke-static {p0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->plus(I)I

    move-result p0

    iput p0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    return-void

    .line 105
    :cond_6b
    if-eqz p7, :cond_ce

    if-nez p0, :cond_70

    goto :goto_ce

    .line 106
    :cond_70
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPositionBegin(Ljava/lang/Object;)J

    move-result-wide v6

    .line 107
    const-wide/16 v2, 0x0

    cmp-long v2, v6, v2

    if-nez v2, :cond_7b

    return-void

    .line 108
    :cond_7b
    iput v0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    .line 109
    new-instance v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;-><init>(Ljava/lang/Object;Landroid/view/SurfaceView;Landroid/view/View;J)V

    .line 110
    move-object p0, v4

    iput-object v2, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    .line 111
    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V

    .line 112
    if-eqz p0, :cond_c9

    invoke-virtual {p0}, Landroid/view/SurfaceView;->isAttachedToWindow()Z

    move-result p1

    if-nez p1, :cond_99

    goto :goto_c9

    .line 113
    :cond_99
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 114
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->observer:Ljava/lang/ref/WeakReference;

    .line 115
    invoke-virtual {p1, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 116
    iget-object p2, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-eq p2, v2, :cond_af

    invoke-virtual {p1, v2}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void

    .line 117
    :cond_af
    invoke-virtual {p0, v2}, Landroid/view/SurfaceView;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 118
    iget-object p1, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-eq p1, v2, :cond_ba

    invoke-virtual {p0, v2}, Landroid/view/SurfaceView;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void

    .line 119
    :cond_ba
    iget-object p0, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->handler:Landroid/os/Handler;

    const-wide/16 p1, 0x3e8

    invoke-virtual {p0, v2, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p0

    if-nez p0, :cond_c8

    const/4 p0, 0x6

    invoke-static {v1, v2, p0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->finish(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V

    .line 120
    :cond_c8
    return-void

    .line 112
    :cond_c9
    :goto_c9
    const/4 p0, 0x5

    invoke-static {v1, v2, p0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->finish(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V

    return-void

    .line 105
    :cond_ce
    :goto_ce
    return-void
.end method

.method private static parent(Landroid/view/View;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;[JI)V
    .registers 7

    .line 186
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-long v0, v0

    aput-wide v0, p2, p3

    add-int/lit8 v0, p3, 0x1

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    .line 187
    add-int/lit8 v0, p3, 0x2

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    add-int/lit8 v0, p3, 0x3

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    .line 188
    add-int/lit8 v0, p3, 0x4

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    add-int/lit8 v0, p3, 0x5

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    .line 189
    add-int/lit8 v0, p3, 0x6

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    add-int/lit8 v0, p3, 0x7

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    .line 190
    add-int/lit8 v0, p3, 0x8

    invoke-virtual {p0}, Landroid/view/View;->getRotation()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    add-int/lit8 v0, p3, 0x9

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    .line 191
    add-int/lit8 v0, p3, 0xa

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    .line 192
    invoke-virtual {p0}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    iget-object v0, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->matrix:[F

    invoke-virtual {p0, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 193
    const/4 p0, 0x0

    :goto_83
    const/16 v0, 0x9

    if-ge p0, v0, :cond_98

    add-int/lit8 v0, p3, 0xb

    add-int/2addr v0, p0

    iget-object v1, p1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->matrix:[F

    aget v1, v1, p0

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, p2, v0

    add-int/lit8 p0, p0, 0x1

    goto :goto_83

    .line 194
    :cond_98
    return-void
.end method

.method private static plus(I)I
    .registers 2

    .line 34
    const v0, 0x7fffffff

    if-ne p0, v0, :cond_6

    goto :goto_8

    :cond_6
    add-int/lit8 p0, p0, 0x1

    :goto_8
    return p0
.end method

.method private static read(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;ILandroid/view/SurfaceView;)Ljava/lang/Object;
    .registers 10

    .line 197
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aget-byte v0, v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_9

    return-object v1

    .line 199
    :cond_9
    const/4 v0, 0x4

    const/4 v3, 0x2

    :try_start_b
    iget-object v4, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aget-byte v4, v4, p1

    if-nez v4, :cond_46

    .line 201
    iget-object v4, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aput-byte v0, v4, p1

    .line 202
    const-class v4, Landroid/view/SurfaceView;

    iget-object v5, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->names:[Ljava/lang/String;

    aget-object v5, v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 203
    if-ge p1, v3, :cond_24

    const-class v5, Landroid/graphics/Rect;

    goto :goto_2f

    :cond_24
    if-eq p1, v3, :cond_2d

    const/4 v5, 0x7

    if-lt p1, v5, :cond_2a

    goto :goto_2d

    :cond_2a
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    goto :goto_2f

    :cond_2d
    :goto_2d
    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 204
    :goto_2f
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    if-eq v6, v5, :cond_3b

    iget-object p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    const/4 v2, 0x5

    aput-byte v2, p2, p1

    return-object v1

    .line 205
    :cond_3b
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 206
    iget-object v5, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->fields:[Ljava/lang/reflect/Field;

    aput-object v4, v5, p1

    iget-object v4, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aput-byte v2, v4, p1

    .line 208
    :cond_46
    iget-object v2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->fields:[Ljava/lang/reflect/Field;

    aget-object v2, v2, p1

    invoke-virtual {v2, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4e
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_4e} :catch_5f
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_4e} :catch_58
    .catchall {:try_start_b .. :try_end_4e} :catchall_52

    .line 209
    if-nez p0, :cond_51

    return-object v1

    .line 210
    :cond_51
    return-object p0

    .line 213
    :catchall_52
    move-exception p2

    iget-object p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aput-byte v0, p2, p1

    goto :goto_65

    .line 212
    :catch_58
    move-exception p2

    iget-object p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    const/4 v0, 0x3

    aput-byte v0, p2, p1

    goto :goto_64

    .line 211
    :catch_5f
    move-exception p2

    iget-object p2, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aput-byte v3, p2, p1

    .line 213
    :goto_64
    nop

    .line 214
    :goto_65
    iget-object p0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->fields:[Ljava/lang/reflect/Field;

    aput-object v1, p0, p1

    .line 215
    return-object v1
.end method

.method private static rect(Landroid/graphics/Rect;[JI)V
    .registers 6

    .line 183
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-long v0, v0

    aput-wide v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    iget v1, p0, Landroid/graphics/Rect;->top:I

    int-to-long v1, v1

    aput-wide v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    iget v1, p0, Landroid/graphics/Rect;->right:I

    int-to-long v1, v1

    aput-wide v1, p1, v0

    add-int/lit8 p2, p2, 0x3

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-long v0, p0

    aput-wide v0, p1, p2

    .line 184
    return-void
.end method

.method public static release([J)V
    .registers 3

    .line 243
    sget-object v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->state:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    .line 244
    if-eqz v0, :cond_b

    iget-object v1, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    if-ne v1, p0, :cond_b

    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->pending:Z

    .line 245
    :cond_b
    return-void
.end method

.method private static sample(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V
    .registers 24

    .line 124
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p7

    iget v4, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    const/4 v5, 0x7

    if-lt v4, v5, :cond_e

    return-void

    .line 125
    :cond_e
    iget v4, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    add-int/lit8 v5, v4, 0x1

    iput v5, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->rows:I

    mul-int/lit16 v4, v4, 0x80

    .line 126
    iget-object v5, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    add-int/lit16 v6, v4, 0x80

    const-wide/high16 v7, -0x8000000000000000L

    invoke-static {v5, v4, v6, v7, v8}, Ljava/util/Arrays;->fill([JIIJ)V

    .line 127
    iget-object v5, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    .line 128
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    aput-wide v6, v5, v4

    add-int/lit8 v6, v4, 0x2

    int-to-long v7, v2

    aput-wide v7, v5, v6

    .line 130
    const/4 v6, 0x3

    const/4 v7, 0x1

    if-lt v2, v7, :cond_50

    if-gt v2, v6, :cond_50

    .line 131
    add-int/lit8 v2, v4, 0x3

    move/from16 v8, p4

    int-to-long v8, v8

    aput-wide v8, v5, v2

    add-int/lit8 v2, v4, 0x4

    move/from16 v8, p5

    int-to-long v8, v8

    aput-wide v8, v5, v2

    add-int/lit8 v2, v4, 0x5

    move/from16 v8, p6

    int-to-long v8, v8

    aput-wide v8, v5, v2

    .line 133
    if-eqz v3, :cond_4b

    if-ne v3, v7, :cond_50

    :cond_4b
    add-int/lit8 v2, v4, 0x6

    int-to-long v8, v3

    aput-wide v8, v5, v2

    .line 135
    :cond_50
    add-int/lit8 v2, v4, 0x38

    iget v3, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->coalesced:I

    int-to-long v8, v3

    aput-wide v8, v5, v2

    add-int/lit8 v2, v4, 0x39

    iget v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->failures:I

    int-to-long v8, v3

    aput-wide v8, v5, v2

    .line 136
    add-int/lit8 v2, v4, 0x7d

    iget-boolean v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->searchTruncated:Z

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x1

    if-eqz v3, :cond_6a

    move-wide v12, v10

    goto :goto_6b

    :cond_6a
    move-wide v12, v8

    :goto_6b
    aput-wide v12, v5, v2

    add-int/lit8 v2, v4, 0x7e

    aput-wide v10, v5, v2

    .line 137
    iget-object v1, v1, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->target:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/SurfaceView;

    .line 138
    add-int/lit8 v2, v4, 0x7

    if-nez v1, :cond_7f

    move-wide v12, v8

    goto :goto_80

    :cond_7f
    move-wide v12, v10

    :goto_80
    aput-wide v12, v5, v2

    .line 139
    if-eqz v1, :cond_1eb

    .line 140
    add-int/lit8 v2, v4, 0x8

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getLeft()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    add-int/lit8 v2, v4, 0x9

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getTop()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    .line 141
    add-int/lit8 v2, v4, 0xa

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getRight()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    add-int/lit8 v2, v4, 0xb

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getBottom()I

    move-result v3

    int-to-long v12, v3

    aput-wide v12, v5, v2

    .line 142
    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    invoke-virtual {v1, v2}, Landroid/view/SurfaceView;->getLocationInWindow([I)V

    add-int/lit8 v2, v4, 0xc

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    const/4 v12, 0x0

    aget v3, v3, v12

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0xd

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    aget v3, v3, v7

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 143
    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    invoke-virtual {v1, v2}, Landroid/view/SurfaceView;->getLocationOnScreen([I)V

    add-int/lit8 v2, v4, 0xe

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    aget v3, v3, v12

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0xf

    iget-object v3, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    aget v3, v3, v7

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 144
    add-int/lit8 v2, v4, 0x10

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getWidth()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0x11

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHeight()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 145
    add-int/lit8 v2, v4, 0x12

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getVisibility()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    add-int/lit8 v2, v4, 0x13

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getWindowVisibility()I

    move-result v3

    int-to-long v13, v3

    aput-wide v13, v5, v2

    .line 146
    add-int/lit8 v2, v4, 0x14

    invoke-virtual {v1}, Landroid/view/SurfaceView;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_105

    move-wide v13, v10

    goto :goto_106

    :cond_105
    move-wide v13, v8

    :goto_106
    aput-wide v13, v5, v2

    .line 147
    add-int/lit8 v2, v4, 0x15

    invoke-virtual {v1}, Landroid/view/SurfaceView;->isLayoutRequested()Z

    move-result v3

    if-eqz v3, :cond_112

    move-wide v13, v10

    goto :goto_113

    :cond_112
    move-wide v13, v8

    :goto_113
    aput-wide v13, v5, v2

    .line 148
    add-int/lit8 v2, v4, 0x16

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getClipToOutline()Z

    move-result v3

    if-eqz v3, :cond_11f

    move-wide v13, v10

    goto :goto_120

    :cond_11f
    move-wide v13, v8

    :goto_120
    aput-wide v13, v5, v2

    .line 149
    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->clip:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/view/SurfaceView;->getClipBounds(Landroid/graphics/Rect;)Z

    move-result v2

    .line 150
    add-int/lit8 v3, v4, 0x3f

    if-eqz v2, :cond_12e

    move-wide v13, v10

    goto :goto_12f

    :cond_12e
    move-wide v13, v8

    :goto_12f
    aput-wide v13, v5, v3

    .line 151
    if-eqz v2, :cond_13a

    iget-object v2, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->clip:Landroid/graphics/Rect;

    add-int/lit8 v3, v4, 0x17

    invoke-static {v2, v5, v3}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->rect(Landroid/graphics/Rect;[JI)V

    .line 152
    :cond_13a
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v2

    .line 153
    add-int/lit8 v3, v4, 0x1b

    if-eqz v2, :cond_14e

    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-eqz v2, :cond_14e

    move-wide v13, v10

    goto :goto_14f

    :cond_14e
    move-wide v13, v8

    :goto_14f
    aput-wide v13, v5, v3

    .line 154
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v2

    .line 155
    if-eqz v2, :cond_16d

    add-int/lit8 v3, v4, 0x1c

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v13

    int-to-long v13, v13

    aput-wide v13, v5, v3

    add-int/lit8 v3, v4, 0x1d

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-long v13, v2

    aput-wide v13, v5, v3

    .line 156
    :cond_16d
    add-int/lit8 v2, v4, 0x1e

    .line 157
    move v3, v12

    :goto_170
    iget-object v13, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->fields:[Ljava/lang/reflect/Field;

    array-length v13, v13

    if-ge v3, v13, :cond_1b6

    .line 158
    invoke-static {v0, v3, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->read(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;ILandroid/view/SurfaceView;)Ljava/lang/Object;

    move-result-object v13

    .line 159
    instance-of v14, v13, Landroid/graphics/Rect;

    if-eqz v14, :cond_183

    check-cast v13, Landroid/graphics/Rect;

    invoke-static {v13, v5, v2}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->rect(Landroid/graphics/Rect;[JI)V

    goto :goto_1a2

    .line 160
    :cond_183
    instance-of v14, v13, Ljava/lang/Boolean;

    if-eqz v14, :cond_195

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-eqz v13, :cond_191

    move-wide v13, v10

    goto :goto_192

    :cond_191
    move-wide v13, v8

    :goto_192
    aput-wide v13, v5, v2

    goto :goto_1a2

    .line 161
    :cond_195
    instance-of v14, v13, Ljava/lang/Integer;

    if-eqz v14, :cond_1a2

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-long v13, v13

    aput-wide v13, v5, v2

    .line 162
    :cond_1a2
    :goto_1a2
    const/4 v13, 0x2

    if-ge v3, v13, :cond_1a7

    const/4 v13, 0x4

    goto :goto_1a8

    :cond_1a7
    move v13, v7

    :goto_1a8
    add-int/2addr v2, v13

    .line 163
    add-int/lit8 v13, v4, 0x2d

    add-int/2addr v13, v3

    iget-object v14, v0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    aget-byte v14, v14, v3

    int-to-long v14, v14

    aput-wide v14, v5, v13

    .line 157
    add-int/lit8 v3, v3, 0x1

    goto :goto_170

    .line 165
    :cond_1b6
    move v2, v12

    .line 166
    :goto_1b7
    if-eqz v1, :cond_1d8

    const/16 v3, 0xc

    if-ge v12, v3, :cond_1d8

    .line 167
    if-ge v2, v6, :cond_1c9

    add-int/lit8 v3, v4, 0x40

    mul-int/lit8 v13, v2, 0x14

    add-int/2addr v3, v13

    invoke-static {v1, v0, v5, v3}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->parent(Landroid/view/View;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;[JI)V

    add-int/lit8 v2, v2, 0x1

    .line 168
    :cond_1c9
    add-int/lit8 v12, v12, 0x1

    .line 169
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/view/View;

    if-eqz v3, :cond_1d6

    check-cast v1, Landroid/view/View;

    goto :goto_1d7

    :cond_1d6
    const/4 v1, 0x0

    .line 170
    :goto_1d7
    goto :goto_1b7

    .line 171
    :cond_1d8
    add-int/lit8 v0, v4, 0x36

    int-to-long v13, v12

    aput-wide v13, v5, v0

    add-int/lit8 v0, v4, 0x37

    int-to-long v13, v2

    aput-wide v13, v5, v0

    .line 172
    add-int/lit8 v0, v4, 0x7c

    if-gt v12, v2, :cond_1e8

    if-eqz v1, :cond_1e9

    :cond_1e8
    move-wide v8, v10

    :cond_1e9
    aput-wide v8, v5, v0

    .line 174
    :cond_1eb
    if-eqz p2, :cond_211

    .line 175
    add-int/lit8 v0, v4, 0x3b

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    add-int/lit8 v0, v4, 0x3c

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    .line 176
    add-int/lit8 v0, v4, 0x3d

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getRight()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    add-int/lit8 v0, v4, 0x3e

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getBottom()I

    move-result v1

    int-to-long v1, v1

    aput-wide v1, v5, v0

    .line 178
    :cond_211
    add-int/2addr v4, v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    aput-wide v0, v5, v4

    .line 179
    return-void
.end method

.method public static show(Ljava/lang/Object;Landroid/view/SurfaceView;)V
    .registers 11

    .line 44
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->ui()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/4 v3, 0x4

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->observe(Ljava/lang/Object;Landroid/view/View;IIIIIZ)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 45
    :cond_11
    goto :goto_16

    :catchall_12
    move-exception v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->failActive()V

    .line 46
    :goto_16
    return-void
.end method

.method private static ui()Z
    .registers 2

    .line 25
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
