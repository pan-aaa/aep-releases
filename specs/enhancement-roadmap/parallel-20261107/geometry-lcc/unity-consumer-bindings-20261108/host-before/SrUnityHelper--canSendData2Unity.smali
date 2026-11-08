.method public canSendData2Unity()Z
    .locals 3

    const/4 v2, -0x1

    .line 487
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    move v1, v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    move v2, v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v1, v2}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSRGate(ZI)V

    return v0
.end method
