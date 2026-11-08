.method public getCurrentPosition()I
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_getCurrentPosition()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method
