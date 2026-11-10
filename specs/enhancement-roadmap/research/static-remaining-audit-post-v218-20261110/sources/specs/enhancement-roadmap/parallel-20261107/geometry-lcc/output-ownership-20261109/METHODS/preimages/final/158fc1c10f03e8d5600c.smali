.method private static sEmitLogRows(Ljava/lang/String;)V
    .registers 2

    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sAppendSR(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    :goto_5
    :try_start_5
    const-string v0, "EnvironmentData"

    invoke-static {v0, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception v0

    return-void
.end method
