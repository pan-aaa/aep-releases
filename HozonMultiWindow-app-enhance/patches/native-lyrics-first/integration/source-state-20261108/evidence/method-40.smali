.method public Q(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/netease/cloudmusic/module/player/datasource/IDataSource<",
            "Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;",
            ">;",
            "Lcom/netease/cloudmusic/module/player/datasource/IDataSource;",
            "Z)V"
        }
    .end annotation

    .line 1
    if-eqz p3, :cond_7

    .line 2
    .line 3
    iput-object p1, p0, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Lwi/w;->f:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 7
    .line 8
    :cond_7
    return-void
.end method
