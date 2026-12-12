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

.field diagnosticTrackEpoch:J

.field final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field final followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

.field followLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

.field inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

.field inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field loadingUntil:J

.field playback:Landroid/media/session/PlaybackState;

.field projectedMetadata:Landroid/media/MediaMetadata;

.field projectedRaw:Landroid/media/MediaMetadata;

.field projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

.field refreshing:Z

.field request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

.field retriesForSong:I

.field scheduled:Z

.field song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final token:Landroid/media/session/MediaSession$Token;

.field final trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final uid:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V
    .registers 5

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 141
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    .line 142
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez p1, :cond_25

    const/4 p1, -0x1

    goto :goto_2f

    :cond_25
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    :goto_2f
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->uid:I

    .line 143
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 144
    return-void
.end method


# virtual methods
.method cancel()V
    .registers 1

    .line 296
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V

    return-void
.end method

.method clearInspection()V
    .registers 2

    .line 295
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    return-void
.end method

.method clearMetadataMemo()V
    .registers 2

    .line 163
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-void
.end method

.method clearProjection()V
    .registers 2

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    return-void
.end method

.method close()V
    .registers 3

    .line 297
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J

    return-void
.end method

.method metadata(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 4

    .line 152
    if-eqz p1, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_b

    goto :goto_48

    .line 154
    :cond_b
    :try_start_b
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_3f

    .line 157
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    if-ne v0, p1, :cond_32

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-object p1

    .line 158
    :cond_32
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    .line 159
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->restoreArtist(Landroid/media/MediaMetadata;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Landroid/media/MediaMetadata;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    .line 160
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-object p1

    .line 155
    :cond_3f
    :goto_3f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_42} :catch_43

    return-object p1

    .line 161
    :catch_43
    move-exception v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    return-object p1

    .line 152
    :cond_48
    :goto_48
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    return-object p1
.end method

.method projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    .registers 3

    .line 166
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_c
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 167
    :cond_f
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 168
    return-void
.end method

.method refresh()V
    .registers 3

    .line 150
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh(ZZ)V

    return-void
.end method

.method refresh(ZZ)V
    .registers 48

    .line 170
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    if-eqz v0, :cond_7

    return-void

    .line 171
    :cond_7
    const/4 v2, 0x0

    if-eqz p1, :cond_13

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    .line 172
    :cond_13
    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 173
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v8

    .line 174
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    .line 176
    const-wide/16 v4, 0x3e8

    const/16 v28, 0x10

    const/4 v10, 0x0

    :try_start_21
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result v0
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_25} :catch_43b
    .catchall {:try_start_21 .. :try_end_25} :catchall_439

    if-nez v0, :cond_83

    .line 177
    move-wide v11, v4

    :try_start_28
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2e} :catch_7d
    .catchall {:try_start_28 .. :try_end_2e} :catchall_439

    .line 178
    if-eqz p2, :cond_33

    move/from16 v0, v28

    goto :goto_34

    :cond_33
    move v0, v2

    :goto_34
    or-int v18, p1, v0

    move-object v15, v7

    :try_start_37
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_39} :catch_76
    .catchall {:try_start_37 .. :try_end_39} :catchall_439

    .line 177
    move-wide/from16 v26, v6

    const/4 v6, 0x2

    move-object v7, v10

    const/4 v10, 0x0

    move-wide/from16 v19, v11

    const-wide/16 v11, -0x1

    move-object/from16 v21, v7

    move-object v7, v15

    const/16 v17, 0x1d

    move-wide v15, v13

    const-wide/16 v13, 0x0

    move/from16 v22, v17

    const/16 v17, 0x5

    move-wide/from16 v23, v19

    const-wide/16 v19, 0x0

    move-object/from16 v29, v21

    move/from16 v25, v22

    const-wide/16 v21, 0x0

    move-wide/from16 v30, v23

    const-wide/16 v23, 0x0

    move/from16 v32, v25

    const/16 v25, 0x0

    move/from16 v33, v3

    move-object/from16 v3, v29

    :try_start_64
    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    .line 179
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x16

    const/16 v5, 0xa

    invoke-static {v4, v5, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_73} :catch_43b
    .catchall {:try_start_64 .. :try_end_73} :catchall_439

    .line 280
    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 179
    return-void

    .line 274
    :catch_76
    move-exception v0

    move/from16 v33, v3

    move-object v3, v10

    :goto_7a
    move-object v7, v15

    goto/16 :goto_43c

    :catch_7d
    move-exception v0

    move/from16 v33, v3

    move-object v3, v10

    goto/16 :goto_43c

    .line 182
    :cond_83
    move/from16 v33, v3

    move-object v3, v10

    :try_start_86
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v4

    .line 183
    const-string v0, "io.neta.music"

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v29
    :try_end_96
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_96} :catch_43b
    .catchall {:try_start_86 .. :try_end_96} :catchall_439

    .line 184
    nop

    .line 185
    if-eqz v29, :cond_ab

    :try_start_99
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v10
    :try_end_a7
    .catch Ljava/lang/RuntimeException; {:try_start_99 .. :try_end_a7} :catch_a8
    .catchall {:try_start_99 .. :try_end_a7} :catchall_439

    .line 186
    goto :goto_ac

    :catch_a8
    move-exception v0

    move-object v10, v3

    goto :goto_ac

    .line 185
    :cond_ab
    move-object v10, v3

    .line 187
    :goto_ac
    :try_start_ac
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v5

    .line 188
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v6
    :try_end_b8
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_b8} :catch_43b
    .catchall {:try_start_ac .. :try_end_b8} :catchall_439

    .line 189
    if-eqz v29, :cond_cc

    :try_start_ba
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object v11

    invoke-static {v0, v6, v11}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_c8
    .catch Ljava/lang/RuntimeException; {:try_start_ba .. :try_end_c8} :catch_c9
    .catchall {:try_start_ba .. :try_end_c8} :catchall_439

    .line 190
    goto :goto_cd

    :catch_c9
    move-exception v0

    move-object v0, v3

    goto :goto_cd

    .line 189
    :cond_cc
    move-object v0, v3

    .line 191
    :goto_cd
    :try_start_cd
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 192
    invoke-static {v10, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_d3
    .catch Ljava/lang/RuntimeException; {:try_start_cd .. :try_end_d3} :catch_43b
    .catchall {:try_start_cd .. :try_end_d3} :catchall_439

    .line 193
    const-string v10, ""

    if-nez v4, :cond_d9

    move-object v12, v3

    goto :goto_ec

    :cond_d9
    if-eqz v29, :cond_e7

    :try_start_db
    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_e1

    move-object v13, v10

    goto :goto_e3

    :cond_e1
    iget-object v13, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    :goto_e3
    invoke-direct {v12, v4, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    goto :goto_ec

    :cond_e7
    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v12, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    .line 194
    :goto_ec
    if-nez v6, :cond_f0

    move-object v13, v3

    goto :goto_103

    :cond_f0
    if-eqz v29, :cond_fe

    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_f8

    move-object v14, v10

    goto :goto_fa

    :cond_f8
    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    :goto_fa
    invoke-direct {v13, v6, v14}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    goto :goto_103

    :cond_fe
    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v13, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V
    :try_end_103
    .catch Ljava/lang/RuntimeException; {:try_start_db .. :try_end_103} :catch_43b
    .catchall {:try_start_db .. :try_end_103} :catchall_439

    .line 195
    :goto_103
    move-object v15, v7

    if-eqz v12, :cond_3d6

    :try_start_106
    invoke-virtual {v12, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v13
    :try_end_10a
    .catch Ljava/lang/RuntimeException; {:try_start_106 .. :try_end_10a} :catch_3d0
    .catchall {:try_start_106 .. :try_end_10a} :catchall_439

    if-nez v13, :cond_119

    move-object v4, v5

    move-object v2, v12

    move-object v7, v15

    const/16 v3, 0x12

    const/16 v6, 0x1d

    const/16 v10, 0x11

    const-wide/16 v36, 0x0

    goto/16 :goto_3e1

    .line 201
    :cond_119
    if-nez v0, :cond_125

    :try_start_11b
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V
    :try_end_121
    .catch Ljava/lang/RuntimeException; {:try_start_11b .. :try_end_121} :catch_122
    .catchall {:try_start_11b .. :try_end_121} :catchall_439

    goto :goto_128

    .line 274
    :catch_122
    move-exception v0

    goto/16 :goto_7a

    .line 201
    :cond_125
    :try_start_125
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    :try_end_128
    .catch Ljava/lang/RuntimeException; {:try_start_125 .. :try_end_128} :catch_3d0
    .catchall {:try_start_125 .. :try_end_128} :catchall_439

    .line 202
    :goto_128
    move-object/from16 v17, v15

    :try_start_12a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 203
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v13
    :try_end_134
    .catch Ljava/lang/RuntimeException; {:try_start_12a .. :try_end_134} :catch_3cc
    .catchall {:try_start_12a .. :try_end_134} :catchall_439

    .line 204
    if-eqz v5, :cond_16d

    :try_start_136
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-eqz v2, :cond_16d

    .line 205
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v19

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v21

    cmp-long v2, v19, v21

    if-lez v2, :cond_165

    .line 206
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v19

    const-wide/16 v6, 0x3e8

    add-long v19, v19, v6

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v6

    move-object/from16 v25, v4

    iget-wide v3, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v2, v6, v7, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$300(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v2

    cmp-long v2, v19, v2

    if-gez v2, :cond_16f

    move/from16 v2, v33

    goto :goto_170

    .line 205
    :cond_165
    move-object/from16 v25, v4

    goto :goto_16f

    .line 274
    :catch_168
    move-exception v0

    move-object/from16 v7, v17

    goto/16 :goto_43c

    .line 204
    :cond_16d
    move-object/from16 v25, v4

    .line 206
    :cond_16f
    :goto_16f
    const/4 v2, 0x0

    .line 207
    :goto_170
    if-nez v13, :cond_181

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v3
    :try_end_178
    .catch Ljava/lang/RuntimeException; {:try_start_136 .. :try_end_178} :catch_168
    .catchall {:try_start_136 .. :try_end_178} :catchall_439

    if-eqz v3, :cond_181

    if-nez v0, :cond_17e

    if-eqz v11, :cond_181

    :cond_17e
    move/from16 v3, v33

    goto :goto_182

    :cond_181
    const/4 v3, 0x0

    .line 209
    :goto_182
    :try_start_182
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v4

    if-eqz v4, :cond_18c

    if-eqz v2, :cond_193

    :cond_18c
    const/4 v7, 0x0

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v6, 0x0

    iput-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J
    :try_end_193
    .catch Ljava/lang/RuntimeException; {:try_start_182 .. :try_end_193} :catch_3cc
    .catchall {:try_start_182 .. :try_end_193} :catchall_439

    .line 210
    :cond_193
    const-string v4, "loading"

    if-eqz v0, :cond_1b2

    :try_start_197
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1b2

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v6, :cond_1b2

    .line 211
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    move-object/from16 v7, v25

    invoke-direct {v6, v7, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v10, 0x7d0

    add-long/2addr v10, v14

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J
    :try_end_1b1
    .catch Ljava/lang/RuntimeException; {:try_start_197 .. :try_end_1b1} :catch_168
    .catchall {:try_start_197 .. :try_end_1b1} :catchall_439

    goto :goto_1b4

    .line 210
    :cond_1b2
    move-object/from16 v7, v25

    .line 213
    :goto_1b4
    if-eqz v13, :cond_1bc

    if-eqz v2, :cond_1b9

    goto :goto_1bc

    :cond_1b9
    const/16 v11, 0x1d

    goto :goto_1e2

    .line 214
    :cond_1bc
    :goto_1bc
    :try_start_1bc
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v10

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J

    .line 215
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    :try_end_1c4
    .catch Ljava/lang/RuntimeException; {:try_start_1bc .. :try_end_1c4} :catch_3cc
    .catchall {:try_start_1bc .. :try_end_1c4} :catchall_439

    const/16 v10, 0x11

    const/16 v11, 0x1d

    :try_start_1c8
    invoke-static {v11, v10, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    .line 216
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-eqz v6, :cond_1d8

    if-eqz v2, :cond_1db

    :cond_1d8
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 217
    :cond_1db
    if-eqz v3, :cond_1df

    if-eqz v2, :cond_1e2

    :cond_1df
    const/4 v6, 0x0

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 219
    :cond_1e2
    :goto_1e2
    iput-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;
    :try_end_1e6
    .catch Ljava/lang/RuntimeException; {:try_start_1c8 .. :try_end_1e6} :catch_3c6
    .catchall {:try_start_1c8 .. :try_end_1e6} :catchall_439

    .line 220
    move-object v6, v12

    :try_start_1e7
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_1e9
    .catch Ljava/lang/RuntimeException; {:try_start_1e7 .. :try_end_1e9} :catch_3cc
    .catchall {:try_start_1e7 .. :try_end_1e9} :catchall_439

    const-wide/16 v21, 0x0

    cmp-long v10, v11, v21

    if-eqz v10, :cond_210

    if-eqz v5, :cond_210

    :try_start_1f1
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v10

    move v12, v2

    move/from16 v18, v3

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v2, v10, v2

    if-ltz v2, :cond_213

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v2, :cond_208

    if-nez v13, :cond_206

    if-eqz v18, :cond_208

    :cond_206
    if-eqz v12, :cond_213

    .line 221
    :cond_208
    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;
    :try_end_20f
    .catch Ljava/lang/RuntimeException; {:try_start_1f1 .. :try_end_20f} :catch_168
    .catchall {:try_start_1f1 .. :try_end_20f} :catchall_439

    goto :goto_213

    .line 220
    :cond_210
    move v12, v2

    move/from16 v18, v3

    .line 222
    :cond_213
    :goto_213
    :try_start_213
    iget-wide v2, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v5, v14, v15, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$400(Landroid/media/session/PlaybackState;JJ)Z

    move-result v2

    .line 223
    move-object v3, v4

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-object v10, v5

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move/from16 v19, v12

    move-wide v11, v14

    move v15, v13

    iget-wide v13, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    move/from16 v32, v2

    move-object/from16 v20, v3

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    .line 224
    move-object/from16 v26, v6

    if-nez v32, :cond_238

    move-object/from16 v27, v7

    move-object/from16 v7, v17

    move/from16 v17, v33

    const-wide/16 v21, 0x0

    goto :goto_249

    :cond_238
    move-object/from16 v27, v7

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_23c
    .catch Ljava/lang/RuntimeException; {:try_start_213 .. :try_end_23c} :catch_3cc
    .catchall {:try_start_213 .. :try_end_23c} :catchall_439

    const-wide/16 v21, 0x0

    cmp-long v6, v6, v21

    move-object/from16 v7, v17

    if-eqz v6, :cond_247

    const/16 v17, 0x2

    goto :goto_249

    :cond_247
    const/16 v17, 0x0

    .line 225
    :goto_249
    if-nez v15, :cond_24d

    const/4 v6, 0x2

    goto :goto_24e

    :cond_24d
    const/4 v6, 0x0

    :goto_24e
    or-int v6, p1, v6

    if-eqz v19, :cond_254

    const/4 v15, 0x4

    goto :goto_255

    :cond_254
    const/4 v15, 0x0

    :goto_255
    or-int/2addr v6, v15

    if-eqz v18, :cond_25b

    const/16 v15, 0x8

    goto :goto_25c

    :cond_25b
    const/4 v15, 0x0

    :goto_25c
    or-int/2addr v6, v15

    if-eqz p2, :cond_262

    move/from16 v15, v28

    goto :goto_263

    :cond_262
    const/4 v15, 0x0

    :goto_263
    or-int v18, v6, v15

    move-wide/from16 v34, v2

    :try_start_267
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J

    .line 223
    const/4 v6, 0x2

    move-object/from16 v15, v20

    const-wide/16 v19, 0x0

    move-wide/from16 v36, v21

    const-wide/16 v21, 0x0

    const-wide/16 v38, 0x3e8

    const-wide/16 v23, 0x0

    const/16 v40, 0x1d

    const/16 v25, 0x0

    move-object/from16 v41, v15

    move-wide/from16 v15, v34

    move-wide/from16 v43, v2

    move-object/from16 v2, v26

    move-object/from16 v3, v27

    move-wide/from16 v26, v43

    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    move-object v4, v10

    .line 226
    const/16 v5, 0x1e

    if-eqz v32, :cond_3af

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_290
    .catch Ljava/lang/RuntimeException; {:try_start_267 .. :try_end_290} :catch_3c4
    .catchall {:try_start_267 .. :try_end_290} :catchall_439

    cmp-long v6, v13, v36

    if-eqz v6, :cond_298

    const/16 v6, 0x1d

    goto/16 :goto_3b1

    .line 230
    :cond_298
    if-eqz v0, :cond_2bd

    .line 231
    :try_start_29a
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v6, :cond_2ae

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v6

    if-eqz v6, :cond_2ae

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-nez v6, :cond_2b8

    .line 232
    :cond_2ae
    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->document(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 234
    :cond_2b8
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 235
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    :try_end_2bd
    .catch Ljava/lang/RuntimeException; {:try_start_29a .. :try_end_2bd} :catch_43b
    .catchall {:try_start_29a .. :try_end_2bd} :catchall_439

    .line 237
    :cond_2bd
    if-nez v0, :cond_2c1

    const/4 v10, 0x0

    goto :goto_2c3

    :cond_2c1
    :try_start_2c1
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    :try_end_2c3
    .catch Ljava/lang/RuntimeException; {:try_start_2c1 .. :try_end_2c3} :catch_3c4
    .catchall {:try_start_2c1 .. :try_end_2c3} :catchall_439

    .line 238
    :goto_2c3
    if-eqz v10, :cond_2e4

    .line 239
    :try_start_2c5
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v3, :cond_2cf

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eq v3, v0, :cond_47a

    .line 240
    :cond_2cf
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 241
    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v2

    .line 242
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v3, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 243
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->accept(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;)V
    :try_end_2e2
    .catch Ljava/lang/RuntimeException; {:try_start_2c5 .. :try_end_2e2} :catch_43b
    .catchall {:try_start_2c5 .. :try_end_2e2} :catchall_439

    .line 244
    goto/16 :goto_47a

    .line 246
    :cond_2e4
    :try_start_2e4
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;
    :try_end_2e6
    .catch Ljava/lang/RuntimeException; {:try_start_2e4 .. :try_end_2e6} :catch_3c4
    .catchall {:try_start_2e4 .. :try_end_2e6} :catchall_439

    if-eqz v3, :cond_2f1

    :try_start_2e8
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v3, :cond_2f1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 247
    :cond_2f1
    if-eqz v0, :cond_306

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    move-object/from16 v15, v41

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_306

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J

    cmp-long v3, v11, v13

    if-gez v3, :cond_306

    move/from16 v3, v33

    goto :goto_307

    :cond_306
    const/4 v3, 0x0

    .line 248
    :goto_307
    if-eqz v29, :cond_324

    if-eqz v0, :cond_313

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->hasArtist()Z

    move-result v0

    if-eqz v0, :cond_313

    if-eqz v3, :cond_324

    .line 249
    :cond_313
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 250
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v3, :cond_31d

    const-string v2, "\u7b49\u5f85\u6e90\u5e94\u7528\u5b8c\u6574\u6b4c\u8bcd"

    goto :goto_31f

    :cond_31d
    const-string v2, "\u6682\u4e0d\u53ef\u7528\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_31f
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_47a

    .line 251
    :cond_324
    if-eqz p1, :cond_36b

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_36b

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v13, v36

    if-lez v0, :cond_36b

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v11, v13

    if-ltz v0, :cond_36b

    .line 252
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceRetryAt()J

    move-result-wide v13

    cmp-long v0, v11, v13

    if-ltz v0, :cond_36b

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    const/4 v3, 0x2

    if-ge v0, v3, :cond_36b

    .line 253
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_36b

    .line 254
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 255
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 256
    const/4 v3, 0x0

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 257
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 258
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V
    :try_end_36a
    .catch Ljava/lang/RuntimeException; {:try_start_2e8 .. :try_end_36a} :catch_43b
    .catchall {:try_start_2e8 .. :try_end_36a} :catchall_439

    goto :goto_3ad

    .line 259
    :cond_36b
    if-eqz p1, :cond_3ad

    :try_start_36d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-nez v0, :cond_3ad

    .line 260
    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    .line 261
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v2

    if-nez v2, :cond_38d

    .line 262
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    :try_end_37d
    .catch Ljava/lang/RuntimeException; {:try_start_36d .. :try_end_37d} :catch_3c4
    .catchall {:try_start_36d .. :try_end_37d} :catchall_439

    const/16 v3, 0x12

    const/16 v6, 0x1d

    :try_start_381
    invoke-static {v6, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 263
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7f3a\u5c11\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_47a

    .line 265
    :cond_38d
    const/16 v6, 0x1d

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 266
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move/from16 v2, v33

    invoke-static {v6, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 267
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v5, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 268
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto/16 :goto_47a

    .line 259
    :cond_3ad
    :goto_3ad
    goto/16 :goto_47a

    .line 226
    :cond_3af
    const/16 v6, 0x1d

    .line 227
    :goto_3b1
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x13

    invoke-static {v5, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 228
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7b49\u5f85\u771f\u5b9e\u64ad\u653e\u72b6\u6001\uff0f\u8fdb\u5ea6"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_47a

    .line 274
    :catch_3c4
    move-exception v0

    goto :goto_3d2

    :catch_3c6
    move-exception v0

    move v6, v11

    move-object/from16 v7, v17

    goto/16 :goto_437

    :catch_3cc
    move-exception v0

    move-object/from16 v7, v17

    goto :goto_3d2

    :catch_3d0
    move-exception v0

    move-object v7, v15

    :goto_3d2
    const/16 v6, 0x1d

    goto/16 :goto_437

    .line 195
    :cond_3d6
    move-object v4, v5

    move-object v2, v12

    move-object v7, v15

    const/16 v3, 0x12

    const/16 v6, 0x1d

    const/16 v10, 0x11

    const-wide/16 v36, 0x0

    .line 196
    :goto_3e1
    move v13, v10

    move-object v10, v4

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 197
    if-nez v2, :cond_3ea

    goto :goto_3ee

    :cond_3ea
    iget-wide v11, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    move-wide/from16 v36, v11

    :goto_3ee
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    if-eqz p2, :cond_3f5

    move/from16 v0, v28

    goto :goto_3f6

    :cond_3f5
    const/4 v0, 0x0

    :goto_3f6
    or-int v18, p1, v0

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J
    :try_end_3fa
    .catch Ljava/lang/RuntimeException; {:try_start_381 .. :try_end_3fa} :catch_436
    .catchall {:try_start_381 .. :try_end_3fa} :catchall_439

    .line 196
    move/from16 v25, v6

    const/4 v6, 0x2

    move-wide/from16 v26, v14

    move-wide v15, v11

    const-wide/16 v11, -0x1

    const/16 v17, 0x3

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    move/from16 v42, v25

    const/16 v25, 0x0

    move v0, v13

    move-wide/from16 v13, v36

    move/from16 v3, v42

    :try_start_413
    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    .line 198
    if-nez v2, :cond_41b

    const/16 v6, 0x12

    goto :goto_41c

    :cond_41b
    move v6, v0

    :goto_41c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 199
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u6ca1\u6709\u7a33\u5b9a\u7684\u66f2\u76ee\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_433
    .catch Ljava/lang/RuntimeException; {:try_start_413 .. :try_end_433} :catch_434
    .catchall {:try_start_413 .. :try_end_433} :catchall_439

    goto :goto_47a

    .line 274
    :catch_434
    move-exception v0

    goto :goto_43e

    :catch_436
    move-exception v0

    :goto_437
    move v3, v6

    goto :goto_43e

    .line 280
    :catchall_439
    move-exception v0

    goto :goto_4a4

    .line 274
    :catch_43b
    move-exception v0

    :goto_43c
    const/16 v3, 0x1d

    .line 275
    :goto_43e
    :try_start_43e
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    .line 276
    if-eqz p2, :cond_447

    goto :goto_449

    :cond_447
    const/16 v28, 0x0

    :goto_449
    or-int v18, p1, v28

    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J

    .line 275
    const/4 v6, 0x2

    move-wide v15, v10

    const/4 v10, 0x0

    move-wide/from16 v26, v12

    const-wide/16 v11, -0x1

    const-wide/16 v13, 0x0

    const/16 v17, 0x4

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    .line 277
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0xf

    invoke-static {v3, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 278
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u4f1a\u8bdd\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_47a
    .catchall {:try_start_43e .. :try_end_47a} :catchall_439

    .line 280
    :cond_47a
    :goto_47a
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 281
    nop

    .line 282
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_4a0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    move-result-object v0

    if-ne v0, v1, :cond_4a0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_4a0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    if-nez v0, :cond_4a0

    .line 283
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v6, 0x3e8

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 285
    :cond_4a0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 286
    return-void

    .line 280
    :goto_4a4
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 281
    throw v0
.end method

.method retireRequest()V
    .registers 3

    .line 294
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    :cond_c
    return-void
.end method

.method public run()V
    .registers 2

    .line 287
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    return-void
.end method

.method track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 12

    .line 289
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$504()J

    move-result-wide v8

    .line 291
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_26

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "session-metadata-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_28

    :cond_26
    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    :goto_28
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    iget-object v5, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-direct/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    return-object v0
.end method

.method valid()Z
    .registers 4

    .line 146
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

    .line 147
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

    .line 148
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    .line 146
    :goto_43
    return v0
.end method
