.method public printLanes(ZZ)V
    .registers 6

    const/16 v0, 0xe

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneState:[B

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneColor:[B

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneType:[B

    aput-object v2, v1, v0

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneID:[B

    aput-object v2, v1, v0

    const/4 v0, 0x4

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC0:[F

    aput-object v2, v1, v0

    const/4 v0, 0x5

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC1:[F

    aput-object v2, v1, v0

    const/4 v0, 0x6

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC2:[F

    aput-object v2, v1, v0

    const/4 v0, 0x7

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEquationC3:[F

    aput-object v2, v1, v0

    const/16 v0, 0x8

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneWidth:[F

    aput-object v2, v1, v0

    const/16 v0, 0x9

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneLineWidth:[F

    aput-object v2, v1, v0

    const/16 v0, 0xa

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartX:[F

    aput-object v2, v1, v0

    const/16 v0, 0xb

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneStartY:[F

    aput-object v2, v1, v0

    const/16 v0, 0xc

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndX:[F

    aput-object v2, v1, v0

    const/16 v0, 0xd

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->laneEndY:[F

    aput-object v2, v1, v0

    const-string v0, "lanes fields=laneState,laneColor,laneType,laneID,laneEquationC0,laneEquationC1,laneEquationC2,laneEquationC3,laneWidth,laneLineWidth,laneStartX,laneStartY,laneEndX,laneEndY"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
