.method public update(Lcom/luna/player/api/remotecontrol/RemoteControlContext;Landroid/support/v4/media/MediaMetadataCompat$Builder;)Landroid/support/v4/media/MediaMetadataCompat$Builder;
    .registers 11

    const-string v0, "remoteControlContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/m;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metaDataBuilder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/m;->i(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/luna/player/api/playercontroller/service/BasePlayerControllerService;->getPlayerController()Lcom/luna/player/api/playercontroller/IPlayerController;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/luna/player/api/mediaplayer/IMetaMediaPlayer;->getDuration()I

    move-result v0

    int-to-long v0, v0

    goto :goto_18

    :cond_16
    const-wide/16 v0, 0x0

    .line 2
    :goto_18
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getQueueItem()Lcom/luna/player/api/queue/item/IQueueItem;

    move-result-object v2

    const-string v3, ""

    if-eqz v2, :cond_2c

    invoke-interface {v2}, Lcom/luna/player/api/queue/item/IQueueItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_2c

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2d

    :cond_2c
    move-object v2, v3

    .line 3
    :cond_2d
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getBlueToothLyricOpen()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getBlueToothLyricContent()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_41

    .line 4
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getBlueToothLyricContent()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_42

    move-object v4, v3

    goto :goto_42

    :cond_41
    move-object v4, v2

    .line 5
    :cond_42
    :goto_42
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getQueueItem()Lcom/luna/player/api/queue/item/IQueueItem;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_4e

    invoke-interface {v5}, Lcom/luna/player/api/queue/item/IQueueItem;->getMediaSessionSubTitle()Ljava/lang/String;

    move-result-object v5

    goto :goto_4f

    :cond_4e
    move-object v5, v6

    .line 6
    :goto_4f
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getQueueItem()Lcom/luna/player/api/queue/item/IQueueItem;

    move-result-object v7

    if-eqz v7, :cond_5d

    invoke-interface {v7}, Lcom/luna/player/api/queue/item/IQueueItem;->getNotificationContent()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_5c

    goto :goto_5d

    :cond_5c
    move-object v3, v7

    .line 7
    :cond_5d
    :goto_5d
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getBlueToothLyricOpen()Z

    move-result v7

    if-eqz v7, :cond_7d

    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getBlueToothLyricContent()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_7d

    .line 8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2014 "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_7d
    const-string v2, "android.media.metadata.TITLE"

    .line 9
    invoke-virtual {p2, v2, v4}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    const-string v4, "android.media.metadata.ALBUM"

    .line 10
    invoke-virtual {v2, v4, v5}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    const-string v4, "android.media.metadata.ARTIST"

    .line 11
    invoke-virtual {v2, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    .line 12
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getQueueItem()Lcom/luna/player/api/queue/item/IQueueItem;

    move-result-object v3

    if-eqz v3, :cond_99

    invoke-interface {v3}, Lcom/luna/player/api/queue/item/IQueueItem;->getQueueItemId()Ljava/lang/String;

    move-result-object v6

    :cond_99
    const-string v3, "android.media.metadata.MEDIA_ID"

    invoke-virtual {v2, v3, v6}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    const-string v3, "android.media.metadata.DURATION"

    .line 13
    invoke-virtual {v2, v3, v0, v1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putLong(Ljava/lang/String;J)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    move-result-object v2

    const-string v3, "metaDataBuilder\n        \u2026_DURATION, trackDuration)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/m;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getQueueItem()Lcom/luna/player/api/queue/item/IQueueItem;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/luna/player/impl/remotecontrol/CoreRemoteControl;->maybeAddCollectView(Landroid/support/v4/media/MediaMetadataCompat$Builder;Lcom/luna/player/api/queue/item/IQueueItem;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    .line 15
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getCoverBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_c6

    invoke-direct {p0}, Lcom/luna/player/impl/remotecontrol/CoreRemoteControl;->needShowArtInMediaSession()Z

    move-result v2

    if-eqz v2, :cond_c6

    const-string v2, "android.media.metadata.ART"

    .line 16
    invoke-virtual {p1}, Lcom/luna/player/api/remotecontrol/RemoteControlContext;->getCoverBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p2, v2, p1}, Landroid/support/v4/media/MediaMetadataCompat$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/support/v4/media/MediaMetadataCompat$Builder;

    .line 17
    :cond_c6
    sget-object p1, Lcom/luna/player/impl/remotecontrol/RemoteControlLogger;->INSTANCE:Lcom/luna/player/impl/remotecontrol/RemoteControlLogger;

    invoke-direct {p0}, Lcom/luna/player/impl/remotecontrol/CoreRemoteControl;->getTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/luna/player/impl/remotecontrol/CoreRemoteControl$update$1;

    invoke-direct {v3, v0, v1}, Lcom/luna/player/impl/remotecontrol/CoreRemoteControl$update$1;-><init>(J)V

    invoke-virtual {p1, v2, v3}, Lcom/luna/player/impl/remotecontrol/RemoteControlLogger;->logI(Ljava/lang/String;Lwb/a;)V

    return-object p2
.end method
