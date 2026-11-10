.method private sPositionRequest()V
    .registers 2

    :try_start_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4} :catch_5

    return-void

    :catch_5
    move-exception v0

    return-void
.end method

