.class public Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;
.super Ljava/lang/Object;
.source "AdasTrackConfig.java"


# instance fields
.field private mAccId:Ljava/lang/String;

.field private mAccOverrideStartTime:J

.field private mAccTSRSpdLimitSetRequireTime:Ljava/lang/String;

.field private mAdasType:I

.field public mDowWarnLevel3Position:Ljava/lang/String;

.field private mDowWarnLevel3StartTime:J

.field private mNnpHandsOffWarningStartTime:J

.field private mNnpId:Ljava/lang/String;

.field private mNnpPushTime:J

.field private mPilotHandsOffWarningStartTime:Ljava/lang/String;

.field private mPilotId:Ljava/lang/String;

.field private mPilotOverrideStartTime:Ljava/lang/String;

.field private mPilotSuspendStartTime:Ljava/lang/String;

.field private mPilotTakeOverReqTime:Ljava/lang/String;

.field public mTsrSpeedWarnStartTime:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getAdasType(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAdasType:I

    return-void
.end method


# virtual methods
.method public getAccId()Ljava/lang/String;
    .registers 2

    .line 134
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAccId:Ljava/lang/String;

    return-object v0
.end method

.method public getAccOverrideDurationTime()J
    .registers 5

    .line 270
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAccOverrideStartTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public getAccTSRSpdLimitSetRequireTime()Ljava/lang/String;
    .registers 2

    .line 255
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAccTSRSpdLimitSetRequireTime:Ljava/lang/String;

    return-object v0
.end method

.method public getAdasCurrentTimeStamp()Ljava/lang/String;
    .registers 2

    const-string v0, "yyyy-MM-dd HH:mm:ss.SSS"

    .line 241
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getCurrentTimeStampFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdasType()I
    .registers 2

    .line 181
    iget v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAdasType:I

    return v0
.end method

.method public getDowWarn3Position()Ljava/lang/String;
    .registers 2

    .line 305
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mDowWarnLevel3Position:Ljava/lang/String;

    return-object v0
.end method

.method public getDowWarnLevel3DurationTime()J
    .registers 5

    .line 289
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mDowWarnLevel3StartTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public getNnpHandsOffWarningStartTime()J
    .registers 3

    .line 230
    iget-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mNnpHandsOffWarningStartTime:J

    return-wide v0
.end method

.method public getNnpId()Ljava/lang/String;
    .registers 2

    .line 172
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mNnpId:Ljava/lang/String;

    return-object v0
.end method

.method public getNnpPushTime()J
    .registers 3

    .line 317
    iget-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mNnpPushTime:J

    return-wide v0
.end method

.method public getPilotHandsOffWarningStartTime()Ljava/lang/String;
    .registers 2

    .line 225
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotHandsOffWarningStartTime:Ljava/lang/String;

    return-object v0
.end method

.method public getPilotId()Ljava/lang/String;
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotId:Ljava/lang/String;

    return-object v0
.end method

.method public getPilotOverrideStartTime()Ljava/lang/String;
    .registers 2

    .line 259
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotOverrideStartTime:Ljava/lang/String;

    return-object v0
.end method

.method public getPilotSuspendStartTime()Ljava/lang/String;
    .registers 2

    .line 190
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotSuspendStartTime:Ljava/lang/String;

    return-object v0
.end method

.method public getPilotTakeOverReqTime()Ljava/lang/String;
    .registers 2

    .line 237
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotTakeOverReqTime:Ljava/lang/String;

    return-object v0
.end method

.method public getStartAccId()Ljava/lang/String;
    .registers 2

    const-string v0, "yyyyMMdd HH:mm:ss"

    .line 124
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getCurrentTimeStampFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAccId:Ljava/lang/String;

    return-object v0
.end method

.method public getStartNnpId()Ljava/lang/String;
    .registers 2

    const-string v0, "yyyyMMdd HH:mm:ss"

    .line 162
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getCurrentTimeStampFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mNnpId:Ljava/lang/String;

    return-object v0
.end method

.method public getStartPilotId()Ljava/lang/String;
    .registers 2

    const-string v0, "yyyyMMdd HH:mm:ss"

    .line 143
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getCurrentTimeStampFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotId:Ljava/lang/String;

    return-object v0
.end method

.method public getTsrSpeedWarnDurationTime()J
    .registers 5

    .line 297
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mTsrSpeedWarnStartTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public initAccOverrideStartTime()V
    .registers 3

    .line 277
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAccOverrideStartTime:J

    return-void
.end method

.method public initAccTSRSpdLimitSetRequireTime()V
    .registers 2

    .line 248
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mAccTSRSpdLimitSetRequireTime:Ljava/lang/String;

    return-void
.end method

.method public initDowWarnLevel3StartTime()V
    .registers 3

    .line 293
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mDowWarnLevel3StartTime:J

    return-void
.end method

.method public initNnpHandsOffWarningStartTime()V
    .registers 3

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mNnpHandsOffWarningStartTime:J

    return-void
.end method

.method public initNnpPushTime()V
    .registers 3

    .line 313
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mNnpPushTime:J

    return-void
.end method

.method public initPilotHandsOffWarningStartTime()V
    .registers 2

    .line 204
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotHandsOffWarningStartTime:Ljava/lang/String;

    return-void
.end method

.method public initPilotOverrideStartTime()V
    .registers 2

    .line 263
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotOverrideStartTime:Ljava/lang/String;

    return-void
.end method

.method public initPilotSuspendStartTime()V
    .registers 2

    .line 197
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotSuspendStartTime:Ljava/lang/String;

    return-void
.end method

.method public initPilotTakeOverReqTime()V
    .registers 2

    .line 218
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getAdasCurrentTimeStamp()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mPilotTakeOverReqTime:Ljava/lang/String;

    return-void
.end method

.method public initTsrSpeedWarnStartTime()V
    .registers 3

    .line 301
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mTsrSpeedWarnStartTime:J

    return-void
.end method

.method public setDowWarnLevel3Position(Ljava/lang/String;)V
    .registers 2

    .line 309
    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->mDowWarnLevel3Position:Ljava/lang/String;

    return-void
.end method
