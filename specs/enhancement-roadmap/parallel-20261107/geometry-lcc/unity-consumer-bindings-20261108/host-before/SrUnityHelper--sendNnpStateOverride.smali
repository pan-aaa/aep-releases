.method public static sendNnpStateOverride(Ljava/lang/String;)V
    .locals 4

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogGate(Ljava/lang/String;)V

    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-eqz v0, :nnp_override_uninitialized

    if-eqz p0, :nnp_override_null

    new-instance v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V

    iput-object p0, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    const v1, 0x21400844

    iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    new-instance v1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v2, "ADAS_SIGNAL"

    iput-object v2, v1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    iput-object v0, v1, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v2

    const-string v3, "SR"

    invoke-virtual {v2, v3, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "returned"
    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    return-void

    :nnp_override_uninitialized
    const-string v0, "skipped_uninitialized"
    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    return-void

    :nnp_override_null
    const-string v0, "skipped_null_value"
    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
