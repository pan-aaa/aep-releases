.method private computeBandC0AndStore()V
    .registers 15

    const/4 v5, -0x1

    const/4 v7, -0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const v13, 0x40800000    # 4.0f

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    if-eqz v0, :cond_51

    if-eqz v1, :cond_51

    array-length v2, v0

    if-lez v2, :cond_51

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_40

    aget-byte v9, v1, v3

    const/4 v12, 0x1

    if-ne v9, v12, :cond_3d

    aget v8, v0, v3

    cmpl-float v12, v8, v13

    if-lez v12, :cond_21

    goto :goto_3d

    :cond_21
    neg-float v11, v13

    cmpl-float v12, v8, v11

    if-gez v12, :cond_27

    goto :goto_3d

    :cond_27
    const/4 v10, 0x0

    cmpl-float v12, v8, v10

    if-lez v12, :cond_35

    if-ltz v7, :cond_32

    cmpl-float v12, v8, v6

    if-gez v12, :cond_3d

    :cond_32
    move v6, v8

    move v7, v3

    goto :goto_3d

    :cond_35
    if-ltz v5, :cond_3b

    cmpl-float v12, v8, v4

    if-lez v12, :cond_3d

    :cond_3b
    move v4, v8

    move v5, v3

    :cond_3d
    :goto_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_40
    if-ltz v5, :cond_45

    if-ltz v7, :cond_49

    goto :goto_4a

    :cond_45
    if-ltz v7, :cond_51

    move v4, v6

    goto :goto_51

    :cond_49
    goto :goto_51

    :goto_4a
    add-float v4, v4, v6

    const v11, 0x3f000000    # 0.5f

    mul-float v4, v4, v11

    :cond_51
    :goto_51
    sput v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sBandC0:F

    invoke-direct {p0, v5, v7}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->computeBandC123AndStore(II)V

    return-void
.end method
