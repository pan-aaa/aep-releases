.method private sPositionTerminal()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception v0

    return-void
.end method

