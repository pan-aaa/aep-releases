.method public final z(Laf/b;)I
    .registers 2

    .line 1
    if-eqz p1, :cond_9

    .line 2
    .line 3
    :try_start_2
    invoke-interface {p1}, Laf/b;->getCurrentPosition()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    iput p1, p0, Lwi/w;->r:I
    :try_end_8
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_8} :catch_9

    .line 8
    .line 9
    return p1

    .line 10
    :catch_9
    :cond_9
    const/4 p1, 0x0

    .line 11
    return p1
.end method
