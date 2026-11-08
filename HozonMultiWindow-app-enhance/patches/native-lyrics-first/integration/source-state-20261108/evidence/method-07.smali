.method public release()V
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->stayAwake(Z)V

    .line 3
    .line 4
    .line 5
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_release()V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mAIInference:Laf/f;

    .line 12
    .line 13
    sget-object v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 14
    .line 15
    invoke-direct {p0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getTAG()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const-string v3, "release"

    .line 20
    .line 21
    invoke-interface {v1, v2, v3, v0}, Ldf/d;->e(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method
