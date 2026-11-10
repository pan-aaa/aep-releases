.method private static interpDiY(F)F
    .registers 10

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiN:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_3a

    sget-object v3, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiX:[F

    sget-object v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sDiY:[F

    const/4 v2, 0x0

    aget v6, v3, v2

    cmpl-float v7, p0, v6

    if-ltz v7, :cond_32

    :goto_10
    add-int/lit8 v5, v2, 0x1

    if-ge v5, v1, :cond_35

    aget v6, v3, v5

    cmpl-float v7, p0, v6

    if-gtz v7, :cond_2f

    aget v6, v3, v2

    aget v7, v3, v5

    aget v8, v4, v2

    aget v0, v4, v5

    sub-float v7, v7, v6

    sub-float v6, p0, v6

    div-float v6, v6, v7

    sub-float v0, v0, v8

    mul-float v6, v6, v0

    add-float v0, v6, v8

    return v0

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_32
    aget v0, v4, v2

    return v0

    :cond_35
    add-int/lit8 v1, v1, -0x1

    aget v0, v4, v1

    return v0

    :cond_3a
    const/high16 v0, 0x0

    return v0
.end method
