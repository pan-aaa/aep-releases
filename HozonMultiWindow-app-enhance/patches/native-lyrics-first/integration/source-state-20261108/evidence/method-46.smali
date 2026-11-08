.method public getCurrentStreamPosition()I
    .registers 5

    .line 1
    iget v0, p0, Lwi/w;->j:I

    .line 2
    .line 3
    if-lez v0, :cond_5

    .line 4
    .line 5
    goto :goto_b

    .line 6
    :cond_5
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lwi/w;->z(Laf/b;)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    :goto_b
    iget-object v1, p0, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 13
    .line 14
    if-eqz v1, :cond_4b

    .line 15
    .line 16
    invoke-interface {v1}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-interface {v1}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getAuditionStartPosition()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-lez v1, :cond_4b

    .line 25
    .line 26
    iget-object v1, p0, Lwi/w;->p:Lhf/a$a;

    .line 27
    .line 28
    if-eqz v1, :cond_4b

    .line 29
    .line 30
    invoke-interface {v1}, Lhf/a$a;->a()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_4b

    .line 35
    .line 36
    iget-object v1, p0, Lwi/w;->a:Ljava/lang/String;

    .line 37
    .line 38
    const-string v2, "getCurrentStreamPosition: getAuditionStartPosition :"

    .line 39
    .line 40
    invoke-static {v2}, Lwi/x0;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    iget-object v3, p0, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 45
    .line 46
    invoke-interface {v3}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-interface {v3}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getAuditionStartPosition()I

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    const/4 v3, 0x0

    .line 62
    invoke-static {v1, v2, v3}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 63
    .line 64
    .line 65
    iget-object v1, p0, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 66
    .line 67
    invoke-interface {v1}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    invoke-interface {v1}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getAuditionStartPosition()I

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    add-int/2addr v0, v1

    .line 76
    :cond_4b
    return v0
.end method
