.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;
.super Ljava/lang/Object;
.source "HistoricalLyricsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Cancel"
.end annotation


# instance fields
.field private volatile cancelled:Z

.field private connection:Ljava/net/HttpURLConnection;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized attach(Ljava/net/HttpURLConnection;)Z
    .registers 3

    monitor-enter p0

    .line 27
    :try_start_1
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancelled:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_d

    if-eqz v0, :cond_8

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 28
    :cond_8
    :try_start_8
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;
    :try_end_a
    .catchall {:try_start_8 .. :try_end_a} :catchall_d

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 26
    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method cancel()V
    .registers 3

    .line 35
    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancelled:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_12

    .line 36
    if-eqz v0, :cond_11

    .line 37
    :try_start_c
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception v0

    .line 39
    :cond_11
    :goto_11
    return-void

    .line 35
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method check(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancelled:Z

    if-nez v0, :cond_1f

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    cmp-long p1, v0, p1

    if-gez p1, :cond_17

    .line 43
    return-void

    .line 42
    :cond_17
    new-instance p1, Ljava/io/IOException;

    const-string p2, "deadline"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 41
    :cond_1f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method declared-synchronized detach(Ljava/net/HttpURLConnection;)V
    .registers 3

    monitor-enter p0

    .line 31
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;

    if-ne v0, p1, :cond_8

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 32
    :cond_8
    monitor-exit p0

    return-void

    .line 30
    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method
