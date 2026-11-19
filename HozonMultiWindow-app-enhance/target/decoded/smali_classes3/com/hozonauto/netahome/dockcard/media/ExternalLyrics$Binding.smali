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

.field playback:Landroid/media/session/PlaybackState;

.field projectedMetadata:Landroid/media/MediaMetadata;

.field projectedRaw:Landroid/media/MediaMetadata;

.field projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

.field refreshing:Z

.field request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

.field retriesForSong:I

.field song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

.field sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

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

    .line 266
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V

    return-void
.end method

.method clearInspection()V
    .registers 2

    .line 265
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
    .registers 2

    .line 267
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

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
    .registers 24

    .line 160
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    if-eqz v0, :cond_7

    return-void

    .line 161
    :cond_7
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 162
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 164
    const/4 v6, 0x0

    const/4 v7, 0x0

    :try_start_13
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x16

    const/16 v8, 0xa

    invoke-static {v2, v8, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_25} :catch_2c3
    .catchall {:try_start_13 .. :try_end_25} :catchall_2c1

    .line 252
    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 164
    return-void

    .line 166
    :cond_28
    :try_start_28
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v8

    .line 167
    const-string v0, "io.neta.music"

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_38
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_38} :catch_2c3
    .catchall {:try_start_28 .. :try_end_38} :catchall_2c1

    .line 168
    nop

    .line 169
    if-eqz v9, :cond_4e

    :try_start_3b
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v10}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object v10

    invoke-static {v0, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_49} :catch_4b
    .catchall {:try_start_3b .. :try_end_49} :catchall_2c1

    .line 170
    move-object v10, v0

    goto :goto_4f

    :catch_4b
    move-exception v0

    move-object v10, v7

    goto :goto_4f

    .line 169
    :cond_4e
    move-object v10, v7

    .line 171
    :goto_4f
    :try_start_4f
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 172
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v12
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_5b} :catch_2c3
    .catchall {:try_start_4f .. :try_end_5b} :catchall_2c1

    .line 173
    if-eqz v9, :cond_6f

    :try_start_5d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v9}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    invoke-static {v0, v12, v9}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0
    :try_end_6b
    .catch Ljava/lang/RuntimeException; {:try_start_5d .. :try_end_6b} :catch_6c
    .catchall {:try_start_5d .. :try_end_6b} :catchall_2c1

    .line 174
    goto :goto_70

    :catch_6c
    move-exception v0

    move-object v0, v7

    goto :goto_70

    .line 173
    :cond_6f
    move-object v0, v7

    .line 175
    :goto_70
    :try_start_70
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 176
    invoke-static {v10, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    move-result-object v0

    .line 177
    if-nez v8, :cond_7a

    move-object v10, v7

    goto :goto_89

    :cond_7a
    if-nez v0, :cond_82

    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v10, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    goto :goto_89

    :cond_82
    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iget-object v13, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-direct {v10, v8, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    .line 178
    :goto_89
    if-nez v12, :cond_8d

    move-object v13, v7

    goto :goto_9c

    :cond_8d
    if-nez v0, :cond_95

    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-direct {v13, v12}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;)V

    goto :goto_9c

    :cond_95
    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-direct {v13, v12, v14}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    .line 179
    :goto_9c
    const/16 v14, 0x11

    if-eqz v10, :cond_29c

    invoke-virtual {v10, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v13

    if-nez v13, :cond_ac

    const/16 v2, 0x12

    const-wide/16 v17, 0x3e8

    goto/16 :goto_2a0

    .line 183
    :cond_ac
    if-nez v0, :cond_b5

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearInspection()V

    goto :goto_b8

    :cond_b5
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    :try_end_b8
    .catch Ljava/lang/RuntimeException; {:try_start_70 .. :try_end_b8} :catch_2c3
    .catchall {:try_start_70 .. :try_end_b8} :catchall_2c1

    .line 184
    :goto_b8
    const-wide/16 v15, 0x3e8

    :try_start_ba
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 185
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v13}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v13
    :try_end_c4
    .catch Ljava/lang/RuntimeException; {:try_start_ba .. :try_end_c4} :catch_298
    .catchall {:try_start_ba .. :try_end_c4} :catchall_2c1

    .line 186
    if-eqz v11, :cond_ff

    move-wide/from16 v17, v15

    :try_start_c8
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-eqz v15, :cond_fa

    .line 187
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v15

    move/from16 v19, v2

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v20

    cmp-long v2, v15, v20

    if-lez v2, :cond_f7

    .line 188
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v15

    add-long v15, v15, v17

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    move/from16 v21, v13

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v12

    iget-wide v5, v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v2, v12, v13, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$300(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v5

    cmp-long v2, v15, v5

    if-gez v2, :cond_105

    move/from16 v2, v19

    goto :goto_106

    .line 187
    :cond_f7
    move/from16 v21, v13

    goto :goto_105

    .line 186
    :cond_fa
    move/from16 v19, v2

    move/from16 v21, v13

    goto :goto_105

    :cond_ff
    move/from16 v19, v2

    move/from16 v21, v13

    move-wide/from16 v17, v15

    .line 188
    :cond_105
    :goto_105
    const/4 v2, 0x0

    .line 189
    :goto_106
    if-nez v21, :cond_11f

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v5}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v5

    if-eqz v5, :cond_11f

    if-nez v0, :cond_11c

    if-nez v9, :cond_11c

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    .line 190
    invoke-virtual {v10, v5}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v5

    if-eqz v5, :cond_11f

    :cond_11c
    move/from16 v5, v19

    goto :goto_120

    :cond_11f
    const/4 v5, 0x0

    .line 191
    :goto_120
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v6, :cond_130

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-eqz v6, :cond_12e

    if-eqz v2, :cond_130

    :cond_12e
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    .line 192
    :cond_130
    if-eqz v21, :cond_134

    if-eqz v2, :cond_152

    .line 193
    :cond_134
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v9, 0x1d

    invoke-static {v9, v14, v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    .line 194
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v6

    if-eqz v6, :cond_148

    if-eqz v2, :cond_14b

    :cond_148
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearMetadataMemo()V

    .line 195
    :cond_14b
    if-eqz v5, :cond_14f

    if-eqz v2, :cond_152

    :cond_14f
    const/4 v6, 0x0

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 197
    :cond_152
    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    .line 198
    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const-wide/16 v14, 0x0

    cmp-long v6, v12, v14

    if-eqz v6, :cond_17b

    if-eqz v11, :cond_17b

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v12

    move-object v9, v8

    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v7, v12, v7

    if-ltz v7, :cond_17c

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v7, :cond_175

    if-nez v21, :cond_173

    if-eqz v5, :cond_175

    :cond_173
    if-eqz v2, :cond_17c

    .line 199
    :cond_175
    iput-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const/4 v6, 0x0

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    goto :goto_17c

    .line 198
    :cond_17b
    move-object v9, v8

    .line 200
    :cond_17c
    :goto_17c
    iget-wide v7, v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    invoke-static {v11, v3, v4, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$400(Landroid/media/session/PlaybackState;JJ)Z

    move-result v2

    const/16 v5, 0x1e

    if-eqz v2, :cond_286

    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v2, v7, v14

    if-eqz v2, :cond_18e

    goto/16 :goto_286

    .line 204
    :cond_18e
    if-eqz v0, :cond_1b3

    .line 205
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v2, :cond_1a4

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-virtual {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v2

    if-eqz v2, :cond_1a4

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->same(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v2

    if-nez v2, :cond_1ae

    .line 206
    :cond_1a4
    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->document()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 208
    :cond_1ae
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspected:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 209
    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->projection(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    .line 211
    :cond_1b3
    if-nez v0, :cond_1b7

    const/4 v2, 0x0

    goto :goto_1b9

    :cond_1b7
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->inspectedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 212
    :goto_1b9
    if-eqz v2, :cond_1e3

    .line 213
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v3, :cond_1c5

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eq v3, v0, :cond_1d8

    .line 214
    :cond_1c5
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 215
    invoke-virtual {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    .line 216
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v4, v1, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 217
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->accept(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;)V

    .line 220
    :cond_1d8
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    const-string v2, ""

    invoke-direct {v0, v9, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;-><init>(Landroid/media/MediaMetadata;Ljava/lang/String;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    goto/16 :goto_2df

    .line 222
    :cond_1e3
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_1f0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_1f0

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retireRequest()V

    .line 223
    :cond_1f0
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-eqz v0, :cond_205

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->sourceBase:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    invoke-virtual {v10, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->sameBase(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Z

    move-result v0

    if-eqz v0, :cond_205

    .line 224
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u6682\u4e0d\u53ef\u7528\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_2df

    .line 225
    :cond_205
    if-eqz p1, :cond_244

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-eqz v0, :cond_244

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v7, v14

    if-lez v0, :cond_244

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v0, v3, v7

    if-ltz v0, :cond_244

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    const/4 v2, 0x2

    if-ge v0, v2, :cond_244

    .line 227
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_244

    .line 228
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 229
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 230
    const/4 v6, 0x0

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->close()V

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    .line 231
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 232
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto :goto_285

    .line 233
    :cond_244
    if-eqz p1, :cond_285

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-nez v0, :cond_285

    .line 234
    invoke-virtual {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    .line 235
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v2

    if-nez v2, :cond_266

    .line 236
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x12

    const/16 v9, 0x1d

    invoke-static {v9, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 237
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7f3a\u5c11\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto/16 :goto_2df

    .line 239
    :cond_266
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 240
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move/from16 v2, v19

    const/16 v9, 0x1d

    invoke-static {v9, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 241
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v5, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 242
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V

    goto :goto_2df

    .line 233
    :cond_285
    :goto_285
    goto :goto_2df

    .line 201
    :cond_286
    :goto_286
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x13

    invoke-static {v5, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 202
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u7b49\u5f85\u771f\u5b9e\u64ad\u653e\u72b6\u6001\uff0f\u8fdb\u5ea6"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto :goto_2df

    .line 248
    :catch_298
    move-exception v0

    move-wide/from16 v17, v15

    goto :goto_2c6

    .line 179
    :cond_29c
    const/16 v2, 0x12

    const-wide/16 v17, 0x3e8

    .line 180
    :goto_2a0
    if-nez v10, :cond_2a4

    move v12, v2

    goto :goto_2a5

    :cond_2a4
    move v12, v14

    :goto_2a5
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v9, 0x1d

    invoke-static {v9, v12, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 181
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v6, 0x0

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u6ca1\u6709\u7a33\u5b9a\u7684\u66f2\u76ee\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_2be
    .catch Ljava/lang/RuntimeException; {:try_start_c8 .. :try_end_2be} :catch_2bf
    .catchall {:try_start_c8 .. :try_end_2be} :catchall_2c1

    goto :goto_2df

    .line 248
    :catch_2bf
    move-exception v0

    goto :goto_2c6

    .line 252
    :catchall_2c1
    move-exception v0

    goto :goto_302

    .line 248
    :catch_2c3
    move-exception v0

    const-wide/16 v17, 0x3e8

    .line 249
    :goto_2c6
    :try_start_2c6
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0xf

    const/16 v9, 0x1d

    invoke-static {v9, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 250
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    const/4 v6, 0x0

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u4f1a\u8bdd\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_2df
    .catchall {:try_start_2c6 .. :try_end_2df} :catchall_2c1

    .line 252
    :goto_2df
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 253
    nop

    .line 254
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_2fe

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    move-result-object v0

    if-ne v0, v1, :cond_2fe

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_2fe

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    move-wide/from16 v2, v17

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 255
    :cond_2fe
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 256
    return-void

    .line 252
    :goto_302
    const/4 v6, 0x0

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refreshing:Z

    .line 253
    throw v0
.end method

.method retireRequest()V
    .registers 3

    .line 264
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
    .registers 1

    .line 257
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    return-void
.end method

.method track(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 12

    .line 259
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$504()J

    move-result-wide v8

    .line 261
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
