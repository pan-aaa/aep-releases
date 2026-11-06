.class public Lcom/hozonauto/adas/AdasTrackingTaskHelper;
.super Ljava/lang/Object;
.source "AdasTrackingTaskHelper.java"


# instance fields
.field private mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

.field private mLastTracingId:I

.field private mStartTimeStamp:J


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/IntelliValueStorage;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    return-void
.end method

.method private parseWarningPriority(I)V
    .locals 13

    const v0, 0xffff

    if-eq p1, v0, :cond_1

    .line 71
    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v2, "parseWarningPriority() ADAS\u57cb\u70b9---id="

    const-string v3, "AdasTrackingTaskHelper"

    if-eqz v1, :cond_0

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "isPilotActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v2}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isNnpActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v2}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 74
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v1, 0x4

    if-eq p1, v1, :cond_10

    const/4 v1, 0x5

    if-eq p1, v1, :cond_f

    const/4 v1, 0x6

    if-eq p1, v1, :cond_e

    const/16 v1, 0x96

    if-eq p1, v1, :cond_d

    const/16 v1, 0xa1

    if-eq p1, v1, :cond_c

    const/16 v1, 0xa6

    if-eq p1, v1, :cond_b

    if-eq p1, v0, :cond_a

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    const-string v0, ""

    const-string v1, "suc"

    const-string v2, "\u65e0\u6cd5\u5f00\u542f"

    const-string v3, "\u6545\u969c\u4e0b\u5f00\u542f"

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    const-string v6, "fail"

    packed-switch p1, :pswitch_data_3

    packed-switch p1, :pswitch_data_4

    packed-switch p1, :pswitch_data_5

    const-string v0, "\u540e\u5907\u7bb1\u672a\u5173"

    const-string v1, "\u8f66\u95e8\u672a\u5173"

    const-string v2, "\u5b89\u5168\u5e26\u672a\u7cfb"

    const-string v3, "\u5239\u8f66\u8e0f\u677f\u8e29\u4e0b"

    const-string v4, "\u901f\u5ea6\u4e0d\u6ee1\u8db3"

    packed-switch p1, :pswitch_data_6

    goto/16 :goto_3

    .line 131
    :pswitch_0
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 127
    :pswitch_1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 123
    :pswitch_2
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 119
    :pswitch_3
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 115
    :pswitch_4
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 248
    :pswitch_5
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 236
    :pswitch_6
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 244
    :pswitch_7
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 240
    :pswitch_8
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u65e0\u8f66\u9053\u7ebf"

    invoke-virtual {p1, v6, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 232
    :pswitch_9
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 228
    :pswitch_a
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 212
    :pswitch_b
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 213
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 197
    :pswitch_c
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 198
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 187
    :pswitch_d
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 188
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 182
    :pswitch_e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 183
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x7f

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 207
    :pswitch_f
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 208
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x7e

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 152
    :pswitch_10
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    const/16 p1, 0x7b

    .line 153
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3

    .line 259
    :pswitch_11
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotEsc()V

    goto/16 :goto_3

    :pswitch_12
    const/16 p1, 0x79

    .line 296
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 297
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Start()V

    goto/16 :goto_3

    .line 159
    :pswitch_13
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 160
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v6

    if-eqz p1, :cond_2

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v7, v0

    goto :goto_1

    :cond_2
    move-wide v7, v4

    :goto_1
    if-eqz p1, :cond_3

    iget-wide v4, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_3
    move-wide v9, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual/range {v6 .. v12}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpDegrade2Pilot(DDJ)V

    goto/16 :goto_3

    .line 79
    :pswitch_14
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 139
    :pswitch_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mStartTimeStamp:J

    .line 140
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 141
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v6

    iget-wide v7, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mStartTimeStamp:J

    if-eqz p1, :cond_4

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v9, v0

    goto :goto_2

    :cond_4
    move-wide v9, v4

    :goto_2
    if-eqz p1, :cond_5

    iget-wide v4, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_5
    move-wide v11, v4

    invoke-virtual/range {v6 .. v12}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateActive(JDD)V

    goto/16 :goto_3

    .line 217
    :pswitch_16
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 220
    :pswitch_17
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 111
    :pswitch_18
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 107
    :pswitch_19
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 224
    :pswitch_1a
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    :pswitch_1b
    const/16 p1, 0x31

    .line 85
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 86
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 87
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initPilotOverrideStartTime()V

    goto/16 :goto_3

    .line 89
    :cond_6
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initAccOverrideStartTime()V

    .line 90
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accOverride()V

    goto/16 :goto_3

    .line 256
    :pswitch_1c
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotSuspend(Z)V

    goto/16 :goto_3

    .line 252
    :pswitch_1d
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotSuspendStart()V

    .line 253
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotSuspend(Z)V

    goto/16 :goto_3

    .line 144
    :pswitch_1e
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutFault(J)V

    goto/16 :goto_3

    .line 166
    :pswitch_1f
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseEnd(J)V

    goto/16 :goto_3

    .line 163
    :pswitch_20
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseStart(J)V

    goto/16 :goto_3

    .line 192
    :pswitch_21
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 193
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x24

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 147
    :pswitch_22
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    const/16 p1, 0x23

    .line 148
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 149
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutHandsOff(J)V

    goto/16 :goto_3

    :pswitch_23
    const/16 p1, 0x22

    .line 267
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 268
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    .line 269
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 270
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    goto/16 :goto_3

    .line 271
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 272
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReqStart()V

    goto/16 :goto_3

    .line 262
    :pswitch_24
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    const/16 p1, 0x21

    .line 263
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 264
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u63a5\u7ba1\u63d0\u9192"

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 202
    :pswitch_25
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 203
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 135
    :pswitch_26
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpPushTime()V

    const/16 p1, 0x1e

    .line 136
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3

    :pswitch_27
    const/16 p1, 0x1d

    .line 303
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3

    .line 278
    :pswitch_28
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    .line 279
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 280
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpAutoLaneChangeCommand(J)V

    goto/16 :goto_3

    .line 281
    :cond_8
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 282
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcActive()V

    goto/16 :goto_3

    .line 287
    :pswitch_29
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->alcEsc()V

    goto/16 :goto_3

    :pswitch_2a
    const/16 p1, 0x19

    .line 300
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3

    :pswitch_2b
    const/16 p1, 0x18

    .line 97
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3

    .line 293
    :pswitch_2c
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u53f3\u53d8\u9053\u5371\u9669"

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->alcDanger(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 290
    :pswitch_2d
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u5de6\u53d8\u9053\u5371\u9669"

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->alcDanger(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 100
    :pswitch_2e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 101
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto :goto_3

    .line 102
    :cond_9
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 103
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initAccTSRSpdLimitSetRequireTime()V

    goto :goto_3

    .line 177
    :pswitch_2f
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 178
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeCommand(J)V

    goto :goto_3

    .line 309
    :cond_a
    invoke-direct {p0}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parserSignalCancel()V

    goto :goto_3

    .line 169
    :cond_b
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpMissHighway()V

    goto :goto_3

    .line 172
    :cond_c
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHighMapLimit()V

    goto :goto_3

    .line 306
    :cond_d
    iput v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto :goto_3

    .line 94
    :cond_e
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accDriveOffInhibition()V

    goto :goto_3

    .line 82
    :cond_f
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accEsc()V

    goto :goto_3

    .line 156
    :cond_10
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutByUser(J)V

    :cond_11
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_2f
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x28
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2f
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x33
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x79
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x7e
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x84
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseWarningPriorityEp36(I)V
    .locals 11

    const v0, 0xffff

    if-eq p1, v0, :cond_1

    .line 391
    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v2, "parseWarningPriorityEp36() ADAS\u57cb\u70b9---id="

    const-string v3, "AdasTrackingTaskHelper"

    if-eqz v1, :cond_0

    .line 392
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "isPilotActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v2}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isNnpActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v2}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 394
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/16 v1, 0x22

    if-eq p1, v1, :cond_10

    const/16 v1, 0x28

    if-eq p1, v1, :cond_f

    const/16 v1, 0x33

    if-eq p1, v1, :cond_e

    const/16 v1, 0x4b

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    if-eq p1, v1, :cond_b

    const/16 v1, 0x10b

    if-eq p1, v1, :cond_a

    const/16 v1, 0x114

    if-eq p1, v1, :cond_9

    const/16 v1, 0x119

    if-eq p1, v1, :cond_8

    if-eq p1, v0, :cond_7

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_5

    const/16 v0, 0x30

    if-eq p1, v0, :cond_5

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    goto/16 :goto_3

    .line 422
    :pswitch_0
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseEnd(J)V

    goto/16 :goto_3

    .line 419
    :pswitch_1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseStart(J)V

    goto/16 :goto_3

    .line 481
    :pswitch_2
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 482
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x45

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 466
    :pswitch_3
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 467
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x44

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 456
    :pswitch_4
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 457
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x43

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 451
    :pswitch_5
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 452
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x42

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 412
    :pswitch_6
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutByUser(J)V

    goto/16 :goto_3

    .line 399
    :pswitch_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mStartTimeStamp:J

    .line 400
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 401
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v4

    iget-wide v5, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mStartTimeStamp:J

    if-eqz p1, :cond_2

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v7, v0

    goto :goto_1

    :cond_2
    move-wide v7, v2

    :goto_1
    if-eqz p1, :cond_3

    iget-wide v2, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_3
    move-wide v9, v2

    invoke-virtual/range {v4 .. v10}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateActive(JDD)V

    goto/16 :goto_3

    .line 404
    :pswitch_8
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutFault(J)V

    goto/16 :goto_3

    .line 461
    :pswitch_9
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 462
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x37

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 407
    :pswitch_a
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    const/16 p1, 0x36

    .line 408
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 409
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutHandsOff(J)V

    goto/16 :goto_3

    :pswitch_b
    const/16 p1, 0x35

    .line 494
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 495
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    .line 496
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 497
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    goto/16 :goto_3

    .line 444
    :pswitch_c
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 445
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x26

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3

    .line 446
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 447
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initAccTSRSpdLimitSetRequireTime()V

    goto/16 :goto_3

    .line 426
    :pswitch_d
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 427
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeCommand(J)V

    goto/16 :goto_3

    .line 432
    :cond_5
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    .line 433
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 434
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpAutoLaneChangeCommand(J)V

    goto/16 :goto_3

    .line 435
    :cond_6
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 436
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcActive()V

    goto/16 :goto_3

    .line 508
    :cond_7
    invoke-direct {p0}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parserSignalCancelEp36()V

    goto/16 :goto_3

    .line 502
    :cond_8
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpMissHighway()V

    goto/16 :goto_3

    .line 505
    :cond_9
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHighMapLimit()V

    goto :goto_3

    .line 441
    :cond_a
    iput v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto :goto_3

    .line 415
    :cond_b
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 416
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v4

    if-eqz p1, :cond_c

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v5, v0

    goto :goto_2

    :cond_c
    move-wide v5, v2

    :goto_2
    if-eqz p1, :cond_d

    iget-wide v2, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_d
    move-wide v7, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual/range {v4 .. v10}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpDegrade2Pilot(DDJ)V

    goto :goto_3

    .line 471
    :cond_e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 472
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto :goto_3

    .line 476
    :cond_f
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 477
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto :goto_3

    .line 486
    :cond_10
    iput v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 487
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_11

    .line 488
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 489
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    :cond_11
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x24
        :pswitch_d
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x35
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x42
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parserSignalCancel()V
    .locals 5

    .line 318
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v1, "parserSignalCancel() ADAS\u57cb\u70b9---id="

    const-string v2, "AdasTrackingTaskHelper"

    if-eqz v0, :cond_0

    .line 319
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "isPilotActive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isNnpActive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 321
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    :goto_0
    iget v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    const/16 v1, 0x31

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 324
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 325
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 326
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotOverride()V

    goto/16 :goto_1

    .line 328
    :cond_1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accNoOverride()V

    goto/16 :goto_1

    :cond_2
    const/16 v1, 0x18

    if-ne v0, v1, :cond_3

    .line 332
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accDriveOff()V

    goto/16 :goto_1

    :cond_3
    const/16 v1, 0x21

    if-ne v0, v1, :cond_4

    .line 334
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u529f\u80fd\u9000\u51fa\u63d0\u9192"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_4
    const/16 v1, 0x22

    if-ne v0, v1, :cond_8

    .line 336
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 337
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 338
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto/16 :goto_1

    .line 339
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 340
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u63a5\u7ba1\u63d0\u9192"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 341
    :cond_6
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccActive()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 342
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "suc"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 343
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccOff()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 344
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "fail"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_8
    const/16 v1, 0x19

    if-ne v0, v1, :cond_9

    .line 348
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 349
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 350
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u5de6"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcLaneChangeSuc(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_9
    const/16 v1, 0x1d

    if-ne v0, v1, :cond_a

    .line 354
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 355
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 356
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u53f3"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcLaneChangeSuc(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_a
    const/16 v1, 0x96

    if-ne v0, v1, :cond_b

    .line 360
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 361
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 362
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeOver(J)V

    goto :goto_1

    :cond_b
    const/16 v1, 0x7b

    if-ne v0, v1, :cond_d

    .line 366
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 367
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 368
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_1

    .line 369
    :cond_c
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 370
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u8131\u624b\u4e00\u7ea7"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarning(Ljava/lang/String;)V

    goto :goto_1

    :cond_d
    const/16 v1, 0x23

    if-ne v0, v1, :cond_f

    .line 374
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_10

    .line 375
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 376
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_1

    .line 377
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 378
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u8131\u624b\u4e8c\u7ea7"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarning(Ljava/lang/String;)V

    goto :goto_1

    :cond_f
    const/16 v1, 0x79

    if-ne v0, v1, :cond_10

    .line 382
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3()V

    .line 385
    :cond_10
    :goto_1
    iput v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    return-void
.end method

.method private parserSignalCancelEp36()V
    .locals 5

    .line 514
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v1, "parserSignalCancelEp36() ADAS\u57cb\u70b9---id="

    const-string v2, "AdasTrackingTaskHelper"

    if-eqz v0, :cond_0

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "isPilotActive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isNnpActive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 517
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    :goto_0
    iget v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    const/16 v1, 0x36

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 520
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_5

    .line 521
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 522
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_1

    .line 523
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 524
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u8131\u624b\u4e8c\u7ea7"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarning(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/16 v1, 0x10b

    if-ne v0, v1, :cond_3

    .line 528
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_5

    .line 529
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 530
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeOver(J)V

    goto :goto_1

    :cond_3
    const/16 v1, 0x22

    if-ne v0, v1, :cond_4

    .line 534
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_5

    .line 535
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 536
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_1

    :cond_4
    const/16 v1, 0x35

    if-ne v0, v1, :cond_5

    .line 541
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_5

    .line 542
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 543
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    .line 548
    :cond_5
    :goto_1
    iput v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    return-void
.end method


# virtual methods
.method public accTSRSpdLimitSet()V
    .locals 2

    .line 555
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "suc"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accTSRSpdLimitSet(Ljava/lang/String;)V

    return-void
.end method

.method public addTracingTask(II)V
    .locals 1

    const v0, 0x21400582

    if-ne p1, v0, :cond_1

    .line 46
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 47
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parseWarningPriorityEp36(I)V

    goto :goto_1

    .line 49
    :cond_0
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parseWarningPriority(I)V

    goto :goto_1

    :cond_1
    const v0, 0x21400819

    if-ne p1, v0, :cond_3

    if-lez p2, :cond_2

    .line 53
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initTsrSpeedWarnStartTime()V

    goto :goto_1

    .line 55
    :cond_2
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sasActive()V

    goto :goto_1

    :cond_3
    const v0, 0x21400814

    if-eq p1, v0, :cond_6

    const v0, 0x21400815

    if-ne p1, v0, :cond_4

    goto :goto_0

    :cond_4
    const v0, 0x26400820

    if-ne p1, v0, :cond_7

    const/4 p1, 0x1

    if-ne p2, p1, :cond_5

    .line 62
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string p2, "\u5de6\u4fa7"

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Position(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 p1, 0x4

    if-ne p2, p1, :cond_7

    .line 64
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string p2, "\u53f3\u4fa7"

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Position(Ljava/lang/String;)V

    goto :goto_1

    .line 59
    :cond_6
    :goto_0
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->tsrActive()V

    :cond_7
    :goto_1
    return-void
.end method
