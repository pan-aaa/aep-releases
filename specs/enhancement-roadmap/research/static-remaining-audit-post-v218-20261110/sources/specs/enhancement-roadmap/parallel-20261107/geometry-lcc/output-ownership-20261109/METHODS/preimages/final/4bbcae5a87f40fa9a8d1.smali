.method public printLog(ZZ)V
    .registers 4

    const-string v0, "env_print_sample"

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 315
    :cond_9
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;-><init>(Lcom/hozonauto/sr/unity/data/EnvironmentData;ZZ)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method
