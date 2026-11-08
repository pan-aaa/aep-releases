.method public sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V
    .locals 4

    .line 316
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0
    # turn_diag_begin
    const/16 v1, 0x1c
    invoke-static {p1, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    if-nez v0, :cond_0

    return-void

    .line 319
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x21400844

    if-eq v0, v1, :cond_4

    .line 320
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 321
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 322
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 323
    sget-object v1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "slotId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " carPortInfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendCarPortToUnity(B[F)V

    goto :goto_1

    .line 326
    :cond_1
    new-instance v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-direct {v1}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V

    .line 327
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 328
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const v2, 0x2140064e

    if-ne v0, v2, :cond_3

    const-string v0, "1"

    .line 331
    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_0

    .line 333
    :cond_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 336
    :goto_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    .line 337
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    .line 338
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    .line 339
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    .line 341
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v0, "ADAS_SIGNAL"

    .line 342
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 343
    iput-object v1, p1, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 344
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    const-string v1, "SR"

    # turn_diag_begin
    const/16 v2, 0x1d
    invoke-static {v2, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V
    # turn_diag_end
    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V
    # turn_diag_begin
    const/16 v2, 0x1e
    invoke-static {v2, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V
    # turn_diag_end

    :cond_4
    :goto_1
    return-void
.end method
