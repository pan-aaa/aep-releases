.method public seekTo(I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 1
    const-string v0, "seek"

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->abortReadByClient(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_seekTo(I)V

    .line 9
    .line 10
    .line 11
    sget-object v0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 12
    .line 13
    invoke-direct {p0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getTAG()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    sget-object v2, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->sLogger:Ldf/d;

    .line 18
    .line 19
    const/4 v3, 0x2

    .line 20
    new-array v3, v3, [Ljava/lang/Object;

    .line 21
    .line 22
    const/4 v4, 0x0

    .line 23
    const-string v5, "time (ms)"

    .line 24
    .line 25
    aput-object v5, v3, v4

    .line 26
    .line 27
    const/4 v4, 0x1

    .line 28
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    aput-object p1, v3, v4

    .line 33
    .line 34
    invoke-interface {v2, v3}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    const-string v2, "seekTo"

    .line 39
    .line 40
    invoke-interface {v0, v1, v2, p1}, Ldf/d;->b(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method
