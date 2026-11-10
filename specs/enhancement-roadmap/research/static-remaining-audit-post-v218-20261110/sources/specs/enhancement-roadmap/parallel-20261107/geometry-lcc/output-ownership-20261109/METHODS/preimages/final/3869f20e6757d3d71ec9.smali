.method private static sAppendSR(Ljava/lang/String;)V
    .registers 7

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    if-eqz v0, :cond_9

    if-eqz p0, :cond_9

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->append(Ljava/lang/String;)V

    :cond_9
    return-void
.end method
