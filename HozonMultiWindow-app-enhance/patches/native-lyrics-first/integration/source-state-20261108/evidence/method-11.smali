.method public setDataSource(Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mDataSource:Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;

    .line 2
    .line 3
    sget-object v0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getTAG()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-string v2, "setDataSource"

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    invoke-interface {v0, v1, v2, v3}, Ldf/d;->b(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_setDataSource(Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
