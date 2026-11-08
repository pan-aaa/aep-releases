.method public final c0(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Lwi/w;->d:Lhf/a$b;

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    invoke-interface {v0, p1}, Lhf/a$b;->onPlaybackStatusChanged(I)V

    .line 6
    .line 7
    .line 8
    :cond_7
    return-void
.end method
