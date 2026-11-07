.method public j(Z)V
    .registers 5

    invoke-static {p0}, Lcom/netamade/lyrics/NeteaseLyricBridge;->end(Ljava/lang/Object;)V

    .line 1
    iget-object v0, p0, Lwi/j0;->e:Lkotlinx/coroutines/flow/m;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/m;->setValue(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iput-boolean p1, p0, Lwi/j0;->o:Z

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lwi/j0;->h(Z)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 17
    .line 18
    if-eqz v0, :cond_35

    .line 19
    .line 20
    sget-object v1, Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;->INSTANCE:Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;

    .line 21
    .line 22
    invoke-virtual {v1, v0}, Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;->getCacheSize(Lcom/netease/cloudmusic/player/IAudioInfo;)J

    .line 23
    .line 24
    .line 25
    move-result-wide v1

    .line 26
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    const-string v2, "cacheSize"

    .line 31
    .line 32
    invoke-static {v2, v1}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    new-instance v1, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;

    .line 36
    .line 37
    invoke-direct {v1, v0}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;-><init>(Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 38
    .line 39
    .line 40
    invoke-static {v1}, Lef/b;->G(Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Lwi/j0;->v0()Lwi/l0;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-interface {v0}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-virtual {v1, v0}, Lwi/l0;->f(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    :cond_35
    sget-object v0, Lcom/netease/cloudmusic/iotsdk/sdkbase/base/network/ned/IotAudioDiagnoseManager;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/base/network/ned/IotAudioDiagnoseManager;

    .line 55
    .line 56
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/base/network/ned/IotAudioDiagnoseManager;->callAudioPlayEnd()V

    .line 57
    .line 58
    .line 59
    iget-object v0, p0, Lwi/j0;->d:Lwi/s;

    .line 60
    .line 61
    if-eqz v0, :cond_42

    .line 62
    .line 63
    const/4 v1, 0x1

    .line 64
    invoke-interface {v0, v1, p1}, Lhf/a;->s(ZZ)V

    .line 65
    .line 66
    .line 67
    :cond_42
    const/4 p1, 0x0

    .line 68
    iput-object p1, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 69
    .line 70
    return-void
.end method
