.method public sSrFrameTick()V
    .registers 5

    const/4 v1, 0x0

    const/16 v2, 0x0

    const/4 v3, 0x0

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    if-eqz v0, :cond_19

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSrFrameCnt:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSrFrameCnt:I

    const-string v2, "sr_full_sample"

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->logSRFull()V

    :cond_19
    return-void
.end method
