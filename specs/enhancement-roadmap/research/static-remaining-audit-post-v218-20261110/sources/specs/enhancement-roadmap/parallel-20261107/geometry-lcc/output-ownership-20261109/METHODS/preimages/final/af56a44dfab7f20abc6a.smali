.method private static sLogZero(Ljava/lang/Object;I)Z
    .registers 4

    if-eqz p0, :cond_25

    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-ge p1, v0, :cond_25

    instance-of v0, p0, [F

    if-eqz v0, :cond_14

    check-cast p0, [F

    aget v0, p0, p1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    goto :goto_21

    :cond_14
    instance-of v0, p0, [B

    if-eqz v0, :cond_1d

    check-cast p0, [B

    aget-byte v0, p0, p1

    goto :goto_21

    :cond_1d
    check-cast p0, [I

    aget v0, p0, p1

    :goto_21
    if-nez v0, :cond_25

    const/4 v0, 0x1

    return v0

    :cond_25
    const/4 v0, 0x0

    return v0
.end method
