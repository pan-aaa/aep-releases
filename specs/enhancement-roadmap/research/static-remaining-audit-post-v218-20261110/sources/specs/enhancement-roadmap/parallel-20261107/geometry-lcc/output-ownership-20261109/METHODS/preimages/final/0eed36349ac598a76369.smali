.method private static v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V
    .registers 16

    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    if-eqz v1, :cond_ec

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    if-eqz v2, :cond_ec

    iget-object v3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    if-eqz v3, :cond_ec

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    if-eqz v4, :cond_ec

    array-length v5, v1

    array-length v6, v2

    if-ne v5, v6, :cond_ec

    array-length v6, v3

    if-le v5, v6, :cond_ec

    array-length v6, v4

    if-le v5, v6, :cond_ec

    const/4 v6, 0x0

    :goto_20
    if-ge v6, v5, :cond_a8

    aget v7, v1, v6

    const v0, 0x40000000    # 2.0f

    cmpl-float v0, v7, v0

    if-lez v0, :cond_a4

    const v0, 0x42f00000    # 120.0f

    cmpg-float v0, v7, v0

    if-gez v0, :cond_a4

    aget-byte v8, v3, v6

    aget v9, v2, v6

    const v10, 0x40a00000    # 5.0f

    cmpl-float v0, v9, v10

    if-lez v0, :cond_42

    cmpg-float v0, v9, v10

    if-gez v0, :cond_a4

    goto :goto_47

    :cond_42
    neg-float v9, v9

    cmpl-float v0, v9, v10

    if-lez v0, :cond_a4

    :goto_47
    aget v9, v4, v6

    const v0, 0x3f000000    # 0.5f

    cmpl-float v0, v9, v0

    if-lez v0, :cond_a4

    const/16 v0, 0xf

    if-ne v8, v0, :cond_58

    const v9, 0x41000000    # 8.0f

    goto :goto_5b

    :cond_58
    const v9, 0x40000000    # 2.0f

    :goto_5b
    const v14, 0x3e800000    # 0.25f

    const/4 v4, 0x0

    int-to-float v10, v4

    :goto_60
    cmpl-float v0, v10, v9

    if-gez v0, :cond_a4

    const v0, 0x3f000000    # 0.5f

    mul-float/2addr v9, v0

    sub-float v11, v7, v9

    add-float/2addr v11, v10

    const v0, 0x4099999a    # 4.8f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_a2

    const v0, 0x42f00000    # 120.0f

    cmpg-float v0, v11, v0

    if-gez v0, :cond_a2

    const v8, 0x40000000    # 2.0f

    const v0, 0x4099999a    # 4.8f

    sub-float v12, v11, v0

    div-float/2addr v12, v8

    float-to-int v12, v12

    const/16 v13, 0x0

    if-ltz v12, :cond_a2

    const/16 v13, 0x20

    const/16 v14, 0x1f

    if-ge v12, v13, :cond_97

    and-int/lit8 v13, v12, 0x1f

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    shl-int v13, v13, v13

    or-int/2addr v0, v13

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    goto :goto_a2

    :cond_97
    add-int/lit8 v12, v12, -0x20

    and-int/lit8 v13, v12, 0x1f

    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    shl-int v13, v13, v13

    or-int/2addr v0, v13

    sput v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    :cond_a2
    :goto_a2
    add-float/2addr v10, v14

    goto :goto_60

    :cond_a4
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_20

    :cond_a8
    sget v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    sget v1, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    or-int/2addr v0, v1

    if-nez v0, :cond_b0

    goto :goto_d6

    :cond_b0
    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    const/4 v3, 0x0

    :goto_b5
    const/16 v4, 0x40

    if-ge v3, v4, :cond_d6

    const/16 v4, 0x20

    if-ge v3, v4, :cond_c4

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridLo:I

    and-int/lit8 v5, v3, 0x1f

    shl-int v5, v5, v5

    goto :goto_cc

    :cond_c4
    add-int/lit8 v5, v3, -0x20

    and-int/lit8 v5, v5, 0x1f

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sGridHi:I

    shl-int v5, v5, v5

    :goto_cc
    and-int/2addr v4, v5

    if-eqz v4, :cond_d3

    aget v6, v1, v3

    aput v6, v1, v3

    :cond_d3
    add-int/lit8 v3, v3, 0x1

    goto :goto_b5

    :cond_d6
    :goto_d6
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const/16 v1, 0x3f

    aget v2, v0, v1

    const v3, 0x0

    sub-float v4, v2, v3

    const v5, 0x43020000    # 130.0f

    cmpl-float v6, v4, v5

    if-lez v6, :cond_ec

    add-float v2, v3, v5

    aput v2, v0, v1

    :cond_ec
    return-void
.end method
