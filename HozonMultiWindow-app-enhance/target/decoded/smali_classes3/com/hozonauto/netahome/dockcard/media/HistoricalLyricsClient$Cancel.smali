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
.field private attempt:I

.field private volatile cancelled:Z

.field private connection:Ljava/net/HttpURLConnection;

.field private epoch:J

.field private provider:I

.field private trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const/4 v0, 0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attempt:I

    return-void
.end method

.method static synthetic access$002(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;I)I
    .registers 2

    .line 41
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->provider:I

    return p1
.end method


# virtual methods
.method declared-synchronized attach(Ljava/net/HttpURLConnection;)Z
    .registers 3

    monitor-enter p0

    .line 55
    :try_start_1
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancelled:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_d

    if-eqz v0, :cond_8

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 56
    :cond_8
    :try_start_8
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;
    :try_end_a
    .catchall {:try_start_8 .. :try_end_a} :catchall_d

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 54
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

    .line 63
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

    .line 64
    if-eqz v0, :cond_11

    .line 65
    :try_start_c
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception v0

    .line 67
    :cond_11
    :goto_11
    return-void

    .line 63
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

    .line 69
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancelled:Z

    if-nez v0, :cond_1f

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    cmp-long p1, v0, p1

    if-gez p1, :cond_17

    .line 71
    return-void

    .line 70
    :cond_17
    new-instance p1, Ljava/io/IOException;

    const-string p2, "deadline"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 69
    :cond_1f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method context(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)V
    .registers 4

    .line 48
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->epoch:J

    const/4 p1, 0x1

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attempt:I

    .line 49
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attempt:I

    iput p2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricAttempt:I

    .line 50
    :cond_17
    return-void
.end method

.method declared-synchronized detach(Ljava/net/HttpURLConnection;)V
    .registers 3

    monitor-enter p0

    .line 59
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;

    if-ne v0, p1, :cond_8

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->connection:Ljava/net/HttpURLConnection;
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 60
    :cond_8
    monitor-exit p0

    return-void

    .line 58
    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method event(IIJJJJ)V
    .registers 27

    .line 52
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->epoch:J

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->attempt:I

    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->provider:I

    move/from16 v6, p1

    move/from16 v7, p2

    move-wide/from16 v8, p3

    move-wide/from16 v10, p5

    move-wide/from16 v12, p7

    move-wide/from16 v14, p9

    invoke-static/range {v1 .. v15}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 53
    return-void
.end method
