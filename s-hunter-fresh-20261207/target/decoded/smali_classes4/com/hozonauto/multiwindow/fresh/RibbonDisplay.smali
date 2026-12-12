.class public final Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;
.super Ljava/lang/Object;
.source "RibbonDisplay.java"


# static fields
.field private static last:I

.field private static nnp:I

.field private static pilot:I

.field private static requestedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->last:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized nnp(I)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 16
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    if-eq v1, p0, :cond_0

    sput p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    :cond_0
    monitor-exit v0

    return-void

    .line 15
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized pending()I
    .locals 9

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 29
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const/4 v2, -0x1

    if-gez v1, :cond_0

    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez v1, :cond_0

    monitor-exit v0

    return v2

    .line 30
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->projected()I

    move-result v1

    .line 31
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 32
    if-ltz v1, :cond_2

    sget v5, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->last:I

    if-ne v1, v5, :cond_1

    sget-wide v5, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_1

    sget-wide v5, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x3e8

    cmp-long v5, v5, v7

    if-gez v5, :cond_1

    goto :goto_0

    .line 33
    :cond_1
    sput v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->last:I

    .line 34
    sput-wide v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    monitor-exit v0

    return v1

    .line 32
    :cond_2
    :goto_0
    monitor-exit v0

    return v2

    .line 28
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static declared-synchronized pilot(I)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 12
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    if-eq v1, p0, :cond_0

    sput p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    :cond_0
    monitor-exit v0

    return-void

    .line 11
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized project(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 22
    const v1, 0x21400844

    if-eq p0, v1, :cond_0

    monitor-exit v0

    return-object p1

    .line 23
    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    nop

    .line 25
    :try_start_1
    sget p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    const-string p1, "2"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit v0

    return-object p1

    .line 21
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 24
    :catch_0
    move-exception p0

    monitor-exit v0

    return-object p1
.end method

.method private static projected()I
    .locals 2

    .line 19
    sget v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_0
    return v1
.end method

.method public static declared-synchronized submitted(I)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 39
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    sget v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    invoke-static {v1, v2, p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonDisplay(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    monitor-exit v0

    return-void

    .line 38
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
