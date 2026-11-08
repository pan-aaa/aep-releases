.method public prepareAsync()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->mNativeAudioPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->_prepareAsync()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
