.method public printStaticObjs(ZZ)V
    .registers 6

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_id:[I

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_type:[B

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_x:[F

    aput-object v2, v1, v0

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_y:[F

    aput-object v2, v1, v0

    const/4 v0, 0x4

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->s_z:[F

    aput-object v2, v1, v0

    const-string v0, "sobjs fields=s_id,s_type,s_x,s_y,s_z"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
