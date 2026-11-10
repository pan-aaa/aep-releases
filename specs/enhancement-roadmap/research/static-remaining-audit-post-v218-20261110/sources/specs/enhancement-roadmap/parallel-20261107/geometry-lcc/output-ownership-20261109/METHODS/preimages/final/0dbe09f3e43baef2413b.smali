.method public printDynamicObjs(ZZ)V
    .registers 6

    const/16 v0, 0xc

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->id:[I

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->type:[B

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->brakeLightStatus:[B

    aput-object v2, v1, v0

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->carLightStatus:[B

    aput-object v2, v1, v0

    const/4 v0, 0x4

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->x:[F

    aput-object v2, v1, v0

    const/4 v0, 0x5

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->y:[F

    aput-object v2, v1, v0

    const/4 v0, 0x6

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->z:[F

    aput-object v2, v1, v0

    const/4 v0, 0x7

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->length:[F

    aput-object v2, v1, v0

    const/16 v0, 0x8

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->width:[F

    aput-object v2, v1, v0

    const/16 v0, 0x9

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->height:[F

    aput-object v2, v1, v0

    const/16 v0, 0xa

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->heading:[F

    aput-object v2, v1, v0

    const/16 v0, 0xb

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->isHighlight:[I

    aput-object v2, v1, v0

    const-string v0, "dobjs fields=id,type,brakeLightStatus,carLightStatus,x,y,z,length,width,height,heading,isHighlight"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
