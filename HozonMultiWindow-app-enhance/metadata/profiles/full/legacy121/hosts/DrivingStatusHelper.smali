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
    .locals 1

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
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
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

    if-nez v0, :cond_1

    .line 222
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public callBackAllIconsStates()V
    .locals 2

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
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/INavAlarmListener;

    .line 189
    invoke-interface {v1, p1, p2}, Lcom/hozonauto/adas/INavAlarmListener;->onDrivingStateChange(II)V

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    const-string p1, "Intelli_Helper"

    const-string p2, "callBackState mNavAlarmListenerList isEmpty"

    .line 185
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cancelNotify(I)V
    .locals 1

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
    .locals 1

    .line 244
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    return v0
.end method

.method public getCCSState()I
    .locals 1

    .line 252
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    return v0
.end method

.method public getNNPStatus()I
    .locals 1

    .line 240
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    return v0
.end method

.method public getPilotState()I
    .locals 1

    .line 248
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    return v0
.end method

.method public notifyCarLogoStatus()V
    .locals 0

    return-void
.end method

.method public notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/INavAlarmListener;

    .line 72
    invoke-interface {v1, p1}, Lcom/hozonauto/adas/INavAlarmListener;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    const-string p1, "Intelli_Helper"

    const-string v0, "callBackState mNavAlarmListenerList isEmpty"

    .line 68
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public operationDoubleIntValue(IIII)V
    .locals 2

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
    .locals 2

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
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 231
    iget-object v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mNavAlarmListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public updateAccState(I)V
    .locals 2

    const/16 v0, 1000
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->realState(II)V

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

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x2

    .line 97
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x1

    .line 91
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x0

    .line 88
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    :goto_0
    const/16 p1, 0x3e8

    .line 100
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurAccStatus:I

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 101
    invoke-virtual {p0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyCarLogoStatus()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public updateAdasFault(I)V
    .locals 2

    const/16 v0, 4002
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->realState(II)V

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
    .locals 2

    const/16 v0, 4000
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->realState(II)V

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

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    goto :goto_0

    .line 174
    :cond_1
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    goto :goto_0

    .line 171
    :cond_2
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 168
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    :goto_0
    const/16 p1, 0xfa0

    .line 180
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurCCStatus:I

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    return-void
.end method

.method public updateNnpSelfCalibration(I)V
    .locals 2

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
    .locals 2

    const/16 v0, 3000
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->realState(II)V

    const-string v0, "DrivingStatusHelper.updateNnpState.raw"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    const-string v0, "DrivingStatusHelper.updateNnpState.raw"
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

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

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x4

    .line 146
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x3

    .line 143
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x2

    .line 140
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_0

    :pswitch_3
    const/4 p1, 0x1

    .line 136
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    goto :goto_0

    :pswitch_4
    const/4 p1, 0x0

    .line 133
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    :goto_0
    const/16 p1, 0xbb8

    .line 149
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurNNPStatus:I

    const-string v1, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I
    const-string v1, "DrivingStatusHelper.updateNnpState.normalized"
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 150
    const/4 v1, 0
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfStateNotify(I)V

    invoke-virtual {p0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyCarLogoStatus()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public updatePilotState(I)V
    .locals 2

    const/16 v0, 2000
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->realState(II)V

    const-string v0, "DrivingStatusHelper.updatePilotState.raw"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    const-string v0, "DrivingStatusHelper.updatePilotState.raw"
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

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

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_4

    const/4 v1, 0x5

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_0

    .line 118
    :cond_1
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_0

    .line 115
    :cond_2
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_0

    .line 112
    :cond_3
    iput v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    .line 109
    iput p1, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    :goto_0
    const/16 p1, 0x7d0

    .line 124
    iget v0, p0, Lcom/hozonauto/adas/DrivingStatusHelper;->mCurPilotStatus:I

    const-string v1, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->observeState(Ljava/lang/String;I)V

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I
    const-string v1, "DrivingStatusHelper.updatePilotState.normalized"
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssState(Ljava/lang/String;I)V

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackState(II)V

    .line 125
    const/4 v1, 1
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfStateNotify(I)V

    invoke-virtual {p0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyCarLogoStatus()V

    return-void
.end method
