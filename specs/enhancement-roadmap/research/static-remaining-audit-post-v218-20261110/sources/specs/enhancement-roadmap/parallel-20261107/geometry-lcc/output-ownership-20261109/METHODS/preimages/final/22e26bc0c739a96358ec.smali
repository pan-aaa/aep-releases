.method private static sCleanupSR()V
    .registers 9

    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Download/sr/log"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_36

    array-length v7, v0

    if-nez v7, :cond_36

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide v4, 0x240c8400

    sub-long v2, v2, v4

    const/4 v1, 0x0

    :goto_22
    if-ge v1, v7, :cond_36

    aget-object v6, v0, v1

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v8, v4, v2

    if-ltz v8, :cond_2f

    goto :goto_33

    :cond_2f
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v8

    :goto_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_36
    return-void
.end method
