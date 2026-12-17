.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProviderGate"
.end annotation


# instance fields
.field private consecutiveFailures:I

.field private lastRequestAt:J

.field private final minimumIntervalMs:J

.field private retryAt:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    .line 951
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 952
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->minimumIntervalMs:J

    .line 953
    return-void
.end method


# virtual methods
.method declared-synchronized acquire(J)Z
    .locals 10

    monitor-enter p0

    .line 956
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 957
    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->retryAt:J

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-ltz v2, :cond_3

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    goto :goto_1

    .line 958
    :cond_0
    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->minimumIntervalMs:J

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->lastRequestAt:J

    sub-long v6, v0, v6

    sub-long/2addr v4, v6

    .line 959
    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->lastRequestAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v8, 0x0

    cmp-long v2, v6, v8

    if-eqz v2, :cond_2

    cmp-long v2, v4, v8

    if-lez v2, :cond_2

    .line 960
    add-long/2addr v0, v4

    cmp-long p1, v0, p1

    if-ltz p1, :cond_1

    monitor-exit p0

    return v3

    .line 962
    :cond_1
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 966
    goto :goto_0

    .line 963
    :catch_0
    move-exception p1

    .line 964
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 965
    monitor-exit p0

    return v3

    .line 968
    :cond_2
    :goto_0
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->lastRequestAt:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 969
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 957
    :cond_3
    :goto_1
    monitor-exit p0

    return v3

    .line 955
    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method declared-synchronized record(II)V
    .locals 2

    monitor-enter p0

    .line 973
    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    if-nez p2, :cond_0

    .line 974
    const/4 p1, 0x0

    :try_start_0
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->consecutiveFailures:I

    .line 975
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->retryAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 976
    monitor-exit p0

    return-void

    .line 978
    :cond_0
    const/16 v0, 0x1ad

    if-eq p1, v0, :cond_1

    const/16 v0, 0x1f4

    if-ge p1, v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_2

    .line 979
    :cond_1
    :try_start_1
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->consecutiveFailures:I

    add-int/lit8 p1, p1, 0x1

    const/4 p2, 0x6

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->consecutiveFailures:I

    .line 980
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->consecutiveFailures:I

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x5

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const-wide/16 v0, 0x1388

    shl-long p1, v0, p1

    const-wide/32 v0, 0x1d4c0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    .line 981
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;->retryAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 983
    :cond_2
    monitor-exit p0

    return-void

    .line 972
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
