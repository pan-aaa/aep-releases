.method public final invoke()V
    .registers 5

    .line 2
    invoke-static {}, Lvc/j;->h()Lvc/k;

    move-result-object v0

    if-eqz v0, :cond_12

    iget-object v1, p0, Lvc/j$h;->b:Ljava/lang/String;

    iget-object v2, p0, Lvc/j$h;->c:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lvc/k;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_12
    return-void
.end method
