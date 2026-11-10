.class public Lcom/hozonauto/adas/AdasTrackingTaskHelper;
.super Ljava/lang/Object;
.source "AdasTrackingTaskHelper.java"


# instance fields
.field private mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

.field private mLastTracingId:I

.field private mStartTimeStamp:J


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/IntelliValueStorage;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    return-void
.end method

.method private parseWarningPriority(I)V
    .registers 15

    const v0, 0xffff

    if-eq p1, v0, :cond_4e

    .line 71
    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v2, "parseWarningPriority() ADAS\u57cb\u70b9---id="

    const-string v3, "AdasTrackingTaskHelper"

    if-eqz v1, :cond_3c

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

    goto :goto_4e

    .line 74
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4e
    :goto_4e
    const/4 v1, 0x4

    if-eq p1, v1, :cond_3d1

    const/4 v1, 0x5

    if-eq p1, v1, :cond_3c9

    const/4 v1, 0x6

    if-eq p1, v1, :cond_3c1

    const/16 v1, 0x96

    if-eq p1, v1, :cond_3be

    const/16 v1, 0xa1

    if-eq p1, v1, :cond_3b6

    const/16 v1, 0xa6

    if-eq p1, v1, :cond_3ae

    if-eq p1, v0, :cond_3aa

    packed-switch p1, :pswitch_data_3de

    packed-switch p1, :pswitch_data_404

    packed-switch p1, :pswitch_data_40e

    const-string v0, ""

    const-string v1, "suc"

    const-string v2, "\u65e0\u6cd5\u5f00\u542f"

    const-string v3, "\u6545\u969c\u4e0b\u5f00\u542f"

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    const-string v6, "fail"

    packed-switch p1, :pswitch_data_418

    packed-switch p1, :pswitch_data_42c

    packed-switch p1, :pswitch_data_436

    const-string v0, "\u540e\u5907\u7bb1\u672a\u5173"

    const-string v1, "\u8f66\u95e8\u672a\u5173"

    const-string v2, "\u5b89\u5168\u5e26\u672a\u7cfb"

    const-string v3, "\u5239\u8f66\u8e0f\u677f\u8e29\u4e0b"

    const-string v4, "\u901f\u5ea6\u4e0d\u6ee1\u8db3"

    packed-switch p1, :pswitch_data_444

    goto/16 :goto_3dc

    .line 131
    :pswitch_92
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 127
    :pswitch_9b
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 123
    :pswitch_a4
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 119
    :pswitch_ad
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 115
    :pswitch_b6
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 248
    :pswitch_bf
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 236
    :pswitch_c8
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 244
    :pswitch_d1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 240
    :pswitch_da
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u65e0\u8f66\u9053\u7ebf"

    invoke-virtual {p1, v6, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 232
    :pswitch_e5
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 228
    :pswitch_ee
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 212
    :pswitch_f7
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 213
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 197
    :pswitch_10c
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 198
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x81

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 187
    :pswitch_121
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 188
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 182
    :pswitch_136
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 183
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x7f

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 207
    :pswitch_14b
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 208
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x7e

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 152
    :pswitch_160
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    const/16 p1, 0x7b

    .line 153
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3dc

    .line 259
    :pswitch_171
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotEsc()V

    goto/16 :goto_3dc

    :pswitch_17a
    const/16 p1, 0x79

    .line 296
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 297
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Start()V

    goto/16 :goto_3dc

    .line 159
    :pswitch_187
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 160
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v6

    if-eqz p1, :cond_199

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v7, v0

    goto :goto_19a

    :cond_199
    move-wide v7, v4

    :goto_19a
    if-eqz p1, :cond_19e

    iget-wide v4, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_19e
    move-wide v9, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual/range {v6 .. v12}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpDegrade2Pilot(DDJ)V

    goto/16 :goto_3dc

    .line 79
    :pswitch_1a8
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 139
    :pswitch_1b1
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

    if-eqz p1, :cond_1cb

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v9, v0

    goto :goto_1cc

    :cond_1cb
    move-wide v9, v4

    :goto_1cc
    if-eqz p1, :cond_1d0

    iget-wide v4, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_1d0
    move-wide v11, v4

    invoke-virtual/range {v6 .. v12}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateActive(JDD)V

    goto/16 :goto_3dc

    .line 217
    :pswitch_1d6
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 220
    :pswitch_1df
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 111
    :pswitch_1e8
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 107
    :pswitch_1f1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 224
    :pswitch_1fa
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v6, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotActive(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3dc

    :pswitch_203
    const/16 p1, 0x31

    .line 85
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 86
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_21e

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_21e

    .line 87
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initPilotOverrideStartTime()V

    goto/16 :goto_3dc

    .line 89
    :cond_21e
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initAccOverrideStartTime()V

    .line 90
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accOverride()V

    goto/16 :goto_3dc

    .line 256
    :pswitch_232
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotSuspend(Z)V

    goto/16 :goto_3dc

    .line 252
    :pswitch_23c
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotSuspendStart()V

    .line 253
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotSuspend(Z)V

    goto/16 :goto_3dc

    .line 144
    :pswitch_24d
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutFault(J)V

    goto/16 :goto_3dc

    .line 166
    :pswitch_25a
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseEnd(J)V

    goto/16 :goto_3dc

    .line 163
    :pswitch_267
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseStart(J)V

    goto/16 :goto_3dc

    .line 192
    :pswitch_274
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 193
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x24

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 147
    :pswitch_289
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

    goto/16 :goto_3dc

    :pswitch_2a5
    const/16 p1, 0x22

    .line 267
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 268
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    .line 269
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_2c0

    .line 270
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    goto/16 :goto_3dc

    .line 271
    :cond_2c0
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 272
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReqStart()V

    goto/16 :goto_3dc

    .line 262
    :pswitch_2d1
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

    goto/16 :goto_3dc

    .line 202
    :pswitch_2eb
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 203
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_3dc

    .line 135
    :pswitch_300
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpPushTime()V

    const/16 p1, 0x1e

    .line 136
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3dc

    :pswitch_311
    const/16 p1, 0x1d

    .line 303
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3dc

    .line 278
    :pswitch_317
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    .line 279
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_32e

    .line 280
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpAutoLaneChangeCommand(J)V

    goto/16 :goto_3dc

    .line 281
    :cond_32e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 282
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcActive()V

    goto/16 :goto_3dc

    .line 287
    :pswitch_33f
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->alcEsc()V

    goto/16 :goto_3dc

    :pswitch_348
    const/16 p1, 0x19

    .line 300
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3dc

    :pswitch_34e
    const/16 p1, 0x18

    .line 97
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto/16 :goto_3dc

    .line 293
    :pswitch_354
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u53f3\u53d8\u9053\u5371\u9669"

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->alcDanger(Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 290
    :pswitch_35f
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string v0, "\u5de6\u53d8\u9053\u5371\u9669"

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->alcDanger(Ljava/lang/String;)V

    goto/16 :goto_3dc

    .line 100
    :pswitch_36a
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_37e

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_37e

    .line 101
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto :goto_3dc

    .line 102
    :cond_37e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 103
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initAccTSRSpdLimitSetRequireTime()V

    goto :goto_3dc

    .line 177
    :pswitch_394
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_3dc

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_3dc

    .line 178
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeCommand(J)V

    goto :goto_3dc

    .line 309
    :cond_3aa
    invoke-direct {p0}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parserSignalCancel()V

    goto :goto_3dc

    .line 169
    :cond_3ae
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpMissHighway()V

    goto :goto_3dc

    .line 172
    :cond_3b6
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHighMapLimit()V

    goto :goto_3dc

    .line 306
    :cond_3be
    iput v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto :goto_3dc

    .line 94
    :cond_3c1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accDriveOffInhibition()V

    goto :goto_3dc

    .line 82
    :cond_3c9
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accEsc()V

    goto :goto_3dc

    .line 156
    :cond_3d1
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutByUser(J)V

    :cond_3dc
    :goto_3dc
    return-void

    nop

    :pswitch_data_3de
    .packed-switch 0x14
        :pswitch_394
        :pswitch_36a
        :pswitch_35f
        :pswitch_354
        :pswitch_34e
        :pswitch_348
        :pswitch_33f
        :pswitch_317
        :pswitch_317
        :pswitch_311
        :pswitch_300
        :pswitch_394
        :pswitch_2eb
        :pswitch_2d1
        :pswitch_2a5
        :pswitch_289
        :pswitch_274
    .end packed-switch

    :pswitch_data_404
    .packed-switch 0x28
        :pswitch_267
        :pswitch_25a
        :pswitch_24d
    .end packed-switch

    :pswitch_data_40e
    .packed-switch 0x2f
        :pswitch_23c
        :pswitch_232
        :pswitch_203
    .end packed-switch

    :pswitch_data_418
    .packed-switch 0x33
        :pswitch_1fa
        :pswitch_1f1
        :pswitch_1e8
        :pswitch_1df
        :pswitch_1d6
        :pswitch_1b1
        :pswitch_1a8
        :pswitch_187
    .end packed-switch

    :pswitch_data_42c
    .packed-switch 0x79
        :pswitch_17a
        :pswitch_171
        :pswitch_160
    .end packed-switch

    :pswitch_data_436
    .packed-switch 0x7e
        :pswitch_14b
        :pswitch_136
        :pswitch_121
        :pswitch_10c
        :pswitch_f7
    .end packed-switch

    :pswitch_data_444
    .packed-switch 0x84
        :pswitch_ee
        :pswitch_e5
        :pswitch_da
        :pswitch_d1
        :pswitch_c8
        :pswitch_bf
        :pswitch_b6
        :pswitch_ad
        :pswitch_a4
        :pswitch_9b
        :pswitch_92
    .end packed-switch
.end method

.method private parseWarningPriorityEp36(I)V
    .registers 13

    const v0, 0xffff

    if-eq p1, v0, :cond_4e

    .line 391
    iget-object v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v2, "parseWarningPriorityEp36() ADAS\u57cb\u70b9---id="

    const-string v3, "AdasTrackingTaskHelper"

    if-eqz v1, :cond_3c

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

    goto :goto_4e

    .line 394
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4e
    :goto_4e
    const/16 v1, 0x22

    if-eq p1, v1, :cond_242

    const/16 v1, 0x28

    if-eq p1, v1, :cond_230

    const/16 v1, 0x33

    if-eq p1, v1, :cond_21e

    const/16 v1, 0x4b

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    if-eq p1, v1, :cond_1fe

    const/16 v1, 0x10b

    if-eq p1, v1, :cond_1fb

    const/16 v1, 0x114

    if-eq p1, v1, :cond_1f3

    const/16 v1, 0x119

    if-eq p1, v1, :cond_1ea

    if-eq p1, v0, :cond_1e5

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_1bd

    const/16 v0, 0x30

    if-eq p1, v0, :cond_1bd

    packed-switch p1, :pswitch_data_25a

    packed-switch p1, :pswitch_data_264

    packed-switch p1, :pswitch_data_274

    goto/16 :goto_259

    .line 422
    :pswitch_81
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseEnd(J)V

    goto/16 :goto_259

    .line 419
    :pswitch_8e
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePauseStart(J)V

    goto/16 :goto_259

    .line 481
    :pswitch_9b
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 482
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x45

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_259

    .line 466
    :pswitch_b0
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 467
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x44

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_259

    .line 456
    :pswitch_c5
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 457
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x43

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_259

    .line 451
    :pswitch_da
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 452
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x42

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_259

    .line 412
    :pswitch_ef
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutByUser(J)V

    goto/16 :goto_259

    .line 399
    :pswitch_fc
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

    if-eqz p1, :cond_116

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v7, v0

    goto :goto_117

    :cond_116
    move-wide v7, v2

    :goto_117
    if-eqz p1, :cond_11b

    iget-wide v2, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_11b
    move-wide v9, v2

    invoke-virtual/range {v4 .. v10}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateActive(JDD)V

    goto/16 :goto_259

    .line 404
    :pswitch_121
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateDropoutFault(J)V

    goto/16 :goto_259

    .line 461
    :pswitch_12e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 462
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x37

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_259

    .line 407
    :pswitch_143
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

    goto/16 :goto_259

    :pswitch_15f
    const/16 p1, 0x35

    .line 494
    iput p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 495
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    .line 496
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 497
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    goto/16 :goto_259

    .line 444
    :pswitch_17a
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_18f

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_18f

    .line 445
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/16 v0, 0x26

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto/16 :goto_259

    .line 446
    :cond_18f
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 447
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initAccTSRSpdLimitSetRequireTime()V

    goto/16 :goto_259

    .line 426
    :pswitch_1a6
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 427
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeCommand(J)V

    goto/16 :goto_259

    .line 432
    :cond_1bd
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    .line 433
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_1d4

    .line 434
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpAutoLaneChangeCommand(J)V

    goto/16 :goto_259

    .line 435
    :cond_1d4
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 436
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcActive()V

    goto/16 :goto_259

    .line 508
    :cond_1e5
    invoke-direct {p0}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parserSignalCancelEp36()V

    goto/16 :goto_259

    .line 502
    :cond_1ea
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpMissHighway()V

    goto/16 :goto_259

    .line 505
    :cond_1f3
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHighMapLimit()V

    goto :goto_259

    .line 441
    :cond_1fb
    iput v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    goto :goto_259

    .line 415
    :cond_1fe
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/NeLocationManager;->getLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 416
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v4

    if-eqz p1, :cond_210

    iget-wide v0, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lon:D

    move-wide v5, v0

    goto :goto_211

    :cond_210
    move-wide v5, v2

    :goto_211
    if-eqz p1, :cond_215

    iget-wide v2, p1, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->lat:D

    :cond_215
    move-wide v7, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual/range {v4 .. v10}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpDegrade2Pilot(DDJ)V

    goto :goto_259

    .line 471
    :cond_21e
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 472
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto :goto_259

    .line 476
    :cond_230
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 477
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpScene(I)V

    goto :goto_259

    .line 486
    :cond_242
    iput v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    .line 487
    iget-object p1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz p1, :cond_259

    .line 488
    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result p1

    if-eqz p1, :cond_259

    .line 489
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initNnpHandsOffWarningStartTime()V

    :cond_259
    :goto_259
    return-void

    :pswitch_data_25a
    .packed-switch 0x24
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_17a
    .end packed-switch

    :pswitch_data_264
    .packed-switch 0x35
        :pswitch_15f
        :pswitch_143
        :pswitch_12e
        :pswitch_121
        :pswitch_fc
        :pswitch_ef
    .end packed-switch

    :pswitch_data_274
    .packed-switch 0x42
        :pswitch_da
        :pswitch_c5
        :pswitch_b0
        :pswitch_9b
        :pswitch_8e
        :pswitch_81
    .end packed-switch
.end method

.method private parserSignalCancel()V
    .registers 6

    .line 318
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v1, "parserSignalCancel() ADAS\u57cb\u70b9---id="

    const-string v2, "AdasTrackingTaskHelper"

    if-eqz v0, :cond_39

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

    goto :goto_4d

    .line 321
    :cond_39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    :goto_4d
    iget v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    const/16 v1, 0x31

    const/4 v2, 0x0

    if-ne v0, v1, :cond_70

    .line 324
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 325
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 326
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotOverride()V

    goto/16 :goto_185

    .line 328
    :cond_67
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accNoOverride()V

    goto/16 :goto_185

    :cond_70
    const/16 v1, 0x18

    if-ne v0, v1, :cond_7d

    .line 332
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accDriveOff()V

    goto/16 :goto_185

    :cond_7d
    const/16 v1, 0x21

    if-ne v0, v1, :cond_8c

    .line 334
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u529f\u80fd\u9000\u51fa\u63d0\u9192"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_185

    :cond_8c
    const/16 v1, 0x22

    if-ne v0, v1, :cond_dd

    .line 336
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 337
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_a4

    .line 338
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto/16 :goto_185

    .line 339
    :cond_a4
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 340
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u63a5\u7ba1\u63d0\u9192"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_185

    .line 341
    :cond_b7
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccActive()Z

    move-result v0

    if-eqz v0, :cond_ca

    .line 342
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "suc"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_185

    .line 343
    :cond_ca
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isAccOff()Z

    move-result v0

    if-eqz v0, :cond_185

    .line 344
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "fail"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accTakeOverReq(Ljava/lang/String;)V

    goto/16 :goto_185

    :cond_dd
    const/16 v1, 0x19

    if-ne v0, v1, :cond_f6

    .line 348
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 349
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_185

    .line 350
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u5de6"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcLaneChangeSuc(Ljava/lang/String;)V

    goto/16 :goto_185

    :cond_f6
    const/16 v1, 0x1d

    if-ne v0, v1, :cond_10f

    .line 354
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 355
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_185

    .line 356
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u53f3"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotAlcLaneChangeSuc(Ljava/lang/String;)V

    goto/16 :goto_185

    :cond_10f
    const/16 v1, 0x96

    if-ne v0, v1, :cond_129

    .line 360
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 361
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_185

    .line 362
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeOver(J)V

    goto :goto_185

    :cond_129
    const/16 v1, 0x7b

    if-ne v0, v1, :cond_151

    .line 366
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 367
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_13f

    .line 368
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_185

    .line 369
    :cond_13f
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_185

    .line 370
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u8131\u624b\u4e00\u7ea7"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarning(Ljava/lang/String;)V

    goto :goto_185

    :cond_151
    const/16 v1, 0x23

    if-ne v0, v1, :cond_17a

    .line 374
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_185

    .line 375
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_168

    .line 376
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_185

    .line 377
    :cond_168
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_185

    .line 378
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u8131\u624b\u4e8c\u7ea7"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarning(Ljava/lang/String;)V

    goto :goto_185

    :cond_17a
    const/16 v1, 0x79

    if-ne v0, v1, :cond_185

    .line 382
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3()V

    .line 385
    :cond_185
    :goto_185
    iput v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    return-void
.end method

.method private parserSignalCancelEp36()V
    .registers 6

    .line 514
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    const-string v1, "parserSignalCancelEp36() ADAS\u57cb\u70b9---id="

    const-string v2, "AdasTrackingTaskHelper"

    if-eqz v0, :cond_39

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

    goto :goto_4d

    .line 517
    :cond_39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    :goto_4d
    iget v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    const/16 v1, 0x36

    const/4 v2, 0x0

    if-ne v0, v1, :cond_79

    .line 520
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_bf

    .line 521
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 522
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_bf

    .line 523
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isPilotActive()Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 524
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "\u8131\u624b\u4e8c\u7ea7"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotHandsOffWarning(Ljava/lang/String;)V

    goto :goto_bf

    :cond_79
    const/16 v1, 0x10b

    if-ne v0, v1, :cond_93

    .line 528
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_bf

    .line 529
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 530
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeOver(J)V

    goto :goto_bf

    :cond_93
    const/16 v1, 0x22

    if-ne v0, v1, :cond_a9

    .line 534
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_bf

    .line 535
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 536
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    goto :goto_bf

    :cond_a9
    const/16 v1, 0x35

    if-ne v0, v1, :cond_bf

    .line 541
    iget-object v0, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mIntelliValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    if-eqz v0, :cond_bf

    .line 542
    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->isNnpActive()Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 543
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpHandsOffEvent(I)V

    .line 548
    :cond_bf
    :goto_bf
    iput v2, p0, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->mLastTracingId:I

    return-void
.end method


# virtual methods
.method public accTSRSpdLimitSet()V
    .registers 3

    .line 555
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    const-string v1, "suc"

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->accTSRSpdLimitSet(Ljava/lang/String;)V

    return-void
.end method

.method public addTracingTask(II)V
    .registers 4

    const v0, 0x21400582

    if-ne p1, v0, :cond_13

    .line 46
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 47
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parseWarningPriorityEp36(I)V

    goto :goto_5f

    .line 49
    :cond_f
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->parseWarningPriority(I)V

    goto :goto_5f

    :cond_13
    const v0, 0x21400819

    if-ne p1, v0, :cond_2e

    if-lez p2, :cond_26

    .line 53
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initTsrSpeedWarnStartTime()V

    goto :goto_5f

    .line 55
    :cond_26
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sasActive()V

    goto :goto_5f

    :cond_2e
    const v0, 0x21400814

    if-eq p1, v0, :cond_58

    const v0, 0x21400815

    if-ne p1, v0, :cond_39

    goto :goto_58

    :cond_39
    const v0, 0x26400820

    if-ne p1, v0, :cond_5f

    const/4 p1, 0x1

    if-ne p2, p1, :cond_4b

    .line 62
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string p2, "\u5de6\u4fa7"

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Position(Ljava/lang/String;)V

    goto :goto_5f

    :cond_4b
    const/4 p1, 0x4

    if-ne p2, p1, :cond_5f

    .line 64
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const-string p2, "\u53f3\u4fa7"

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Position(Ljava/lang/String;)V

    goto :goto_5f

    .line 59
    :cond_58
    :goto_58
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->tsrActive()V

    :cond_5f
    :goto_5f
    return-void
.end method
