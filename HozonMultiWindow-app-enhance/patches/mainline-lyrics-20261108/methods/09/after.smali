.method public updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
    .locals 10
    .param p1    # Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 407
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->renderExternal(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :sources_oem_view
    return-void
    :sources_oem_view
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateMediaView currentAudioSource="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardMediaHolder"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 410
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 415
    :cond_0
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v0

    .line 416
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V

    .line 418
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V

    .line 421
    :cond_1
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 422
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 427
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getBtConnectState()I

    move-result v3

    if-ne v3, v1, :cond_4

    :cond_3
    const/16 v3, 0xa

    const/4 v4, 0x2

    if-ne v0, v4, :cond_5

    .line 428
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbConnectState()I

    move-result v5

    if-ne v5, v3, :cond_5

    .line 429
    :cond_4
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 434
    :cond_5
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v5

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 435
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v5, 0x5

    if-ne v0, v4, :cond_6

    .line 437
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbRepeatMode()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 438
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v9, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_list:I

    invoke-virtual {v8, v9}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 440
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 441
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 442
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 443
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 444
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 445
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 446
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 447
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto/16 :goto_1

    :cond_6
    if-ne v0, v5, :cond_7

    .line 449
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getQQRepeatMode()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 450
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V

    .line 452
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 453
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 454
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 455
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 456
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 457
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 458
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_1

    :cond_7
    if-ne v0, v6, :cond_9

    .line 460
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getNetEaseRepeatMode()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 461
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V

    .line 462
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 463
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 464
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 465
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getSubType()I

    move-result v8

    if-ne v8, v1, :cond_8

    .line 466
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setEnabled(Z)V

    .line 467
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 469
    :cond_8
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 470
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 472
    :goto_0
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 473
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    :cond_9
    if-ne v0, v3, :cond_a

    .line 475
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V

    .line 476
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v9, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_list:I

    invoke-virtual {v8, v9}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 478
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 479
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 480
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 481
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 482
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isHasPrevious()Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setEnabled(Z)V

    .line 483
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isHasNext()Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setEnabled(Z)V

    .line 484
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 486
    :cond_a
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 487
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 488
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 489
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 490
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 493
    :goto_1
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlSmallContent:Landroid/widget/RelativeLayout;

    invoke-virtual {v8, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 495
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "currentAudioSource="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", newSongAudioSource="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    if-ne v2, v0, :cond_b

    .line 498
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V

    .line 501
    :cond_b
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x6

    if-eq v0, v8, :cond_c

    if-ne v0, v3, :cond_d

    .line 503
    :cond_c
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;

    move-result-object v2

    .line 507
    :cond_d
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz v3, :cond_10

    .line 508
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 509
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isLoadLyric()Z

    move-result v3

    if-nez v3, :cond_e

    const/4 v1, -0x1

    .line 510
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    .line 511
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;

    invoke-virtual {v1, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 512
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 513
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 514
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v1, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 516
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 517
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 518
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 521
    :cond_e
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    if-ne v2, v0, :cond_f

    goto :goto_2

    :cond_f
    move v1, v7

    :goto_2
    invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateBigCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    goto :goto_4

    .line 524
    :cond_10
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eq v0, v5, :cond_11

    if-eq v0, v4, :cond_11

    if-eq v0, v6, :cond_11

    .line 526
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 528
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 529
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 530
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 533
    :cond_11
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    if-ne v2, v0, :cond_12

    goto :goto_3

    :cond_12
    move v1, v7

    :goto_3
    invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateSmallCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    .line 537
    :goto_4
    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updatePlayState(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    .line 539
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 540
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 541
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setCover(Landroid/graphics/Bitmap;)V

    goto :goto_5

    .line 543
    :cond_13
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_default_cover_ep32:I

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 544
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setCover(Landroid/graphics/Bitmap;)V

    .line 548
    :goto_5
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-nez v1, :cond_14

    .line 549
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 552
    :cond_14
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v1

    const/16 v2, -0x64

    if-ne v1, v2, :cond_15

    if-ne v0, v8, :cond_15

    .line 553
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 556
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 558
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 559
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 560
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvDuration:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v1

    div-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getProgress()I

    move-result p1

    div-int/lit16 p1, p1, 0x3e8

    int-to-long v1, p1

    invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void
.end method