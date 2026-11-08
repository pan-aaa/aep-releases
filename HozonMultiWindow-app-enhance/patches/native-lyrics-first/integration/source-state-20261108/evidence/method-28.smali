.method public final p0(I)V
    .registers 6

    .line 1
    iget-object v0, p0, Lwi/j0;->f:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_21

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Lcom/netease/cloudmusic/player/StateObserver;

    .line 18
    .line 19
    :try_start_12
    invoke-interface {v1, p1}, Lcom/netease/cloudmusic/player/StateObserver;->onProgressChange(I)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_15} :catch_16

    .line 20
    .line 21
    .line 22
    goto :goto_6

    .line 23
    :catch_16
    move-exception v1

    .line 24
    invoke-virtual {p0}, Lwi/j0;->O()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    const-string v3, "Notify progress to observer failed"

    .line 29
    .line 30
    invoke-static {v2, v3, v1}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 31
    .line 32
    .line 33
    goto :goto_6

    .line 34
    :cond_21
    return-void
.end method
