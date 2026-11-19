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
    .registers 4

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    .line 132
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

    .line 133
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 134
    return-void
.end method


# virtual methods
.method cancel()V
    .registers 1

    .line 271
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V

    return-void
.end method

.method clearInspection()V
    .registers 2

    .line 270
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    return-void
.end method

.method clearMetadataMemo()V
    .registers 2

    .line 153
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-void
.end method

.method clearProjection()V
    .registers 2

    .line 154
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    return-void
.end method

.method close()V
    .registers 3

    .line 272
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

    .line 142
    if-eqz p1, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_b

    goto :goto_48

    .line 144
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

    .line 147
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    if-ne v0, p1, :cond_32

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-object p1

    .line 148
    :cond_32
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedRaw:Landroid/media/MediaMetadata;

    .line 149
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->restoreArtist(Landroid/media/MediaMetadata;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Landroid/media/MediaMetadata;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    .line 150
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projectedMetadata:Landroid/media/MediaMetadata;

    return-object p1

    .line 145
    :cond_3f
    :goto_3f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_42} :catch_43

    return-object p1

    .line 151
    :catch_43
    move-exception v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    return-object p1

    .line 142
    :cond_48
    :goto_48
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    return-object p1
.end method

.method projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    .registers 3

    .line 156
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_c
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 157
    :cond_f
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 158
    return-void
.end method

.method refresh()V
    .registers 2

    .line 140
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh(Z)V

    return-void
.end method

.method refresh(Z)V
    .registers 26

    .line 160
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    if-eqz v0, :cond_7

    return-void

    .line 161
    :cond_7
    const/4 v2, 0x0

    if-eqz p1, :cond_13

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    .line 162
    :cond_13
    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 164
    const/4 v7, 0x0

    :try_start_17
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v8, 0x16

    const/16 v9, 0xa

    invoke-static {v8, v9, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_29} :catch_2f7
    .catchall {:try_start_17 .. :try_end_29} :catchall_2f5

    .line 255
    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 164
    return-void

    .line 166
    :cond_2c
    :try_start_2c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v8

    .line 167
    const-string v0, "io.neta.music"

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_3c} :catch_2f7
    .catchall {:try_start_2c .. :try_end_3c} :catchall_2f5

    .line 168
    nop

    .line 169
    if-eqz v9, :cond_52

    :try_start_3f
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v10}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object v10

    invoke-static {v0, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_4d
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_4d} :catch_4f
    .catchall {:try_start_3f .. :try_end_4d} :catchall_2f5

    .line 170
    move-object v10, v0

    goto :goto_53

    :catch_4f
    move-exception v0

    move-object v10, v7

    goto :goto_53

    .line 169
    :cond_52
    move-object v10, v7

    .line 171
    :goto_53
    :try_start_53
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 172
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v12
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_5f} :catch_2f7
    .catchall {:try_start_53 .. :try_end_5f} :catchall_2f5

    .line 173
    if-eqz v9, :cond_73

    :try_start_61
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v13}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object v13

    invoke-static {v0, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_6f
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_6f} :catch_70
    .catchall {:try_start_61 .. :try_end_6f} :catchall_2f5

    .line 174
    goto :goto_74

    :catch_70
    move-exception v0

    move-object v0, v7

    goto :goto_74

    .line 173
    :cond_73
    move-object v0, v7

    .line 175
    :goto_74
    :try_start_74
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 176
    invoke-static {v10, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_74 .. :try_end_7a} :catch_2f7
    .catchall {:try_start_74 .. :try_end_7a} :catchall_2f5

    .line 177
    const-string v10, ""

    if-nez v8, :cond_80

    move-object v14, v7

    goto :goto_93

    :cond_80
    if-eqz v9, :cond_8e

    :try_start_82
    new-instance v14, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_88

    move-object v15, v10

    goto :goto_8a

    :cond_88
    iget-object v15, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    :goto_8a
    invoke-direct {v14, v8, v15}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    goto :goto_93

    :cond_8e
    new-instance v14, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v14, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    .line 178
    :goto_93
    if-nez v12, :cond_99

    move-object v15, v7

    const-wide/16 v16, 0x3e8

    goto :goto_b2

    :cond_99
    if-eqz v9, :cond_ab

    new-instance v15, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;
    :try_end_9d
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_9d} :catch_2f7
    .catchall {:try_start_82 .. :try_end_9d} :catchall_2f5

    if-nez v0, :cond_a3

    move-object v4, v10

    const-wide/16 v16, 0x3e8

    goto :goto_a7

    :cond_a3
    const-wide/16 v16, 0x3e8

    :try_start_a5
    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    :goto_a7
    invoke-direct {v15, v12, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    goto :goto_b2

    :cond_ab
    const-wide/16 v16, 0x3e8

    new-instance v15, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v15, v12}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    .line 179
    :goto_b2
    if-eqz v14, :cond_2d1

    invoke-virtual {v14, v15}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v12

    if-nez v12, :cond_c0

    const/16 v7, 0x11

    const/16 v15, 0x12

    goto/16 :goto_2d5

    .line 183
    :cond_c0
    if-nez v0, :cond_c9

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V

    goto :goto_cc

    :cond_c9
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    .line 184
    :goto_cc
    move v12, v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 185
    move/from16 v18, v12

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v14, v12}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v12

    .line 186
    if-eqz v11, :cond_10b

    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-eqz v15, :cond_10b

    .line 187
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v19

    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v15}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v21

    cmp-long v15, v19, v21

    if-lez v15, :cond_108

    .line 188
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v19

    add-long v19, v19, v16

    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    move-wide/from16 v22, v3

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v2

    iget-wide v5, v14, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v15, v2, v3, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$300(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v2

    cmp-long v2, v19, v2

    if-gez v2, :cond_10d

    move/from16 v2, v18

    goto :goto_10e

    .line 187
    :cond_108
    move-wide/from16 v22, v3

    goto :goto_10d

    .line 186
    :cond_10b
    move-wide/from16 v22, v3

    .line 188
    :cond_10d
    :goto_10d
    const/4 v2, 0x0

    .line 189
    :goto_10e
    if-nez v12, :cond_11f

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v14, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v3

    if-eqz v3, :cond_11f

    if-nez v0, :cond_11c

    if-eqz v13, :cond_11f

    :cond_11c
    move/from16 v3, v18

    goto :goto_120

    :cond_11f
    const/4 v3, 0x0

    .line 191
    :goto_120
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v14, v5}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v5

    move v13, v5

    const-wide/16 v4, 0x0

    if-eqz v13, :cond_12d

    if-eqz v2, :cond_131

    :cond_12d
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J
    :try_end_131
    .catch Ljava/lang/RuntimeException; {:try_start_a5 .. :try_end_131} :catch_2f3
    .catchall {:try_start_a5 .. :try_end_131} :catchall_2f5

    .line 192
    :cond_131
    const-string v13, "loading"

    if-eqz v0, :cond_14e

    :try_start_135
    iget-object v15, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_14e

    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v15, :cond_14e

    .line 193
    new-instance v15, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v15, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    iput-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-wide/16 v19, 0x7d0

    add-long v6, v22, v19

    iput-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J

    .line 195
    :cond_14e
    if-eqz v12, :cond_152

    if-eqz v2, :cond_172

    .line 196
    :cond_152
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v7, 0x11

    const/16 v15, 0x1d

    invoke-static {v15, v7, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    .line 197
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v14, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-eqz v6, :cond_168

    if-eqz v2, :cond_16b

    :cond_168
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 198
    :cond_16b
    if-eqz v3, :cond_16f

    if-eqz v2, :cond_172

    :cond_16f
    const/4 v6, 0x0

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 200
    :cond_172
    iput-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    .line 201
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v6, v6, v4

    if-eqz v6, :cond_19a

    if-eqz v11, :cond_19a

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v6

    move-object/from16 v19, v11

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v6, v6, v10

    if-ltz v6, :cond_19c

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v6, :cond_194

    if-nez v12, :cond_192

    if-eqz v3, :cond_194

    :cond_192
    if-eqz v2, :cond_19c

    .line 202
    :cond_194
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const/4 v10, 0x0

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    goto :goto_19c

    .line 201
    :cond_19a
    move-object/from16 v19, v11

    .line 203
    :cond_19c
    :goto_19c
    iget-wide v2, v14, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    move-object/from16 v6, v19

    move-wide/from16 v11, v22

    invoke-static {v6, v11, v12, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$400(Landroid/media/session/PlaybackState;JJ)Z

    move-result v2

    const/16 v3, 0x1e

    if-eqz v2, :cond_2bf

    move-wide/from16 v19, v4

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v2, v4, v19

    if-eqz v2, :cond_1b4

    goto/16 :goto_2bf

    .line 207
    :cond_1b4
    if-eqz v0, :cond_1d9

    .line 208
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v2, :cond_1ca

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v2

    if-eqz v2, :cond_1ca

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v14, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v2

    if-nez v2, :cond_1d4

    .line 209
    :cond_1ca
    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v0, v8}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->document(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 211
    :cond_1d4
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 212
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    .line 214
    :cond_1d9
    if-nez v0, :cond_1dd

    const/4 v2, 0x0

    goto :goto_1df

    :cond_1dd
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 215
    :goto_1df
    if-eqz v2, :cond_200

    .line 216
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v3, :cond_1eb

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eq v3, v0, :cond_313

    .line 217
    :cond_1eb
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 218
    invoke-virtual {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    .line 219
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v4, v1, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 220
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->accept(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;)V

    .line 221
    goto/16 :goto_313

    .line 223
    :cond_200
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v2, :cond_20d

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v2, :cond_20d

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 224
    :cond_20d
    if-eqz v0, :cond_220

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_220

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->loadingUntil:J

    cmp-long v2, v11, v4

    if-gez v2, :cond_220

    move/from16 v2, v18

    goto :goto_221

    :cond_220
    const/4 v2, 0x0

    .line 225
    :goto_221
    if-eqz v9, :cond_23e

    if-eqz v0, :cond_22d

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->hasArtist()Z

    move-result v0

    if-eqz v0, :cond_22d

    if-eqz v2, :cond_23e

    .line 226
    :cond_22d
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 227
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v2, :cond_237

    const-string v2, "\u7b49\u5f85\u6e90\u5e94\u7528\u5b8c\u6574\u6b4c\u8bcd"

    goto :goto_239

    :cond_237
    const-string v2, "\u6682\u4e0d\u53ef\u7528\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_239
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_313

    .line 228
    :cond_23e
    if-eqz p1, :cond_27d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_27d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v4, v19

    if-lez v0, :cond_27d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v11, v4

    if-ltz v0, :cond_27d

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    const/4 v2, 0x2

    if-ge v0, v2, :cond_27d

    .line 230
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_27d

    .line 231
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 232
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 233
    const/4 v10, 0x0

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 234
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 235
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto :goto_2be

    .line 236
    :cond_27d
    if-eqz p1, :cond_2be

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-nez v0, :cond_2be

    .line 237
    invoke-virtual {v1, v14}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    .line 238
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v2

    if-nez v2, :cond_29f

    .line 239
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x1d

    const/16 v15, 0x12

    invoke-static {v4, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 240
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7f3a\u5c11\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_313

    .line 242
    :cond_29f
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 243
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move/from16 v12, v18

    const/16 v4, 0x1d

    invoke-static {v4, v12, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 244
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v12, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 245
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto :goto_313

    .line 236
    :cond_2be
    :goto_2be
    goto :goto_313

    .line 204
    :cond_2bf
    :goto_2bf
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x13

    invoke-static {v3, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 205
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7b49\u5f85\u771f\u5b9e\u64ad\u653e\u72b6\u6001\uff0f\u8fdb\u5ea6"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto :goto_313

    .line 179
    :cond_2d1
    const/16 v7, 0x11

    const/16 v15, 0x12

    .line 180
    :goto_2d5
    if-nez v14, :cond_2d8

    goto :goto_2d9

    :cond_2d8
    move v15, v7

    :goto_2d9
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x1d

    invoke-static {v4, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 181
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v10, 0x0

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u6ca1\u6709\u7a33\u5b9a\u7684\u66f2\u76ee\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_2f2
    .catch Ljava/lang/RuntimeException; {:try_start_135 .. :try_end_2f2} :catch_2f3
    .catchall {:try_start_135 .. :try_end_2f2} :catchall_2f5

    goto :goto_313

    .line 251
    :catch_2f3
    move-exception v0

    goto :goto_2fa

    .line 255
    :catchall_2f5
    move-exception v0

    goto :goto_33d

    .line 251
    :catch_2f7
    move-exception v0

    const-wide/16 v16, 0x3e8

    .line 252
    :goto_2fa
    :try_start_2fa
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0xf

    const/16 v4, 0x1d

    invoke-static {v4, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 253
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v10, 0x0

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u4f1a\u8bdd\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_313
    .catchall {:try_start_2fa .. :try_end_313} :catchall_2f5

    .line 255
    :cond_313
    :goto_313
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 256
    nop

    .line 257
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_339

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    move-result-object v0

    if-ne v0, v1, :cond_339

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_339

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    if-nez v0, :cond_339

    .line 258
    const/4 v12, 0x1

    iput-boolean v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    move-wide/from16 v2, v16

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 260
    :cond_339
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 261
    return-void

    .line 255
    :goto_33d
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 256
    throw v0
.end method

.method retireRequest()V
    .registers 3

    .line 269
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

    .line 262
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->scheduled:Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    return-void
.end method

.method track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 12

    .line 264
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$504()J

    move-result-wide v8

    .line 266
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

    .line 136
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

    .line 137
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

    .line 138
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    .line 136
    :goto_43
    return v0
.end method
