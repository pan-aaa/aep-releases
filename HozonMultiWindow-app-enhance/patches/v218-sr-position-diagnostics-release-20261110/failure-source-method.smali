.method private sPositionRequest()V
    .locals 1
    :try_start_position
    const/4 v0, 1
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method

