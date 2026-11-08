.method public reset()V
    .registers 4

    .line 1
    iget-object v0, p0, Lwi/w;->a:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "reset"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-static {v0, v1, v2}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 7
    .line 8
    .line 9
    const/16 v0, 0x8

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lwi/w;->setState(I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lwi/w;->n0()V

    .line 15
    .line 16
    .line 17
    return-void
.end method
