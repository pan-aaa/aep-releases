.method public getCurrentMode()I
    .locals 2

    .line 155
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedExternalId()I
    move-result v0
    if-eqz v0, :sources_oem_mode
    return v0
    :sources_oem_mode
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    monitor-enter v0

    .line 156
    :try_start_0
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mCurrentMode:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 157
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method