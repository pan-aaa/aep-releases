.method private sPositionTerminal()V
    .locals 2
    :try_start_position
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;
    const/4 v1, 2
    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method

