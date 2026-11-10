.method private makeDecisionPts()V
    .registers 16

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const/4 v4, 0x2

    if-ne v2, v4, :cond_c

    goto :goto_3a

    :cond_c
    if-ne v0, v4, :cond_11

    if-eqz v1, :cond_11

    goto :goto_3a

    :cond_11
    const/4 v4, 0x3

    if-ne v2, v4, :cond_17

    if-eqz v3, :cond_17

    goto :goto_3a

    :cond_17
    const/4 v4, 0x3

    if-ne v0, v4, :cond_1f

    if-eqz v1, :cond_1f

    if-eqz v3, :cond_1f

    goto :goto_3a

    :cond_1f
    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    const-string v0, "gate_off"

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ssLogDecisionPts(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->debugSRD()V

    return-void

    :goto_3a
    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    const/16 v0, 0x40

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    if-eqz v0, :cond_2c0

    iget-object v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    if-eqz v1, :cond_2c3

    array-length v2, v0

    if-lez v2, :cond_2c6

    const/4 v3, 0x0

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v5, -0x1

    :goto_5f
    if-ge v3, v2, :cond_71

    aget-byte v6, v1, v3

    const/4 v7, 0x1

    if-ne v6, v7, :cond_6e

    aget v6, v0, v3

    cmpg-float v7, v6, v4

    if-gez v7, :cond_6e

    move v4, v6

    move v5, v3

    :cond_6e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5f

    :cond_71
    if-ltz v5, :cond_89

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    if-eqz v0, :cond_89

    aget v1, v0, v5

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    if-eqz v0, :cond_89

    aget v2, v0, v5

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    if-eqz v0, :cond_89

    aget v3, v0, v5

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->computeBandC0AndStore()V

    goto :goto_92

    :cond_89
    const/4 v1, 0x0

    int-to-float v1, v1

    const/4 v2, 0x0

    int-to-float v2, v2

    const/4 v3, 0x0

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->computeBandC0AndStore()V

    :goto_92
    const v11, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    if-eqz v6, :cond_fc

    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    if-eqz v7, :cond_fc

    array-length v9, v6

    array-length v0, v7

    if-ne v9, v0, :cond_fc

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    const/4 v10, 0x0

    :goto_a6
    if-ge v10, v9, :cond_fc

    aget v4, v6, v10

    const v0, 0x40000000    # 2.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_f9

    const v0, 0x43160000    # 150.0f

    cmpg-float v0, v4, v0

    if-gez v0, :cond_f9

    mul-float v5, v4, v3

    add-float/2addr v5, v2

    mul-float/2addr v5, v4

    add-float/2addr v5, v1

    mul-float/2addr v5, v4

    aget v14, v7, v10

    sub-float/2addr v14, v5

    mul-float/2addr v14, v14

    const v0, 0x40800000    # 4.0f

    cmpg-float v0, v14, v0

    if-gez v0, :cond_f9

    cmpg-float v0, v4, v11

    if-gez v0, :cond_f9

    if-eqz v8, :cond_e2

    array-length v0, v8

    if-ge v10, v0, :cond_e2

    aget v14, v8, v10

    const/4 v0, 0x0

    int-to-float v0, v0

    cmpl-float v0, v14, v0

    if-lez v0, :cond_e2

    const v0, 0x3f000000    # 0.5f

    mul-float v14, v14, v0

    sub-float v14, v4, v14

    goto :goto_e3

    :cond_e2
    move v14, v4

    :goto_e3
    const v0, 0x43020000    # 130.0f

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_ed

    const v14, 0x43020000    # 130.0f

    :cond_ed
    move v11, v14

    mul-float v12, v11, v3

    add-float/2addr v12, v2

    mul-float/2addr v12, v11

    add-float/2addr v12, v1

    mul-float/2addr v12, v11

    const/4 v13, 0x1

    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastZE:F

    sput v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastXE:F

    :cond_f9
    add-int/lit8 v10, v10, 0x1

    goto :goto_a6

    :cond_fc
    iget-object v6, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    if-eqz v6, :cond_1cf

    iget-object v7, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    if-eqz v7, :cond_1cf

    array-length v9, v6

    array-length v0, v7

    if-ne v9, v0, :cond_1cf

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    if-eqz v0, :cond_1cf

    array-length v14, v0

    array-length v10, v6

    if-le v10, v14, :cond_1cb

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    if-eqz v0, :cond_1cf

    array-length v14, v0

    if-le v10, v14, :cond_1cb

    const/4 v10, 0x0

    :goto_118
    if-ge v10, v9, :cond_1cf

    aget v4, v6, v10

    const v0, 0x40000000    # 2.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_1cb

    const v0, 0x43160000    # 150.0f

    cmpg-float v0, v4, v0

    if-gez v0, :cond_1cb

    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aget-byte v14, v0, v10

    const/16 v0, 0xf

    if-ne v14, v0, :cond_133

    goto :goto_153

    :cond_133
    if-nez v14, :cond_1cb

    aget v0, v7, v10

    const v5, 0x40100000    # 2.25f

    cmpl-float v14, v0, v5

    if-lez v14, :cond_143

    cmpg-float v14, v0, v5

    if-gez v14, :cond_1cb

    goto :goto_148

    :cond_143
    neg-float v0, v0

    cmpl-float v14, v0, v5

    if-lez v14, :cond_1cb

    :goto_148
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    aget v0, v0, v10

    const v5, 0x3f000000    # 0.5f

    cmpl-float v14, v0, v5

    if-lez v14, :cond_1cb

    :goto_153
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aget-byte v14, v0, v10

    const/16 v0, 0xf

    if-ne v14, v0, :cond_15f

    const v14, 0x41000000    # 8.0f

    goto :goto_162

    :cond_15f
    const v14, 0x40000000    # 2.0f

    :goto_162
    const v5, 0x41c80000    # 25.0f

    cmpl-float v0, v14, v5

    if-lez v0, :cond_16a

    move v14, v5

    :cond_16a
    mul-float v5, v4, v3

    add-float/2addr v5, v2

    mul-float/2addr v5, v4

    add-float/2addr v5, v1

    mul-float/2addr v5, v4

    const v0, 0x40a00000    # 5.0f

    cmpl-float v14, v5, v0

    if-lez v14, :cond_17c

    neg-float v14, v5

    cmpl-float v14, v14, v0

    if-lez v14, :cond_180

    :cond_17c
    const v5, 0x40a00000    # 5.0f

    goto :goto_183

    :cond_180
    const v5, -0x3f600000    # -5.0f

    :goto_183
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    aget v14, v0, v10

    sub-float/2addr v14, v5

    mul-float/2addr v14, v14

    const v0, 0x40800000    # 4.0f

    cmpg-float v0, v14, v0

    if-gez v0, :cond_1cb

    cmpg-float v0, v4, v11

    if-gez v0, :cond_1cb

    const v0, 0x3f000000    # 0.5f

    mul-float/2addr v14, v0

    sub-float v14, v4, v14

    const v0, 0x3e99999a    # 0.3f

    sub-float v14, v14, v0

    const v5, 0x43020000    # 130.0f

    cmpl-float v0, v5, v14

    if-gtz v0, :cond_1a7

    move v14, v5

    :cond_1a7
    move v11, v14

    mul-float v12, v11, v3

    add-float/2addr v12, v2

    mul-float/2addr v12, v11

    add-float/2addr v12, v1

    mul-float/2addr v12, v11

    const v0, 0x40a00000    # 5.0f

    cmpl-float v14, v12, v0

    if-lez v14, :cond_1ba

    neg-float v14, v12

    cmpl-float v14, v14, v0

    if-lez v14, :cond_1be

    :cond_1ba
    const v12, 0x40a00000    # 5.0f

    goto :goto_1c1

    :cond_1be
    const v12, -0x3f600000    # -5.0f

    :goto_1c1
    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAvoidZE:F

    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobZE:F

    sput v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobXE:F

    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    const/4 v13, 0x1

    :cond_1cb
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_118

    :cond_1cf
    if-eqz v13, :cond_1d8

    sput v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAvoidZE:F

    const/16 v14, 0xa

    sput v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    goto :goto_1eb

    :cond_1d8
    sget v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    if-lez v14, :cond_1eb

    add-int/lit8 v14, v14, -0x1

    sput v14, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sHoldCnt:I

    sget v11, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastZE:F

    sget v12, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sLastXE:F

    const/4 v0, 0x0

    int-to-float v0, v0

    cmpl-float v0, v11, v0

    if-lez v0, :cond_1eb

    const/4 v13, 0x1

    :cond_1eb
    :goto_1eb
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[SR][STOP] hit="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sobHit="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobHit:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " stopD="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " lat="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " C1="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " C2="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " C3="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " sobRoot="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobZE:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " sobLat="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSobXE:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " sLen="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    if-eqz v4, :cond_26a

    array-length v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez v5, :cond_26a

    const/4 v5, 0x0

    aget v6, v4, v5

    const-string v4, " sx0="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    if-eqz v4, :cond_26a

    array-length v5, v4

    if-lez v5, :cond_26a

    const/4 v5, 0x0

    aget-byte v6, v4, v5

    const-string v4, " st0="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_26a
    const-string v4, " gear="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SR"

    invoke-static {v5, v4}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v14, 0x0

    if-eqz v13, :cond_281

    const v5, 0x427c0000    # 63.0f

    div-float v5, v11, v5

    goto :goto_284

    :cond_281
    const v5, 0x40000000    # 2.0f

    :goto_284
    const/4 v10, 0x0

    :goto_285
    const/16 v9, 0x40

    if-ge v10, v9, :cond_2c9

    int-to-float v0, v10

    mul-float v6, v0, v5

    add-float/2addr v6, v14

    mul-float v0, v6, v3

    add-float/2addr v0, v2

    mul-float/2addr v0, v6

    add-float/2addr v0, v1

    mul-float/2addr v0, v6

    const/16 v9, 0x3f

    if-ne v10, v9, :cond_29a

    if-eqz v13, :cond_29a

    move v0, v12

    :cond_29a
    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    aput v6, v8, v10

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    goto :goto_2b6

    const v1, 0x3e19999a    # 0.15f

    mul-float v4, v6, v1

    const v1, 0x3f4ccccd    # 0.8f

    add-float/2addr v4, v1

    neg-float v1, v4

    cmpl-float v9, v0, v4

    if-lez v9, :cond_2b1

    move v0, v4

    goto :goto_2b6

    :cond_2b1
    cmpl-float v9, v0, v1

    if-gez v9, :cond_2b6

    move v0, v1

    :cond_2b6
    :goto_2b6
    aput v0, v8, v10

    iget-object v8, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    const/4 v9, 0x0

    aput v9, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_285

    :cond_2c0
    const-string v0, "laneEquationC0_null"

    goto :goto_2cb

    :cond_2c3
    const-string v0, "laneState_null"

    goto :goto_2cb

    :cond_2c6
    const-string v0, "laneEquationC0_empty"

    goto :goto_2cb

    :cond_2c9
    const-string v0, "generated"

    :goto_2cb
    invoke-static {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ssLogDecisionPts(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->debugSRD()V

    return-void
.end method
