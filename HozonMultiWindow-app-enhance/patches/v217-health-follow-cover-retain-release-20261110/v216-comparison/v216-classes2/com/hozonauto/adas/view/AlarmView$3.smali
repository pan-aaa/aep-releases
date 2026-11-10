.class Lcom/hozonauto/adas/view/AlarmView$3;
.super Lcom/hozonauto/commonbase/utils/NeOnClickListener;
.source "AlarmView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/view/AlarmView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AlarmView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AlarmView;)V
    .registers 2

    .line 308
    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$3;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/utils/NeOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public singleClick(Landroid/view/View;)V
    .registers 6

    .line 311
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$3;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 314
    :cond_9
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$3;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v0, 0x14

    const/4 v1, 0x1

    if-eq p1, v0, :cond_33

    const/16 v0, 0x15

    if-eq p1, v0, :cond_2b

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_33

    const/16 v0, 0x7e

    if-eq p1, v0, :cond_23

    goto :goto_46

    .line 316
    :cond_23
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->setTollStatMatchConfirmation(Z)V

    goto :goto_46

    .line 319
    :cond_2b
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->setSpeedLimitConfirmation(Z)V

    goto :goto_46

    .line 323
    :cond_33
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->setLaneChange(Z)V

    .line 325
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeCommandCancel(ZJ)V

    .line 328
    :goto_46
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$3;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$400(Lcom/hozonauto/adas/view/AlarmView;)V

    return-void
.end method
