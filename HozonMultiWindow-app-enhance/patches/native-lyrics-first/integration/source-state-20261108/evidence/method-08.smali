.method public reset()V
    .registers 6

    .line 1
    const-string v0, "reset"

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->abortReadByClient(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->playerBlockHandler:Landroid/os/Handler;

    .line 7
    .line 8
    const/16 v2, 0x1f9

    .line 9
    .line 10
    if-eqz v1, :cond_11

    .line 11
    .line 12
    iget v3, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->blockDetectThreshold:I

    .line 13
    .line 14
    int-to-long v3, v3

    .line 15
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 16
    .line 17
    .line 18
    :cond_11
    iget-object v1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 19
    .line 20
    invoke-virtual {v1}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_reset()V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->playerBlockHandler:Landroid/os/Handler;

    .line 24
    .line 25
    if-eqz v1, :cond_1d

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 28
    .line 29
    .line 30
    :cond_1d
    iget-object v1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mEventHandler:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;

    .line 31
    .line 32
    const/4 v2, 0x4

    .line 33
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 34
    .line 35
    .line 36
    sget-object v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 37
    .line 38
    invoke-direct {p0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getTAG()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    const/4 v3, 0x0

    .line 43
    invoke-interface {v1, v2, v0, v3}, Ldf/d;->b(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method
