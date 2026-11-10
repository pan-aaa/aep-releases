.class public Lcom/hozonauto/adas/DrivingStatusHelper;
.super Ljava/lang/Object;
.source "DrivingStatusHelper.java"


# instance fields
.field private mCurAccStatus:I

.field private mCurCCStatus:I

.field private mCurNNPStatus:I

.field private mCurPilotStatus:I

.field private mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/adas/INavAlarmListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    .line 59
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    .line 60
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    .line 61
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    .line 63
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method


# virtual methods
.method public addNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/16 v0, 0x3e8

    .line 218
    iget v1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/adas/INavAlarmListener;->onDrivingStateChange(II)V

    const/16 v0, 0x7d0

    .line 219
    iget v1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/adas/INavAlarmListener;->onDrivingStateChange(II)V

    const/16 v0, 0xfa0

    .line 220
    iget v1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/adas/INavAlarmListener;->onDrivingStateChange(II)V

    .line 221
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 222
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_25
    return-void
.end method

.method public callBackAllIconsStates()V
    .registers 3

    .line 278
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    const/16 v1, 0x3e8

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 279
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    const/16 v1, 0x7d0

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 280
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    const/16 v1, 0xbb8

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 281
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    const/16 v1, 0xfa0

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    return-void
.end method

.method public callBackState(II)V
    .registers 5

    .line 184
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_22

    .line 188
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/INavAlarmListener;

    .line 189
    invoke-interface {v1, p1, p2}, Lcom/hozonauto/adas/INavAlarmListener;->onDrivingStateChange(II)V

    goto :goto_11

    :cond_21
    return-void

    :cond_22
    :goto_22
    const-string p1, "Intelli_Helper"

    const-string p2, "callBackState mNavAlarmListenerList isEmpty"

    .line 185
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cancelNotify(I)V
    .registers 3

    .line 77
    new-instance v0, Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {v0}, Lcom/hozonauto/adas/AlarmBean;-><init>()V

    .line 78
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    .line 79
    invoke-virtual {p0, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method public getAccState()I
    .registers 2

    .line 244
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    return v0
.end method

.method public getCCSState()I
    .registers 2

    .line 252
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    return v0
.end method

.method public getNNPStatus()I
    .registers 2

    .line 240
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    return v0
.end method

.method public getPilotState()I
    .registers 2

    .line 248
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    return v0
.end method

.method public notifyCarLogoStatus()V
    .registers 1

    return-void
.end method

.method public notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 67
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_22

    .line 71
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/INavAlarmListener;

    .line 72
    invoke-interface {v1, p1}, Lcom/hozonauto/adas/INavAlarmListener;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_11

    :cond_21
    return-void

    :cond_22
    :goto_22
    const-string p1, "Intelli_Helper"

    const-string v0, "callBackState mNavAlarmListenerList isEmpty"

    .line 68
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public operationDoubleIntValue(IIII)V
    .registers 7

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "operationDoubleIntValue id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  , value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  ,  value1 = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  , type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    new-instance v0, Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {v0}, Lcom/hozonauto/adas/AlarmBean;-><init>()V

    .line 206
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    .line 207
    iput p2, v0, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    .line 208
    iput p3, v0, Lcom/hozonauto/adas/AlarmBean;->instructValue1:I

    .line 209
    iput p4, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    .line 210
    invoke-virtual {p0, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method public operationIntValue(III)V
    .registers 6

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "operationIntValue id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  , value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  , type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    new-instance v0, Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {v0}, Lcom/hozonauto/adas/AlarmBean;-><init>()V

    .line 197
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    .line 198
    iput p2, v0, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    .line 199
    iput p3, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    .line 200
    invoke-virtual {p0, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method public removeNavAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 230
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 231
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_10
    return-void
.end method

.method public updateAccState(I)V
    .registers 4

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateAccState state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_30

    goto :goto_25

    :pswitch_1a
    const/4 p1, 0x2

    .line 97
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    goto :goto_25

    :pswitch_1e
    const/4 p1, 0x1

    .line 91
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    goto :goto_25

    :pswitch_22
    const/4 p1, 0x0

    .line 88
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    :goto_25
    const/16 p1, 0x3e8

    .line 100
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 101
    invoke-virtual {p0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyCarLogoStatus()V

    return-void

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_22
        :pswitch_1e
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_22
        :pswitch_22
    .end packed-switch
.end method

.method public updateAdasFault(I)V
    .registers 4

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateAdasFault state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xfa2

    .line 274
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    return-void
.end method

.method public updateCcState(I)V
    .registers 4

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCcState state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2b

    const/4 v0, 0x1

    if-eq p1, v0, :cond_28

    const/4 v0, 0x2

    if-eq p1, v0, :cond_25

    const/4 v0, 0x3

    if-eq p1, v0, :cond_22

    goto :goto_2e

    .line 177
    :cond_22
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    goto :goto_2e

    .line 174
    :cond_25
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    goto :goto_2e

    .line 171
    :cond_28
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    goto :goto_2e

    :cond_2b
    const/4 p1, 0x0

    .line 168
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    :goto_2e
    const/16 p1, 0xfa0

    .line 180
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    return-void
.end method

.method public updateNnpSelfCalibration(I)V
    .registers 4

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateNnpSelfCalibration progress = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xfa3

    .line 161
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    return-void
.end method

.method public updateNnpState(I)V
    .registers 4

    const-string v0, "DrivingStatusHelper.updateNnpState.raw"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateNnpState state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_4a

    goto :goto_35

    :pswitch_22
    const/4 p1, 0x4

    .line 146
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_35

    :pswitch_26
    const/4 p1, 0x3

    .line 143
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_35

    :pswitch_2a
    const/4 p1, 0x2

    .line 140
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_35

    :pswitch_2e
    const/4 p1, 0x1

    .line 136
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_35

    :pswitch_32
    const/4 p1, 0x0

    .line 133
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    :goto_35
    const/16 p1, 0xbb8

    .line 149
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    const-string v1, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 150
    invoke-virtual {p0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyCarLogoStatus()V

    return-void

    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_32
        :pswitch_2e
        :pswitch_2a
        :pswitch_2a
        :pswitch_26
        :pswitch_22
        :pswitch_32
    .end packed-switch
.end method

.method public updatePilotState(I)V
    .registers 4

    const-string v0, "DrivingStatusHelper.updatePilotState.raw"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePilotState state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Helper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_3c

    const/4 v0, 0x1

    if-eq p1, v0, :cond_39

    const/4 v0, 0x2

    if-eq p1, v0, :cond_36

    const/4 v0, 0x3

    if-eq p1, v0, :cond_33

    const/4 v0, 0x4

    if-eq p1, v0, :cond_3c

    const/4 v1, 0x5

    if-eq p1, v1, :cond_30

    goto :goto_3f

    .line 121
    :cond_30
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_3f

    .line 118
    :cond_33
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_3f

    .line 115
    :cond_36
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_3f

    .line 112
    :cond_39
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_3f

    :cond_3c
    const/4 p1, 0x0

    .line 109
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    :goto_3f
    const/16 p1, 0x7d0

    .line 124
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    const-string v1, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 125
    invoke-virtual {p0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyCarLogoStatus()V

    return-void
.end method
