.method public X(Laf/b;)V
    .registers 3
    .param p1    # Laf/b;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    iget-object p1, p0, Lwi/w;->m:Laf/b;

    .line 2
    .line 3
    if-nez p1, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, Lwi/w;->v:Z

    .line 8
    .line 9
    sget-object v0, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;->NETWORK_MUSIC_DATA_MODULE:Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;->getModuleName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, Lef/b;->t(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x4

    .line 19
    iput v0, p0, Lwi/w;->c:I

    .line 20
    .line 21
    iget-object v0, p0, Lwi/w;->d:Lhf/a$b;

    .line 22
    .line 23
    if-eqz v0, :cond_1b

    .line 24
    .line 25
    invoke-interface {v0}, Lhf/a$b;->onPrepared()V

    .line 26
    .line 27
    .line 28
    :cond_1b
    iget-object v0, p0, Lwi/w;->b:Lwi/u;

    .line 29
    .line 30
    invoke-interface {v0}, Lwi/u;->p()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_36

    .line 35
    .line 36
    iget-object v0, p0, Lwi/w;->b:Lwi/u;

    .line 37
    .line 38
    invoke-interface {v0}, Lwi/u;->n()Z

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    if-eqz v0, :cond_2f

    .line 43
    .line 44
    invoke-virtual {p0}, Lwi/w;->B()V

    .line 45
    .line 46
    .line 47
    goto :goto_36

    .line 48
    :cond_2f
    invoke-virtual {p0}, Lwi/w;->o0()V

    .line 49
    .line 50
    .line 51
    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, v0, v0}, Lwi/w;->N(ZZ)V

    .line 53
    .line 54
    .line 55
    :cond_36
    :goto_36
    invoke-virtual {p0, p1}, Lwi/w;->a0(I)V

    .line 56
    .line 57
    .line 58
    return-void
.end method
