.method public sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .registers 7

    const-string v0, "sr_worker_enter"

    const-string v1, "source=sendSRData phase=entry"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "sr_skip_uninitialized"

    const-string v1, "source=sendSRData initialized=false result=skipped unity_ack=none"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    if-nez p1, :cond_1f

    const-string v0, "sr_skip_null"

    const-string v1, "source=sendSRData initialized=true frame=null result=skipped unity_ack=none"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 497
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    if-nez v0, :cond_31

    .line 498
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 499
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v1, "new EnvironmentData one time"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    :cond_31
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

    if-eqz p1, :cond_5d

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
    :cond_5d
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    if-nez p1, :cond_6f

    .line 506
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    .line 507
    sget-object p1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v0, "new CarMapData one time"

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :cond_6f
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

    if-ne v2, v4, :cond_9a

    goto :goto_ae

    :cond_9a
    if-ne v0, v4, :cond_9f

    if-eqz v1, :cond_9f

    goto :goto_ae

    :cond_9f
    const/4 v4, 0x3

    if-ne v2, v4, :cond_a5

    if-eqz v3, :cond_a5

    goto :goto_ae

    :cond_a5
    const/4 v4, 0x3

    if-ne v0, v4, :cond_ad

    if-eqz v1, :cond_ad

    if-eqz v3, :cond_ad

    goto :goto_ae

    :cond_ad
    goto :goto_b4

    :goto_ae
    const-string v4, "2"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    goto :goto_b9

    :goto_b4
    const-string v4, "0"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    :goto_b9
    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavCollector;->overrideReturned(Ljava/lang/String;)V

    return-void
.end method
