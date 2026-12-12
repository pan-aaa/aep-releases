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

.field deterministicHeld:Z

.field diagnosticTrackEpoch:J

.field final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field final followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

.field followLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

.field inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

.field inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field loadingUntil:J

.field metadataGate:I

.field metadataStableAt:J

.field playback:Landroid/media/session/PlaybackState;

.field projectedMetadata:Landroid/media/MediaMetadata;

.field projectedRaw:Landroid/media/MediaMetadata;

.field projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

.field refreshing:Z

.field request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

.field retainedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field retainedProvider:I

.field retriesForSong:I

.field scheduled:Z

.field searchAttempts:I

.field song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final token:Landroid/media/session/MediaSession$Token;

.field final trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final uid:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V
    .registers 5

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 132
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataGate:I

    .line 147
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    .line 148
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez p1, :cond_27

    goto :goto_31

    :cond_27
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p1

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    :goto_31
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->uid:I

    .line 149
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 150
    return-void
.end method


# virtual methods
.method cancel()V
    .registers 1

    .line 322
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V

    return-void
.end method

.method clearInspection()V
    .registers 2

    .line 321
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    return-void
.end method

.method clearMetadataMemo()V
    .registers 2

    .line 169
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-void
.end method

.method clearProjection()V
    .registers 2

    .line 170
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    return-void
.end method

.method close()V
    .registers 3

    .line 323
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

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J

    return-void
.end method

.method metadata(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 4

    .line 158
    if-eqz p1, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_b

    goto :goto_48

    .line 160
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

    .line 163
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    if-ne v0, p1, :cond_32

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-object p1

    .line 164
    :cond_32
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    .line 165
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->restoreArtist(Landroid/media/MediaMetadata;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Landroid/media/MediaMetadata;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    .line 166
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-object p1

    .line 161
    :cond_3f
    :goto_3f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_42} :catch_43

    return-object p1

    .line 167
    :catch_43
    move-exception v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    return-object p1

    .line 158
    :cond_48
    :goto_48
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    return-object p1
.end method

.method metadataObservation(ILcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)V
    .registers 22

    .line 309
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataGate:I

    if-ne v3, v1, :cond_b

    return-void

    :cond_b
    iput v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataGate:I

    .line 310
    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J

    if-nez v1, :cond_16

    const/4 v3, 0x1

    move v10, v3

    goto :goto_1e

    .line 311
    :cond_16
    const/4 v3, 0x2

    if-ne v1, v3, :cond_1c

    const/16 v3, 0x12

    goto :goto_1d

    :cond_1c
    const/4 v3, 0x7

    :goto_1d
    move v10, v3

    :goto_1e
    int-to-long v11, v1

    .line 312
    if-nez v2, :cond_24

    const-wide/16 v13, 0x0

    goto :goto_2b

    :cond_24
    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    int-to-long v13, v1

    :goto_2b
    if-nez v2, :cond_30

    const-wide/16 v7, 0x0

    goto :goto_37

    :cond_30
    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    int-to-long v7, v1

    :goto_37
    if-nez v2, :cond_3c

    const-wide/16 v17, 0x0

    goto :goto_40

    :cond_3c
    iget-wide v1, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    move-wide/from16 v17, v1

    .line 310
    :goto_40
    move-wide v15, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x7

    invoke-static/range {v4 .. v18}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 313
    return-void
.end method

.method projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    .registers 3

    .line 172
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_c
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 173
    :cond_f
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 174
    return-void
.end method

.method refresh()V
    .registers 3

    .line 156
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh(ZZ)V

    return-void
.end method

.method refresh(ZZ)V
    .registers 50

    .line 176
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    if-eqz v0, :cond_7

    return-void

    .line 177
    :cond_7
    const/4 v2, 0x0

    if-eqz p1, :cond_13

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    .line 178
    :cond_13
    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 179
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v8

    .line 180
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    .line 182
    const-wide/16 v4, 0x3e8

    const/16 v28, 0x10

    const/4 v10, 0x0

    :try_start_21
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result v0
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_25} :catch_4f0
    .catchall {:try_start_21 .. :try_end_25} :catchall_4ee

    if-nez v0, :cond_83

    .line 183
    move-wide v11, v4

    :try_start_28
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_2e} :catch_7d
    .catchall {:try_start_28 .. :try_end_2e} :catchall_4ee

    .line 184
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
    .catchall {:try_start_37 .. :try_end_39} :catchall_4ee

    .line 183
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

    .line 185
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x16

    const/16 v5, 0xa

    invoke-static {v4, v5, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_73} :catch_4f0
    .catchall {:try_start_64 .. :try_end_73} :catchall_4ee

    .line 297
    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 185
    return-void

    .line 291
    :catch_76
    move-exception v0

    move/from16 v33, v3

    move-object v3, v10

    move-object v7, v15

    goto/16 :goto_4f1

    :catch_7d
    move-exception v0

    move/from16 v33, v3

    move-object v3, v10

    goto/16 :goto_4f1

    .line 188
    :cond_83
    move/from16 v33, v3

    move-object v3, v10

    :try_start_86
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v4

    .line 189
    const-string v0, "io.neta.music"

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v29
    :try_end_96
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_96} :catch_4f0
    .catchall {:try_start_86 .. :try_end_96} :catchall_4ee

    .line 190
    nop

    .line 191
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
    .catchall {:try_start_99 .. :try_end_a7} :catchall_4ee

    .line 192
    goto :goto_ac

    :catch_a8
    move-exception v0

    move-object v10, v3

    goto :goto_ac

    .line 191
    :cond_ab
    move-object v10, v3

    .line 193
    :goto_ac
    :try_start_ac
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v5

    .line 194
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v6
    :try_end_b8
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_b8} :catch_4f0
    .catchall {:try_start_ac .. :try_end_b8} :catchall_4ee

    .line 195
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
    .catchall {:try_start_ba .. :try_end_c8} :catchall_4ee

    .line 196
    goto :goto_cd

    :catch_c9
    move-exception v0

    move-object v0, v3

    goto :goto_cd

    .line 195
    :cond_cc
    move-object v0, v3

    .line 197
    :goto_cd
    :try_start_cd
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 198
    invoke-static {v10, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_d3
    .catch Ljava/lang/RuntimeException; {:try_start_cd .. :try_end_d3} :catch_4f0
    .catchall {:try_start_cd .. :try_end_d3} :catchall_4ee

    .line 199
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

    .line 200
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
    .catch Ljava/lang/RuntimeException; {:try_start_db .. :try_end_103} :catch_4f0
    .catchall {:try_start_db .. :try_end_103} :catchall_4ee

    .line 201
    :goto_103
    move-object/from16 v16, v7

    if-eqz v12, :cond_477

    :try_start_107
    invoke-virtual {v12, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v13
    :try_end_10b
    .catch Ljava/lang/RuntimeException; {:try_start_107 .. :try_end_10b} :catch_470
    .catchall {:try_start_107 .. :try_end_10b} :catchall_4ee

    if-nez v13, :cond_11c

    move-object v4, v5

    move-object v3, v12

    move-object/from16 v7, v16

    const/4 v2, 0x3

    const/16 v5, 0x12

    const/16 v6, 0x1d

    const/16 v10, 0x11

    const-wide/16 v39, 0x0

    goto/16 :goto_484

    .line 208
    :cond_11c
    if-nez v0, :cond_12a

    :try_start_11e
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V
    :try_end_124
    .catch Ljava/lang/RuntimeException; {:try_start_11e .. :try_end_124} :catch_125
    .catchall {:try_start_11e .. :try_end_124} :catchall_4ee

    goto :goto_12d

    .line 291
    :catch_125
    move-exception v0

    move-object/from16 v7, v16

    goto/16 :goto_4f1

    .line 208
    :cond_12a
    :try_start_12a
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    .line 209
    :goto_12d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 210
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v13
    :try_end_137
    .catch Ljava/lang/RuntimeException; {:try_start_12a .. :try_end_137} :catch_470
    .catchall {:try_start_12a .. :try_end_137} :catchall_4ee

    .line 211
    if-eqz v5, :cond_16b

    :try_start_139
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-eqz v2, :cond_16b

    .line 212
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v20

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v22

    cmp-long v2, v20, v22

    if-lez v2, :cond_168

    .line 213
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v20

    const-wide/16 v6, 0x3e8

    add-long v20, v20, v6

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v6

    move-object/from16 v24, v4

    iget-wide v3, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v2, v6, v7, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$300(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v2

    cmp-long v2, v20, v2

    if-gez v2, :cond_16d

    move/from16 v2, v33

    goto :goto_16e

    .line 212
    :cond_168
    move-object/from16 v24, v4

    goto :goto_16d

    .line 211
    :cond_16b
    move-object/from16 v24, v4

    .line 213
    :cond_16d
    :goto_16d
    const/4 v2, 0x0

    .line 214
    :goto_16e
    if-nez v13, :cond_17f

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v3
    :try_end_176
    .catch Ljava/lang/RuntimeException; {:try_start_139 .. :try_end_176} :catch_125
    .catchall {:try_start_139 .. :try_end_176} :catchall_4ee

    if-eqz v3, :cond_17f

    if-nez v0, :cond_17c

    if-eqz v11, :cond_17f

    :cond_17c
    move/from16 v3, v33

    goto :goto_180

    :cond_17f
    const/4 v3, 0x0

    .line 216
    :goto_180
    :try_start_180
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v4

    if-eqz v4, :cond_18a

    if-eqz v2, :cond_191

    :cond_18a
    const/4 v7, 0x0

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v6, 0x0

    iput-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J
    :try_end_191
    .catch Ljava/lang/RuntimeException; {:try_start_180 .. :try_end_191} :catch_470
    .catchall {:try_start_180 .. :try_end_191} :catchall_4ee

    .line 217
    :cond_191
    const-string v4, "loading"

    if-eqz v0, :cond_1b0

    :try_start_195
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1b0

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v6, :cond_1b0

    .line 218
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    move-object/from16 v7, v24

    invoke-direct {v6, v7, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v10, 0x7d0

    add-long/2addr v10, v14

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J
    :try_end_1af
    .catch Ljava/lang/RuntimeException; {:try_start_195 .. :try_end_1af} :catch_125
    .catchall {:try_start_195 .. :try_end_1af} :catchall_4ee

    goto :goto_1b2

    .line 217
    :cond_1b0
    move-object/from16 v7, v24

    .line 220
    :goto_1b2
    if-eqz v13, :cond_1ba

    if-eqz v2, :cond_1b7

    goto :goto_1ba

    :cond_1b7
    const/16 v11, 0x1d

    goto :goto_1ef

    .line 221
    :cond_1ba
    :goto_1ba
    :try_start_1ba
    iput-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataStableAt:J

    const/4 v6, -0x1

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataGate:I

    const/4 v6, 0x0

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v6, 0x0

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedProvider:I

    .line 222
    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    .line 223
    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->deterministicHeld:Z

    .line 224
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v10

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J

    .line 225
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    :try_end_1d1
    .catch Ljava/lang/RuntimeException; {:try_start_1ba .. :try_end_1d1} :catch_470
    .catchall {:try_start_1ba .. :try_end_1d1} :catchall_4ee

    const/16 v10, 0x11

    const/16 v11, 0x1d

    :try_start_1d5
    invoke-static {v11, v10, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    .line 226
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v12, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-eqz v6, :cond_1e5

    if-eqz v2, :cond_1e8

    :cond_1e5
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 227
    :cond_1e8
    if-eqz v3, :cond_1ec

    if-eqz v2, :cond_1ef

    :cond_1ec
    const/4 v6, 0x0

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 229
    :cond_1ef
    :goto_1ef
    iput-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;
    :try_end_1f3
    .catch Ljava/lang/RuntimeException; {:try_start_1d5 .. :try_end_1f3} :catch_46a
    .catchall {:try_start_1d5 .. :try_end_1f3} :catchall_4ee

    .line 230
    move-object v6, v12

    :try_start_1f4
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataStableAt:J

    sub-long v10, v14, v11

    const-wide/16 v35, 0x2ee

    cmp-long v10, v10, v35

    if-gez v10, :cond_201

    move/from16 v10, v33

    goto :goto_20e

    :cond_201
    invoke-virtual {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trackShape(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v10

    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v10

    if-eqz v10, :cond_20d

    const/4 v10, 0x0

    goto :goto_20e

    :cond_20d
    const/4 v10, 0x2

    :goto_20e
    invoke-virtual {v1, v10, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataObservation(ILcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)V

    .line 231
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_213
    .catch Ljava/lang/RuntimeException; {:try_start_1f4 .. :try_end_213} :catch_470
    .catchall {:try_start_1f4 .. :try_end_213} :catchall_4ee

    const-wide/16 v22, 0x0

    cmp-long v11, v11, v22

    if-eqz v11, :cond_238

    if-eqz v5, :cond_238

    :try_start_21b
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v11

    move-wide/from16 v20, v11

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v10, v20, v10

    if-ltz v10, :cond_238

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v10, :cond_231

    if-nez v13, :cond_22f

    if-eqz v3, :cond_231

    :cond_22f
    if-eqz v2, :cond_238

    .line 232
    :cond_231
    const-wide/16 v10, 0x0

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const/4 v10, 0x0

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;
    :try_end_238
    .catch Ljava/lang/RuntimeException; {:try_start_21b .. :try_end_238} :catch_125
    .catchall {:try_start_21b .. :try_end_238} :catchall_4ee

    .line 233
    :cond_238
    :try_start_238
    iget-wide v10, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v5, v14, v15, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$400(Landroid/media/session/PlaybackState;JJ)Z

    move-result v32

    .line 234
    move-object v10, v4

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-object v11, v10

    move-object v10, v5

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-object/from16 v20, v11

    move-wide v11, v14

    move v15, v13

    iget-wide v13, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    move/from16 v21, v2

    move/from16 v24, v3

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    .line 235
    if-nez v32, :cond_25c

    move-wide/from16 v26, v2

    move/from16 v17, v33

    const/16 v2, 0x12

    const-wide/16 v22, 0x0

    goto :goto_26f

    :cond_25c
    move-wide/from16 v26, v2

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const-wide/16 v22, 0x0

    cmp-long v2, v2, v22

    if-eqz v2, :cond_26b

    const/16 v2, 0x12

    const/16 v17, 0x2

    goto :goto_26f

    :cond_26b
    const/16 v2, 0x12

    const/16 v17, 0x0

    .line 236
    :goto_26f
    if-nez v15, :cond_273

    const/4 v3, 0x2

    goto :goto_274

    :cond_273
    const/4 v3, 0x0

    :goto_274
    or-int v3, p1, v3

    if-eqz v21, :cond_27a

    const/4 v15, 0x4

    goto :goto_27b

    :cond_27a
    const/4 v15, 0x0

    :goto_27b
    or-int/2addr v3, v15

    if-eqz v24, :cond_281

    const/16 v15, 0x8

    goto :goto_282

    :cond_281
    const/4 v15, 0x0

    :goto_282
    or-int/2addr v3, v15

    if-eqz p2, :cond_288

    move/from16 v15, v28

    goto :goto_289

    :cond_288
    const/4 v15, 0x0

    :goto_289
    or-int/2addr v3, v15

    move/from16 v21, v3

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J
    :try_end_28e
    .catch Ljava/lang/RuntimeException; {:try_start_238 .. :try_end_28e} :catch_470
    .catchall {:try_start_238 .. :try_end_28e} :catchall_4ee

    .line 234
    move-object/from16 v24, v6

    const/4 v6, 0x2

    move-object/from16 v37, v20

    const/16 v38, 0x2

    const-wide/16 v19, 0x0

    move/from16 v18, v21

    move-wide/from16 v39, v22

    const/16 v23, 0x3

    const-wide/16 v21, 0x0

    move/from16 v42, v23

    move-object/from16 v41, v24

    const-wide/16 v23, 0x0

    const/16 v43, 0x1d

    const/16 v25, 0x0

    move-wide/from16 v45, v2

    move-object v2, v7

    move-object/from16 v7, v16

    move-wide/from16 v15, v26

    move-wide/from16 v26, v45

    move-object/from16 v44, v37

    move-object/from16 v3, v41

    :try_start_2b6
    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    move-object v4, v10

    .line 237
    const/16 v5, 0x1e

    if-eqz v32, :cond_453

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J
    :try_end_2c0
    .catch Ljava/lang/RuntimeException; {:try_start_2b6 .. :try_end_2c0} :catch_468
    .catchall {:try_start_2b6 .. :try_end_2c0} :catchall_4ee

    cmp-long v6, v13, v39

    if-eqz v6, :cond_2c8

    const/16 v6, 0x1d

    goto/16 :goto_455

    .line 241
    :cond_2c8
    if-eqz v0, :cond_2ed

    .line 242
    :try_start_2ca
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v6, :cond_2de

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v6

    if-eqz v6, :cond_2de

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v3, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-nez v6, :cond_2e8

    .line 243
    :cond_2de
    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->document(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 245
    :cond_2e8
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 246
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    :try_end_2ed
    .catch Ljava/lang/RuntimeException; {:try_start_2ca .. :try_end_2ed} :catch_4f0
    .catchall {:try_start_2ca .. :try_end_2ed} :catchall_4ee

    .line 248
    :cond_2ed
    if-nez v0, :cond_2f1

    const/4 v10, 0x0

    goto :goto_2f3

    :cond_2f1
    :try_start_2f1
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    :try_end_2f3
    .catch Ljava/lang/RuntimeException; {:try_start_2f1 .. :try_end_2f3} :catch_468
    .catchall {:try_start_2f1 .. :try_end_2f3} :catchall_4ee

    .line 249
    :goto_2f3
    if-eqz v10, :cond_314

    .line 250
    :try_start_2f5
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v2, :cond_2ff

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eq v2, v0, :cond_52f

    .line 251
    :cond_2ff
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 252
    invoke-virtual {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v2

    .line 253
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v3, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 254
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->accept(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;)V
    :try_end_312
    .catch Ljava/lang/RuntimeException; {:try_start_2f5 .. :try_end_312} :catch_4f0
    .catchall {:try_start_2f5 .. :try_end_312} :catchall_4ee

    .line 255
    goto/16 :goto_52f

    .line 257
    :cond_314
    :try_start_314
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;
    :try_end_316
    .catch Ljava/lang/RuntimeException; {:try_start_314 .. :try_end_316} :catch_468
    .catchall {:try_start_314 .. :try_end_316} :catchall_4ee

    if-eqz v2, :cond_321

    :try_start_318
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v2, :cond_321

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 258
    :cond_321
    if-eqz v0, :cond_336

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    move-object/from16 v10, v44

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_336

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J

    cmp-long v2, v11, v13

    if-gez v2, :cond_336

    move/from16 v2, v33

    goto :goto_337

    :cond_336
    const/4 v2, 0x0

    .line 259
    :goto_337
    if-eqz v29, :cond_354

    if-eqz v0, :cond_343

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->hasArtist()Z

    move-result v0

    if-eqz v0, :cond_343

    if-eqz v2, :cond_354

    .line 260
    :cond_343
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 261
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v2, :cond_34d

    const-string v2, "\u7b49\u5f85\u6e90\u5e94\u7528\u5b8c\u6574\u6b4c\u8bcd"

    goto :goto_34f

    :cond_34d
    const-string v2, "\u6682\u4e0d\u53ef\u7528\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_34f
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_52f

    .line 262
    :cond_354
    if-eqz p1, :cond_3be

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_3be

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v13, v39

    if-lez v0, :cond_3be

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v11, v13

    if-ltz v0, :cond_3be

    .line 263
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceRetryAt()J

    move-result-wide v13

    cmp-long v0, v11, v13

    if-ltz v0, :cond_3bc

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    const/4 v10, 0x2

    if-ge v0, v10, :cond_3bc

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    const/4 v2, 0x3

    if-ge v0, v2, :cond_3bf

    .line 264
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    if-ne v0, v2, :cond_3bf

    .line 265
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 266
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 267
    const/4 v3, 0x0

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 268
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 269
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v11, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    add-int/lit8 v13, v0, 0x1

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    int-to-long v2, v0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x5

    const/16 v16, 0x0

    const-wide/16 v19, 0x0

    move-wide/from16 v17, v2

    invoke-static/range {v10 .. v24}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 270
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V
    :try_end_3ba
    .catch Ljava/lang/RuntimeException; {:try_start_318 .. :try_end_3ba} :catch_4f0
    .catchall {:try_start_318 .. :try_end_3ba} :catchall_4ee

    goto/16 :goto_451

    .line 263
    :cond_3bc
    const/4 v2, 0x3

    goto :goto_3bf

    .line 262
    :cond_3be
    const/4 v2, 0x3

    .line 271
    :cond_3bf
    :goto_3bf
    if-eqz p1, :cond_451

    :try_start_3c1
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-nez v0, :cond_451

    .line 272
    invoke-virtual {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    .line 273
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v3

    if-nez v3, :cond_3e1

    .line 274
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    :try_end_3d1
    .catch Ljava/lang/RuntimeException; {:try_start_3c1 .. :try_end_3d1} :catch_468
    .catchall {:try_start_3c1 .. :try_end_3d1} :catchall_4ee

    const/16 v5, 0x12

    const/16 v6, 0x1d

    :try_start_3d5
    invoke-static {v6, v5, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 275
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7f3a\u5c11\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_52f

    .line 276
    :cond_3e1
    const/16 v6, 0x1d

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v3, :cond_423

    .line 277
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedProvider:I

    iput v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    .line 278
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-eqz v2, :cond_402

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedProvider:I

    iput v3, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricProvider:I

    .line 279
    :cond_402
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v10, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    iget v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedProvider:I

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/4 v15, 0x6

    const/16 v16, 0x1

    const-wide/16 v17, 0x1

    const-wide/16 v19, 0x0

    invoke-static/range {v10 .. v24}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 280
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->accept(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;)V

    goto/16 :goto_52f

    .line 281
    :cond_423
    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataStableAt:J

    sub-long v14, v11, v3

    cmp-long v3, v14, v35

    if-ltz v3, :cond_52f

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    if-ge v3, v2, :cond_52f

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->deterministicHeld:Z

    if-nez v2, :cond_52f

    .line 282
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 283
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move/from16 v2, v33

    invoke-static {v6, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 284
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v5, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 285
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto/16 :goto_52f

    .line 271
    :cond_451
    :goto_451
    goto/16 :goto_52f

    .line 237
    :cond_453
    const/16 v6, 0x1d

    .line 238
    :goto_455
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x13

    invoke-static {v5, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 239
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7b49\u5f85\u771f\u5b9e\u64ad\u653e\u72b6\u6001\uff0f\u8fdb\u5ea6"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_52f

    .line 291
    :catch_468
    move-exception v0

    goto :goto_473

    :catch_46a
    move-exception v0

    move v6, v11

    move-object/from16 v7, v16

    goto/16 :goto_4ec

    :catch_470
    move-exception v0

    move-object/from16 v7, v16

    :goto_473
    const/16 v6, 0x1d

    goto/16 :goto_4ec

    .line 201
    :cond_477
    move-object v4, v5

    move-object v3, v12

    move-object/from16 v7, v16

    const/4 v2, 0x3

    const/16 v5, 0x12

    const/16 v6, 0x1d

    const/16 v10, 0x11

    const-wide/16 v39, 0x0

    .line 202
    :goto_484
    move v13, v10

    move-object v10, v4

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move v15, v5

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 203
    if-nez v3, :cond_490

    move-wide/from16 v11, v39

    goto :goto_492

    :cond_490
    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J
    :try_end_492
    .catch Ljava/lang/RuntimeException; {:try_start_3d5 .. :try_end_492} :catch_4eb
    .catchall {:try_start_3d5 .. :try_end_492} :catchall_4ee

    :goto_492
    move-object/from16 v16, v7

    :try_start_494
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    if-eqz p2, :cond_49b

    move/from16 v0, v28

    goto :goto_49c

    :cond_49b
    const/4 v0, 0x0

    :goto_49c
    or-int v18, p1, v0

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J
    :try_end_4a0
    .catch Ljava/lang/RuntimeException; {:try_start_494 .. :try_end_4a0} :catch_125
    .catchall {:try_start_494 .. :try_end_4a0} :catchall_4ee

    .line 202
    move/from16 v34, v15

    move-wide/from16 v45, v6

    move-object/from16 v7, v16

    move-wide/from16 v15, v45

    const/4 v6, 0x2

    move-wide/from16 v26, v13

    move-wide v13, v11

    const-wide/16 v11, -0x1

    const/16 v25, 0x1d

    const/16 v17, 0x3

    const/16 v0, 0x11

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    move/from16 v32, v25

    const/16 v25, 0x0

    move/from16 v2, v32

    :try_start_4c0
    invoke-static/range {v4 .. v27}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJIJ)V

    .line 204
    if-nez v3, :cond_4c8

    move/from16 v6, v34

    goto :goto_4c9

    :cond_4c8
    move v6, v0

    :goto_4c9
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v2, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 205
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v6, 0x0

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v4, "\u6ca1\u6709\u7a33\u5b9a\u7684\u66f2\u76ee\u4fe1\u606f"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 206
    move-wide/from16 v10, v39

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataStableAt:J

    const/4 v0, 0x3

    invoke-virtual {v1, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadataObservation(ILcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)V
    :try_end_4e8
    .catch Ljava/lang/RuntimeException; {:try_start_4c0 .. :try_end_4e8} :catch_4e9
    .catchall {:try_start_4c0 .. :try_end_4e8} :catchall_4ee

    goto :goto_52f

    .line 291
    :catch_4e9
    move-exception v0

    goto :goto_4f3

    :catch_4eb
    move-exception v0

    :goto_4ec
    move v2, v6

    goto :goto_4f3

    .line 297
    :catchall_4ee
    move-exception v0

    goto :goto_559

    .line 291
    :catch_4f0
    move-exception v0

    :goto_4f1
    const/16 v2, 0x1d

    .line 292
    :goto_4f3
    :try_start_4f3
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    .line 293
    if-eqz p2, :cond_4fc

    goto :goto_4fe

    :cond_4fc
    const/16 v28, 0x0

    :goto_4fe
    or-int v18, p1, v28

    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J

    .line 292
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

    .line 294
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v3, 0xf

    invoke-static {v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 295
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u4f1a\u8bdd\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_52f
    .catchall {:try_start_4f3 .. :try_end_52f} :catchall_4ee

    .line 297
    :cond_52f
    :goto_52f
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 298
    nop

    .line 299
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_555

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    move-result-object v0

    if-ne v0, v1, :cond_555

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_555

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    if-nez v0, :cond_555

    .line 300
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v6, 0x3e8

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 302
    :cond_555
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 303
    return-void

    .line 297
    :goto_559
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 298
    throw v0
.end method

.method retireRequest()V
    .registers 3

    .line 320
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

    .line 304
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    return-void
.end method

.method track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 12

    .line 315
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$504()J

    move-result-wide v8

    .line 317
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

.method trackShape(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 12

    .line 306
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    const-string v2, "local"

    goto :goto_13

    :cond_11
    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->id:Ljava/lang/String;

    :goto_13
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    iget-object v5, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->album:Ljava/lang/String;

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    const-wide/16 v8, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    return-object v0
.end method

.method valid()Z
    .registers 4

    .line 152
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

    .line 153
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

    .line 154
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    .line 152
    :goto_43
    return v0
.end method
