.method private sLogCell(Ljava/lang/Object;IZ)Ljava/lang/String;
    .registers 5

    if-eqz p1, :cond_29

    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-ge p2, v0, :cond_2c

    instance-of v0, p1, [F

    if-eqz v0, :cond_15

    check-cast p1, [F

    aget v0, p1, p2

    invoke-direct {p0, p3, v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->getStringByLogType(ZF)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    instance-of v0, p1, [B

    if-eqz v0, :cond_20

    check-cast p1, [B

    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    goto :goto_24

    :cond_20
    check-cast p1, [I

    aget v0, p1, p2

    :goto_24
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_29
    const-string v0, "<null>"

    return-object v0

    :cond_2c
    const-string v0, "<short>"

    return-object v0
.end method
