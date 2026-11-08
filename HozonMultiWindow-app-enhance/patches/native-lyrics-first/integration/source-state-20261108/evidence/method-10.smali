.method public setContentWithSourceCustom(Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 2
    .line 3
    invoke-direct {p0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getTAG()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    sget-object v2, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 8
    .line 9
    const/4 v3, 0x2

    .line 10
    new-array v3, v3, [Ljava/lang/Object;

    .line 11
    .line 12
    const/4 v4, 0x0

    .line 13
    const-string v5, "nFlag"

    .line 14
    .line 15
    aput-object v5, v3, v4

    .line 16
    .line 17
    const/4 v4, 0x1

    .line 18
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    aput-object v5, v3, v4

    .line 23
    .line 24
    invoke-interface {v2, v3}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    const-string v3, "setContentWithSourceCustom"

    .line 29
    .line 30
    invoke-interface {v0, v1, v3, v2}, Ldf/d;->b(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 31
    .line 32
    .line 33
    iput-object p1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mPreloadDataSource:Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;

    .line 34
    .line 35
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 36
    .line 37
    invoke-virtual {v0, p1, p2}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_setContentWithSourceCustom(Ljava/lang/Object;I)V

    .line 38
    .line 39
    .line 40
    return-void
.end method
