.class final Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;
.super Ljava/lang/Object;
.source "ExternalLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Binding"
.end annotation


# instance fields
.field awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field awaitUpdate:J

.field closed:Z

.field final context:Landroid/content/Context;

.field final controller:Landroid/media/session/MediaController;

.field final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field playback:Landroid/media/session/PlaybackState;

.field refreshing:Z

.field request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

.field retriesForSong:I

.field song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final token:Landroid/media/session/MediaSession$Token;

.field final trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final uid:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V
    .registers 4

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    .line 99
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez p1, :cond_1f

    const/4 p1, -0x1

    goto :goto_29

    :cond_1f
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    :goto_29
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->uid:I

    .line 100
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 101
    return-void
.end method


# virtual methods
.method cancel()V
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    :cond_c
    return-void
.end method

.method close()V
    .registers 2

    .line 171
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    return-void
.end method

.method refresh()V
    .registers 30

    .line 108
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    if-eqz v0, :cond_7

    return-void

    .line 109
    :cond_7
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 110
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 112
    const/4 v5, 0x0

    :try_start_12
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result v7

    if-nez v7, :cond_27

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v7, 0x16

    const/16 v8, 0xa

    invoke-static {v7, v8, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_24} :catch_1da
    .catchall {:try_start_12 .. :try_end_24} :catchall_1d8

    .line 164
    iput-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 112
    return-void

    .line 114
    :cond_27
    :try_start_27
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v7

    .line 115
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v8

    .line 116
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v9}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v9

    .line 117
    if-nez v7, :cond_3d

    const/4 v10, 0x0

    goto :goto_42

    :cond_3d
    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v10, v7}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    .line 118
    :goto_42
    if-nez v9, :cond_46

    const/4 v7, 0x0

    goto :goto_4b

    :cond_46
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v7, v9}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    .line 119
    :goto_4b
    const/16 v11, 0x11

    if-eqz v10, :cond_1b5

    invoke-virtual {v10, v7}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v7

    if-nez v7, :cond_5c

    move-object v7, v10

    const/16 v14, 0x12

    const-wide/16 v16, 0x3e8

    goto/16 :goto_1ba

    .line 123
    :cond_5c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 124
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v7}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v7

    .line 125
    if-eqz v8, :cond_99

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-eqz v14, :cond_99

    .line 126
    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v14
    :try_end_70
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_70} :catch_1da
    .catchall {:try_start_27 .. :try_end_70} :catchall_1d8

    const-wide/16 v16, 0x3e8

    :try_start_72
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v2

    cmp-long v2, v14, v2

    if-lez v2, :cond_96

    .line 127
    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v2

    add-long v2, v2, v16

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    move/from16 v18, v7

    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v6

    iget-wide v4, v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v14, v6, v7, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$300(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_9d

    move v2, v0

    goto :goto_9e

    .line 126
    :cond_96
    move/from16 v18, v7

    goto :goto_9d

    .line 125
    :cond_99
    move/from16 v18, v7

    const-wide/16 v16, 0x3e8

    .line 127
    :cond_9d
    :goto_9d
    const/4 v2, 0x0

    .line 128
    :goto_9e
    if-eqz v18, :cond_a2

    if-eqz v2, :cond_af

    :cond_a2
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x1d

    invoke-static {v4, v11, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    const/4 v3, 0x0

    iput v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 129
    :cond_af
    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    .line 130
    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_d6

    if-eqz v8, :cond_d6

    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v3

    move-object v7, v10

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v3, v3, v9

    if-ltz v3, :cond_d7

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v3, :cond_d0

    if-eqz v18, :cond_d0

    if-eqz v2, :cond_d7

    .line 131
    :cond_d0
    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const/4 v15, 0x0

    iput-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    goto :goto_d7

    .line 130
    :cond_d6
    move-object v7, v10

    .line 132
    :cond_d7
    :goto_d7
    iget-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v8, v12, v13, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$400(Landroid/media/session/PlaybackState;JJ)Z

    move-result v2

    const/16 v3, 0x1e

    if-eqz v2, :cond_1a3

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v2, v9, v5

    if-eqz v2, :cond_e9

    goto/16 :goto_1a3

    .line 135
    :cond_e9
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v2, :cond_126

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v9, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v2, v9, v5

    if-lez v2, :cond_126

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v2, v12, v4

    if-ltz v2, :cond_126

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    const/4 v4, 0x2

    if-ge v2, v4, :cond_126

    .line 137
    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_126

    .line 138
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 139
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 140
    const/4 v15, 0x0

    iput-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 141
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v0, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 142
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto/16 :goto_1a2

    .line 143
    :cond_126
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-nez v2, :cond_1a2

    .line 144
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$504()J

    move-result-wide v4

    .line 146
    new-instance v19, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 147
    iget-object v6, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_150

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "session-metadata-"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_152

    :cond_150
    iget-object v6, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    :goto_152
    move-object/from16 v21, v6

    iget-object v6, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    iget-object v8, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    iget-object v9, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    iget-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    move/from16 v20, v2

    move-wide/from16 v27, v4

    move-object/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v24, v9

    move-wide/from16 v25, v10

    invoke-direct/range {v19 .. v28}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    move-object/from16 v2, v19

    .line 149
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v4

    if-nez v4, :cond_185

    .line 150
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x1d

    const/16 v14, 0x12

    invoke-static {v4, v14, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 151
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7f3a\u5c11\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_1f3

    .line 153
    :cond_185
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v4, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 154
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x1d

    invoke-static {v4, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 155
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 156
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto :goto_1f3

    .line 143
    :cond_1a2
    :goto_1a2
    goto :goto_1f3

    .line 133
    :cond_1a3
    :goto_1a3
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x13

    invoke-static {v3, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 134
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7b49\u5f85\u771f\u5b9e\u64ad\u653e\u72b6\u6001\uff0f\u8fdb\u5ea6"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto :goto_1f3

    .line 119
    :cond_1b5
    move-object v7, v10

    const/16 v14, 0x12

    const-wide/16 v16, 0x3e8

    .line 120
    :goto_1ba
    if-nez v7, :cond_1be

    move v9, v14

    goto :goto_1bf

    :cond_1be
    move v9, v11

    :goto_1bf
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x1d

    invoke-static {v4, v9, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 121
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    const/4 v15, 0x0

    iput-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u6ca1\u6709\u7a33\u5b9a\u7684\u66f2\u76ee\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_1d5
    .catch Ljava/lang/RuntimeException; {:try_start_72 .. :try_end_1d5} :catch_1d6
    .catchall {:try_start_72 .. :try_end_1d5} :catchall_1d8

    goto :goto_1f3

    .line 160
    :catch_1d6
    move-exception v0

    goto :goto_1dd

    .line 164
    :catchall_1d8
    move-exception v0

    goto :goto_216

    .line 160
    :catch_1da
    move-exception v0

    const-wide/16 v16, 0x3e8

    .line 161
    :goto_1dd
    :try_start_1dd
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0xf

    const/16 v4, 0x1d

    invoke-static {v4, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 162
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    const/4 v15, 0x0

    iput-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u4f1a\u8bdd\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_1f3
    .catchall {:try_start_1dd .. :try_end_1f3} :catchall_1d8

    .line 164
    :goto_1f3
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 165
    nop

    .line 166
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_212

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    move-result-object v0

    if-ne v0, v1, :cond_212

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_212

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    move-wide/from16 v2, v16

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 167
    :cond_212
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 168
    return-void

    .line 164
    :goto_216
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 165
    throw v0
.end method

.method public run()V
    .registers 1

    .line 169
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    return-void
.end method

.method valid()Z
    .registers 4

    .line 103
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_42

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    move-result-object v0

    if-ne v0, p0, :cond_42

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    .line 104
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->uid:I

    .line 105
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    .line 103
    :goto_43
    return v0
.end method
