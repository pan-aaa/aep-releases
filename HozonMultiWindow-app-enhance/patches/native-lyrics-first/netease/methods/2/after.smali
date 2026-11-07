.method public reset()V
    .registers 2

    invoke-static {p0}, Lcom/netamade/lyrics/NeteaseLyricBridge;->end(Ljava/lang/Object;)V

    .line 1
    iget-object v0, p0, Lwi/j0;->d:Lwi/s;

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    invoke-interface {v0}, Lhf/a;->reset()V

    .line 6
    .line 7
    .line 8
    :cond_7
    return-void
.end method
