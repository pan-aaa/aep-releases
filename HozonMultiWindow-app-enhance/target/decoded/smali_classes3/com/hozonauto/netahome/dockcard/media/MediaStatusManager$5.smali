.class Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;
.super Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub;
.source "MediaStatusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-direct {p0}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub;-><init>()V

    return-void
.end method

.method static synthetic lambda$onLyricChanged$1(ILjava/util/List;)V
    .locals 1

    .line 502
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->lyricChanged(ILjava/util/List;)V

    return-void
.end method

.method static synthetic lambda$onMediaSourceChanged$4(I)V
    .locals 2

    .line 666
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemSource(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    if-ne v0, p0, :cond_0

    return-void

    .line 670
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMediaSourceChanged sourceType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->setCurrentSource(I)V

    return-void
.end method

.method static synthetic lambda$onProgressChanged$0(I)V
    .locals 1

    .line 494
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaProgressChanged(I)V

    return-void
.end method

.method static synthetic lambda$onRepeatModeChanged$3(II)V
    .locals 1

    .line 649
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->repeatModeChanged(II)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onMediaInfoChanged$2$MediaStatusManager$5(I[BZ)V
    .locals 3

    .line 610
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 614
    array-length v2, p2

    invoke-static {p2, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 615
    invoke-virtual {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCover(Landroid/graphics/Bitmap;)V

    .line 617
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2, p1, p3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V

    return-void
.end method

.method public on30SongsNewPlayStateChanged(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public on30SongsPerDayChanged(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lof/mediaserver/hz/HzMediaInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public on30SongsPerDayPlayStateChanged(IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public onLyricChanged(ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 500
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z
    move-result v0
    if-nez v0, :sources_lyric_ingress
    return-void
    :sources_lyric_ingress
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyLyricChanged line="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " listLyric="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 502
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->queueNativeLyric(ILjava/util/List;)V

    return-void
.end method

.method public onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemInfo(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :sources_oem_info
    return-void
    :sources_oem_info
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 507
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onMediaInfoChanged "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MediaStatusManager"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_0

    return-void

    .line 512
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getSourceType()I

    move-result v2

    .line 513
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getId()Ljava/lang/String;

    move-result-object v3

    .line 514
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 515
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object v5

    .line 516
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getAlbum()Ljava/lang/String;

    move-result-object v6

    .line 517
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getDuration()I

    move-result v7

    .line 518
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getProgress()I

    move-result v8

    .line 520
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getCoverUrl()Ljava/lang/String;

    move-result-object v9

    .line 521
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->isPlayState()Z

    move-result v10

    .line 522
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getNewPlayState()I

    move-result v11

    .line 523
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getCover()[B

    move-result-object v12

    .line 524
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->getSubType()I

    move-result v13

    .line 527
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v14

    invoke-virtual {v14, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v14

    if-nez v14, :cond_1

    .line 529
    new-instance v14, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    invoke-direct {v14, v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;-><init>(I)V

    .line 531
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v15

    invoke-virtual {v15, v2, v14}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    :cond_1
    const/4 v15, 0x1

    const/16 v16, 0x0

    if-ne v2, v15, :cond_8

    const-string v15, "unknow"

    .line 539
    invoke-static {v15, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_3

    if-eqz v10, :cond_2

    return-void

    :cond_2
    move/from16 v7, v16

    move v8, v7

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_3
    if-nez v12, :cond_4

    move/from16 v15, v16

    goto :goto_0

    .line 550
    :cond_4
    array-length v15, v12

    .line 551
    :goto_0
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCoverUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCoverSize()I

    move-result v1

    if-ne v1, v15, :cond_5

    move/from16 v1, v16

    goto :goto_1

    :cond_5
    const/4 v1, 0x1

    .line 554
    :goto_1
    invoke-virtual {v14, v9}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCoverUrl(Ljava/lang/String;)V

    .line 555
    invoke-virtual {v14, v15}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCoverSize(I)V

    .line 557
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v9

    if-eq v7, v9, :cond_6

    goto :goto_2

    :cond_6
    move/from16 v15, v16

    goto :goto_3

    :cond_7
    :goto_2
    const/4 v15, 0x1

    :goto_3
    move/from16 v17, v15

    move v15, v1

    move/from16 v1, v17

    goto :goto_9

    :cond_8
    const/4 v1, 0x2

    const/4 v9, -0x1

    if-eq v2, v1, :cond_c

    const/4 v1, 0x5

    if-eq v2, v1, :cond_c

    const/16 v1, 0x8

    if-ne v2, v1, :cond_9

    goto :goto_5

    .line 570
    :cond_9
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 571
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 572
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_4

    .line 575
    :cond_a
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_e

    goto :goto_7

    :cond_b
    :goto_4
    const/4 v1, 0x0

    .line 574
    invoke-virtual {v14, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLyricList(ILjava/util/List;)V

    goto :goto_6

    :cond_c
    :goto_5
    const/4 v1, 0x0

    .line 562
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-static {v3, v15}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_d

    .line 564
    invoke-virtual {v14, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLyricList(ILjava/util/List;)V

    :goto_6
    const/4 v1, 0x1

    goto :goto_8

    .line 565
    :cond_d
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_e

    :goto_7
    move/from16 v1, v16

    move v15, v1

    goto :goto_9

    :cond_e
    move/from16 v1, v16

    :goto_8
    const/4 v15, 0x1

    :goto_9
    if-eqz v10, :cond_f

    .line 581
    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2200(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result v9

    if-eq v9, v2, :cond_f

    .line 582
    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v9, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2202(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    .line 583
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v9

    move/from16 v16, v1

    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v1

    invoke-virtual {v9, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedPointMediaCardPlay(I)V

    goto :goto_a

    :cond_f
    move/from16 v16, v1

    .line 587
    :goto_a
    invoke-virtual {v14, v3}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setId(Ljava/lang/String;)V

    .line 588
    invoke-virtual {v14, v4}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setTitle(Ljava/lang/String;)V

    .line 589
    invoke-virtual {v14, v5}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setArtist(Ljava/lang/String;)V

    .line 590
    invoke-virtual {v14, v6}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setAlbum(Ljava/lang/String;)V

    .line 591
    invoke-virtual {v14, v7}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setDuration(I)V

    .line 592
    invoke-virtual {v14, v8}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setProgress(I)V

    .line 593
    invoke-virtual {v14, v10}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setPlaying(Z)V

    .line 594
    invoke-virtual {v14, v11}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setNewPlayState(I)V

    .line 595
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->isFav()Z

    move-result v1

    invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setFav(Z)V

    .line 596
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->isLoadLyric()Z

    move-result v1

    invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLoadLyric(Z)V

    .line 597
    invoke-virtual {v14, v13}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setSubType(I)V

    .line 598
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->hasPrevious()Z

    move-result v1

    invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setHasPrevious(Z)V

    .line 599
    invoke-virtual/range {p1 .. p1}, Lof/mediaserver/hz/HzMediaInfo;->hasNext()Z

    move-result v1

    invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setHasNext(Z)V

    if-eqz v15, :cond_12

    if-eqz v12, :cond_11

    .line 605
    array-length v1, v12

    const/16 v3, 0x64

    if-ge v1, v3, :cond_10

    goto :goto_b

    .line 609
    :cond_10
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;

    move/from16 v15, v16

    invoke-direct {v3, v0, v2, v12, v15}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;I[BZ)V

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v3
    invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Ljava/lang/Runnable;)V

    return-void

    :cond_11
    :goto_b
    move/from16 v15, v16

    const/4 v1, 0x0

    .line 606
    invoke-virtual {v14, v1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setCover(Landroid/graphics/Bitmap;)V

    goto :goto_c

    :cond_12
    move/from16 v15, v16

    .line 623
    :goto_c
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v1, v2, v15}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V

    return-void
.end method

.method public onMediaSourceChanged(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 665
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemSource(I)Z
    move-result v0
    if-nez v0, :sources_source_ingress
    return-void
    :sources_source_ingress
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;

    invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;-><init>(I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPlayStateChanged(IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
    move-result v0
    if-nez v0, :sources_state_ingress
    return-void
    :sources_state_ingress
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onPlaybackState(IZ)V
    return-void
.end method

.method public onProgressChanged(I)V
    .locals 2

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "of_updateProgress progress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$d_Az3olXSpii_h-u0dZQm_BSgeA;

    invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$d_Az3olXSpii_h-u0dZQm_BSgeA;-><init>(I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onRepeatModeChanged(II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRepeatModeChanged repeatMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 636
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result v0

    .line 637
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    if-ne p1, v0, :cond_1

    .line 639
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2600(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result v0

    .line 640
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    if-ne p1, v0, :cond_2

    .line 642
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result v0

    .line 643
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    :goto_0
    if-eq p2, v0, :cond_2

    .line 649
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;

    invoke-direct {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$3W-AP3lW0lCrQ8ulMeQZb6E50Z8;-><init>(II)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method
