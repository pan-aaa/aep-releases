.method public sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 5

    const-string v0, "sr_worker_enter"
    const-string v1, "source=sendSRData phase=entry"
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "sr_skip_uninitialized"
    const-string v1, "source=sendSRData initialized=false result=skipped unity_ack=none"
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V
    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string v0, "sr_skip_null"
    const-string v1, "source=sendSRData initialized=true frame=null result=skipped unity_ack=none"
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V
    return-void

    .line 497
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    if-nez v0, :cond_2

    .line 498
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 499
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v1, "new EnvironmentData one time"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureOutput(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSrFrameTick()V

    .line 502
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 503
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogType()Z

    move-result v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogFilter()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printLog(ZZ)V

    .line 505
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    if-nez p1, :cond_4

    .line 506
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    .line 507
    sget-object p1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v0, "new CarMapData one time"

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v0, "ENVIRONMENT_DATA"

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 510
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->envData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 512
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->sendReturned()V

    const-string v0, "sr_send_returned"
    const-string v1, "source=sendSRData boundary=MultiWindowDataManager.sendData2Unity action=ENVIRONMENT_DATA result=returned unity_ack=none rendered=unknown"
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const/4 v4, 0x2

    if-ne v2, v4, :cond_5

    goto :goto_0

    :cond_5
    if-ne v0, v4, :cond_6

    if-eqz v1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v4, 0x3

    if-ne v2, v4, :cond_7

    if-eqz v3, :cond_7

    goto :goto_0

    :cond_7
    const/4 v4, 0x3

    if-ne v0, v4, :cond_8

    if-eqz v1, :cond_8

    if-eqz v3, :cond_8

    goto :goto_0

    :cond_8
    goto :goto_1

    :goto_0
    const-string v4, "2"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    const-string v4, "0"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    :goto_2
    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavCollector;->overrideReturned(Ljava/lang/String;)V

    return-void
.end method
