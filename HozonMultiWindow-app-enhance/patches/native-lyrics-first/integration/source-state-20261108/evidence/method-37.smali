.method public final run()V
    .registers 3

    .line 1
    iget v0, p0, Lwi/j0$b$a;->a:I

    .line 2
    .line 3
    const/high16 v1, -0x80000000

    .line 4
    .line 5
    if-eq v0, v1, :cond_2d

    .line 6
    .line 7
    const/16 v1, 0x8

    .line 8
    .line 9
    if-eq v0, v1, :cond_25

    .line 10
    .line 11
    const/16 v1, 0xa

    .line 12
    .line 13
    if-eq v0, v1, :cond_2d

    .line 14
    .line 15
    const/4 v1, 0x5

    .line 16
    if-eq v0, v1, :cond_1d

    .line 17
    .line 18
    const/4 v1, 0x6

    .line 19
    if-eq v0, v1, :cond_15

    .line 20
    .line 21
    goto :goto_39

    .line 22
    :cond_15
    iget-object v0, p0, Lwi/j0$b$a;->b:Lwi/j0;

    .line 23
    .line 24
    sget-object v1, Lcom/netease/cloudmusic/player/PlayState;->PAUSED:Lcom/netease/cloudmusic/player/PlayState;

    .line 25
    .line 26
    invoke-static {v0, v1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 27
    .line 28
    .line 29
    goto :goto_39

    .line 30
    :cond_1d
    iget-object v0, p0, Lwi/j0$b$a;->b:Lwi/j0;

    .line 31
    .line 32
    sget-object v1, Lcom/netease/cloudmusic/player/PlayState;->PLAY:Lcom/netease/cloudmusic/player/PlayState;

    .line 33
    .line 34
    invoke-static {v0, v1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 35
    .line 36
    .line 37
    goto :goto_39

    .line 38
    :cond_25
    iget-object v0, p0, Lwi/j0$b$a;->b:Lwi/j0;

    .line 39
    .line 40
    sget-object v1, Lcom/netease/cloudmusic/player/PlayState;->STOP:Lcom/netease/cloudmusic/player/PlayState;

    .line 41
    .line 42
    invoke-static {v0, v1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 43
    .line 44
    .line 45
    goto :goto_39

    .line 46
    :cond_2d
    iget-object v0, p0, Lwi/j0$b$a;->b:Lwi/j0;

    .line 47
    .line 48
    sget-object v1, Lcom/netease/cloudmusic/player/PlayState;->BUFFERING:Lcom/netease/cloudmusic/player/PlayState;

    .line 49
    .line 50
    invoke-static {v0, v1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 51
    .line 52
    .line 53
    iget-object v0, p0, Lwi/j0$b$a;->b:Lwi/j0;

    .line 54
    .line 55
    invoke-virtual {v0}, Lwi/j0;->u0()V

    .line 56
    .line 57
    .line 58
    :goto_39
    return-void
.end method
