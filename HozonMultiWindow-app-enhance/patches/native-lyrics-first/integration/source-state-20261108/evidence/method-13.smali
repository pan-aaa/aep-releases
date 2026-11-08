.method private static onAudioPlayerNativeEvent(Ljava/lang/Object;IIILjava/lang/Object;)V
    .registers 5

    .line 1
    check-cast p0, Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 8
    .line 9
    if-nez p0, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    iget-object p0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->mAudioPlayerEventLisenter:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer$OnAudioPlayerEventLisenter;

    .line 13
    .line 14
    if-eqz p0, :cond_12

    .line 15
    .line 16
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer$OnAudioPlayerEventLisenter;->onAudioPlayerEvent(IIILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    :cond_12
    return-void
.end method
