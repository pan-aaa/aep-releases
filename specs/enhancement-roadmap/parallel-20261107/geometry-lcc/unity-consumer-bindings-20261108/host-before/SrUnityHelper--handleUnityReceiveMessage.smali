.method public handleUnityReceiveMessage(Ljava/lang/String;)V
    .locals 7

    .line 191
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleUnityReceiveMessage params: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-class v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    if-nez v0, :cond_0

    return-void

    .line 196
    :cond_0
    iget-object v1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 197
    invoke-static {v1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, -0x1

    .line 198
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v3, "LISTEN_SIGNAL"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_1
    const-string v3, "LOADING_STATE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v6

    goto :goto_0

    :sswitch_2
    const-string v3, "BURIED_POINT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v5

    goto :goto_0

    :sswitch_3
    const-string v3, "SHOW_STATE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v4

    :cond_1
    :goto_0
    if-eqz v2, :cond_5

    const-string v1, "1"

    if-eq v2, v6, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    goto/16 :goto_1

    .line 225
    :cond_2
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 226
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$b0Wr-F5coVH0M4Rn85cH3Nm7CfM;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$b0Wr-F5coVH0M4Rn85cH3Nm7CfM;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 221
    :cond_3
    const-class v0, Lcom/hozonauto/sr/bean/BuriedPointData;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/sr/bean/BuriedPointData;

    .line 222
    invoke-static {p1}, Lcom/hozonauto/sr/util/BuriedPointUtils;->buildSRPointData(Lcom/hozonauto/sr/bean/BuriedPointData;)V

    goto :goto_1

    .line 207
    :cond_4
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 208
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->setUnityStatus(Z)V

    .line 209
    iput-boolean v6, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    const-string v1, "sr_init_finished"
    const-string v2, "source=handleUnityReceiveMessage phase=LOADING_STATE_1_applied"
    invoke-direct {p0, v1, v2}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->setLicensePlate()V

    .line 213
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;

    const-wide/16 v0, 0x5dc

    invoke-static {p1, v0, v1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    .line 216
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->changeUnity()V

    .line 217
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 200
    :cond_5
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 201
    const-class v0, Lcom/hozonauto/sr/bean/SignalBean;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/sr/bean/SignalBean;

    .line 202
    iget-object p1, p1, Lcom/hozonauto/sr/bean/SignalBean;->signalIds:[Ljava/lang/String;

    .line 203
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    sget-object v0, Lcom/hozonauto/sr/util/-$$Lambda$wddj3-hVVrg0MkscpMtYt3BzY8Y;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$wddj3-hVVrg0MkscpMtYt3BzY8Y;

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p1

    .line 204
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setAdasIds([I)V

    :cond_6
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x6960ef51 -> :sswitch_3
        -0x59b88a66 -> :sswitch_2
        0x211a578e -> :sswitch_1
        0x3f132020 -> :sswitch_0
    .end sparse-switch
.end method
