.class Lcom/hozonauto/adas/view/AdasView$3;
.super Ljava/lang/Object;
.source "AdasView.java"

# interfaces
.implements Lcom/hozonauto/adas/INavAlarmListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AdasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasView;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrivingStateChange(II)V
    .locals 3

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDrivingStateChange id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AdasView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_5

    const/16 v0, 0xbb8

    const/16 v1, 0x7d0

    if-eq p1, v1, :cond_1

    if-eq p1, v0, :cond_1

    const/16 v2, 0xfa0

    if-eq p1, v2, :cond_0

    const/16 v2, 0xfa2

    if-eq p1, v2, :cond_1

    const/16 v2, 0xfa3

    if-eq p1, v2, :cond_1

    goto :goto_0

    .line 244
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneCcs:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/adas/view/AdasCcsView;->onDrivingStateChange(II)V

    goto :goto_0

    :cond_1
    if-eq p1, v1, :cond_2

    if-ne p1, v0, :cond_3

    .line 257
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneAcc:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/adas/view/AdasAccView;->onDrivingStateChange(II)V

    :cond_3
    if-ne p1, v1, :cond_4

    if-nez p2, :cond_4

    .line 260
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasSpeed:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasSpeedView;->setSpeedHide()V

    .line 262
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneNnp:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/adas/view/AdasNnpView;->onDrivingStateChange(II)V

    goto :goto_0

    .line 247
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneAcc:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/adas/view/AdasAccView;->onDrivingStateChange(II)V

    if-nez p2, :cond_6

    .line 249
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasSpeed:Lcom/hozonauto/adas/view/AdasSpeedView;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/AdasSpeedView;->setSpeedHide()V

    :cond_6
    :goto_0
    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 210
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mNavAlarmListener onNavAlarmEvent alarmBean = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/adas/AlarmBean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AdasView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_5

    const/4 v1, 0x5

    if-eq v0, v1, :cond_4

    const/4 v1, 0x7

    if-eq v0, v1, :cond_3

    const/16 v1, 0x9

    if-eq v0, v1, :cond_2

    const/16 v1, 0xc

    if-eq v0, v1, :cond_1

    const/16 v1, 0xe

    if-eq v0, v1, :cond_6

    .line 234
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasAlarm:Lcom/hozonauto/adas/view/AlarmView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AlarmView;->showAlarmView(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    .line 227
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    .line 223
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$300(Lcom/hozonauto/adas/view/AdasView;)V

    .line 224
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->accDistance:Lcom/hozonauto/adas/view/AccDistanceCardView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AccDistanceCardView;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    .line 216
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneCcs:Lcom/hozonauto/adas/view/AdasCcsView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AdasCcsView;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    .line 213
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    .line 219
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView$3;->this$0:Lcom/hozonauto/adas/view/AdasView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasView;->access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneAcc:Lcom/hozonauto/adas/view/AdasAccView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_6
    :goto_0
    return-void
.end method
