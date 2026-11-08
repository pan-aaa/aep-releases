.method public seekTo(I)V
    .registers 6

    .line 1
    iget-object v0, p0, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 2
    .line 3
    if-eqz v0, :cond_23

    .line 4
    .line 5
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getAuditionStartPosition()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-lez v0, :cond_23

    .line 14
    .line 15
    iget-object v0, p0, Lwi/w;->p:Lhf/a$a;

    .line 16
    .line 17
    if-eqz v0, :cond_23

    .line 18
    .line 19
    invoke-interface {v0}, Lhf/a$a;->a()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_23

    .line 24
    .line 25
    iget-object v0, p0, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 26
    .line 27
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getAuditionStartPosition()I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    sub-int/2addr p1, v0

    .line 36
    :cond_23
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 37
    .line 38
    if-eqz v0, :cond_62

    .line 39
    .line 40
    iget v0, p0, Lwi/w;->c:I

    .line 41
    .line 42
    const/high16 v1, -0x80000000

    .line 43
    .line 44
    if-ne v0, v1, :cond_2e

    .line 45
    .line 46
    goto :goto_62

    .line 47
    :cond_2e
    iput p1, p0, Lwi/w;->j:I

    .line 48
    .line 49
    iget-object v0, p0, Lwi/w;->a:Ljava/lang/String;

    .line 50
    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .line 55
    .line 56
    const-string v2, ">>>>LocalPlayback seekTo:"

    .line 57
    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    const-string v2, ","

    .line 65
    .line 66
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    iget v3, p0, Lwi/w;->j:I

    .line 70
    .line 71
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    iget-object v2, p0, Lwi/w;->m:Laf/b;

    .line 78
    .line 79
    invoke-interface {v2}, Laf/b;->getCurrentPosition()I

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    invoke-virtual {p0, v0, v1}, Lwi/w;->K(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 94
    .line 95
    invoke-interface {v0, p1}, Laf/b;->seekTo(I)V

    .line 96
    .line 97
    .line 98
    goto :goto_64

    .line 99
    :cond_62
    :goto_62
    iput p1, p0, Lwi/w;->j:I

    .line 100
    .line 101
    :goto_64
    iput p1, p0, Lwi/w;->k:I

    .line 102
    .line 103
    return-void
.end method
