.class final Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;
.super Ljava/lang/Object;
.source "LyricDiagnosticStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Budget"
.end annotation


# instance fields
.field at:J

.field final cap:I

.field final interval:J

.field tokens:I


# direct methods
.method constructor <init>(IJ)V
    .registers 4

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->cap:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->tokens:I

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->interval:J

    return-void
.end method


# virtual methods
.method declared-synchronized take()Z
    .registers 9

    monitor-enter p0

    .line 44
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 45
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->at:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_13

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->at:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_15

    :cond_13
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->at:J

    .line 46
    :cond_15
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->at:J

    sub-long v2, v0, v2

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->interval:J

    div-long/2addr v2, v6

    .line 47
    cmp-long v4, v2, v4

    if-lez v4, :cond_30

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->cap:I

    int-to-long v4, v4

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->tokens:I

    int-to-long v6, v6

    add-long/2addr v6, v2

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->tokens:I

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->at:J

    .line 48
    :cond_30
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->tokens:I
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_3f

    if-nez v0, :cond_37

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 49
    :cond_37
    :try_start_37
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->tokens:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->tokens:I
    :try_end_3d
    .catchall {:try_start_37 .. :try_end_3d} :catchall_3f

    monitor-exit p0

    return v1

    .line 43
    :catchall_3f
    move-exception v0

    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v0
.end method
