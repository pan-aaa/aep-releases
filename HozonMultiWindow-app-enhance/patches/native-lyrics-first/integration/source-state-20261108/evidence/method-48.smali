.method public q(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Lhf/a$a;)V
    .registers 4

    .line 1
    iput-object p2, p0, Lwi/w;->p:Lhf/a$a;

    .line 2
    .line 3
    const/4 p2, 0x0

    .line 4
    iput-object p2, p0, Lwi/w;->q:Lhf/a$a;

    .line 5
    .line 6
    invoke-interface {p1, p0}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->setCallBack(Lye/b;)V

    .line 7
    .line 8
    .line 9
    const/4 p2, 0x1

    .line 10
    invoke-virtual {p0, p1, p1, p2}, Lwi/w;->I(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Z)V

    .line 11
    .line 12
    .line 13
    iget-object p1, p0, Lwi/w;->w:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    invoke-virtual {p1, p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 17
    .line 18
    .line 19
    return-void
.end method
