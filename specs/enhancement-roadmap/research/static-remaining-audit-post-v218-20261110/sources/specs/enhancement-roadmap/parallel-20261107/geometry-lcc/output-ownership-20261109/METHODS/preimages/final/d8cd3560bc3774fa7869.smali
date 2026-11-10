.method public printSRLineObjs(ZZ)V
    .registers 6

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_x:[F

    aput-object v2, v1, v0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_y:[F

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->n_z:[F

    aput-object v2, v1, v0

    const-string v0, "SRLineObj fields=n_x,n_y,n_z"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sPrintLogRows(ZZLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
