.method private debugSRD()V
    .registers 12

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDbgCnt:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDbgCnt:I

    rem-int/lit8 v0, v0, 0x14

    if-nez v0, :cond_a4

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    if-lez v0, :cond_a4

    add-int/lit8 v1, v0, -0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SRD DiN="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    const/4 v6, 0x0

    aget v4, v3, v6

    const-string v5, " DiX0="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    aget v4, v3, v1

    const-string v5, " DiXe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    const/4 v6, 0x0

    aget v4, v3, v6

    const-string v5, " DiY0="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    aget v4, v3, v1

    const-string v5, " DiYe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLaneC0:F

    const-string v5, " C0="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    aget v4, v3, v0

    const-string v5, " BnXe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    aget v4, v3, v0

    const-string v5, " BnYe="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    sget v7, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    const-string v5, " P="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    const-string v5, " N="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-boolean v9, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    const-string v5, " L4="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const-string v5, " N2="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "SRD"

    invoke-static {v5, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a4
    return-void
.end method
