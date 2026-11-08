.method public setPreloadDataSource(Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;)V
    .registers 6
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
    const-string v2, "setPreloadDataSource"

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-interface {v0, v1, v2, v3}, Ldf/d;->b(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    invoke-virtual {p0, p1, v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->setContentWithSourceCustom(Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;I)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
