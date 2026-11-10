.method private computeBandC123AndStore(II)V
    .registers 11

    const/4 v0, 0x0

    int-to-float v0, v0

    const/4 v1, 0x0

    int-to-float v1, v1

    const/4 v2, 0x0

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    iget-object v5, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    if-eqz v3, :cond_3a

    if-eqz v4, :cond_3a

    if-eqz v5, :cond_3a

    if-ltz p1, :cond_1a

    aget v0, v3, p1

    aget v1, v4, p1

    aget v2, v5, p1

    :cond_1a
    if-ltz p2, :cond_3a

    if-ltz p1, :cond_34

    aget v6, v3, p2

    add-float v0, v0, v6

    const v7, 0x3f000000    # 0.5f

    mul-float v0, v0, v7

    aget v6, v4, p2

    add-float v1, v1, v6

    mul-float v1, v1, v7

    aget v6, v5, p2

    add-float v2, v2, v6

    mul-float v2, v2, v7

    goto :goto_3a

    :cond_34
    aget v0, v3, p2

    aget v1, v4, p2

    aget v2, v5, p2

    :cond_3a
    :goto_3a
    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC1:F

    sput v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC2:F

    sput v2, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC3:F

    return-void
.end method
