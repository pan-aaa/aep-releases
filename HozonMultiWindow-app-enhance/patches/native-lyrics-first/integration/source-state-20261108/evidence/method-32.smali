.method public onPlaybackStatusChanged(I)V
    .registers 5

    .line 1
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-ne v1, v2, :cond_3a

    .line 12
    .line 13
    const/high16 v1, -0x80000000

    .line 14
    .line 15
    if-eq p1, v1, :cond_31

    .line 16
    .line 17
    const/16 v1, 0x8

    .line 18
    .line 19
    if-eq p1, v1, :cond_2b

    .line 20
    .line 21
    const/16 v1, 0xa

    .line 22
    .line 23
    if-eq p1, v1, :cond_31

    .line 24
    .line 25
    const/4 v1, 0x5

    .line 26
    if-eq p1, v1, :cond_25

    .line 27
    .line 28
    const/4 v1, 0x6

    .line 29
    if-eq p1, v1, :cond_1f

    .line 30
    .line 31
    goto :goto_46

    .line 32
    :cond_1f
    sget-object p1, Lcom/netease/cloudmusic/player/PlayState;->PAUSED:Lcom/netease/cloudmusic/player/PlayState;

    .line 33
    .line 34
    invoke-static {v0, p1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 35
    .line 36
    .line 37
    goto :goto_46

    .line 38
    :cond_25
    sget-object p1, Lcom/netease/cloudmusic/player/PlayState;->PLAY:Lcom/netease/cloudmusic/player/PlayState;

    .line 39
    .line 40
    invoke-static {v0, p1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 41
    .line 42
    .line 43
    goto :goto_46

    .line 44
    :cond_2b
    sget-object p1, Lcom/netease/cloudmusic/player/PlayState;->STOP:Lcom/netease/cloudmusic/player/PlayState;

    .line 45
    .line 46
    invoke-static {v0, p1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 47
    .line 48
    .line 49
    goto :goto_46

    .line 50
    :cond_31
    sget-object p1, Lcom/netease/cloudmusic/player/PlayState;->BUFFERING:Lcom/netease/cloudmusic/player/PlayState;

    .line 51
    .line 52
    invoke-static {v0, p1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0}, Lwi/j0;->u0()V

    .line 56
    .line 57
    .line 58
    goto :goto_46

    .line 59
    :cond_3a
    invoke-static {v0}, Lwi/j0;->k0(Lwi/j0;)Landroid/os/Handler;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    new-instance v2, Lwi/j0$b$a;

    .line 64
    .line 65
    invoke-direct {v2, p1, v0}, Lwi/j0$b$a;-><init>(ILwi/j0;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 69
    .line 70
    .line 71
    :goto_46
    return-void
.end method
