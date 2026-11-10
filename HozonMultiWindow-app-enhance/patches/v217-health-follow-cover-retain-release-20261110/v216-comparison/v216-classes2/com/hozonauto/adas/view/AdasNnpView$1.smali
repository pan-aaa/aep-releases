.class Lcom/hozonauto/adas/view/AdasNnpView$1;
.super Lcom/hozonauto/commonbase/utils/NeOnClickListener;
.source "AdasNnpView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconClickEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasNnpView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasNnpView;)V
    .registers 2

    .line 209
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$1;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/utils/NeOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public singleClick(Landroid/view/View;)V
    .registers 8

    .line 212
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "nnpIconClickEvent singleClick mCurNnpStatus = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView$1;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AdasNnpView;->access$200(Lcom/hozonauto/adas/view/AdasNnpView;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Intelli_NnpView"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$1;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasNnpView;->access$200(Lcom/hozonauto/adas/view/AdasNnpView;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4c

    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$1;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasNnpView;->access$200(Lcom/hozonauto/adas/view/AdasNnpView;)I

    move-result p1

    const/4 v1, 0x4

    if-ne p1, v1, :cond_2f

    goto :goto_4c

    .line 217
    :cond_2f
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView$1;->this$0:Lcom/hozonauto/adas/view/AdasNnpView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasNnpView;->access$200(Lcom/hozonauto/adas/view/AdasNnpView;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_73

    .line 218
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->setNnpSwitchState(Z)V

    .line 219
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStateCancel(J)V

    goto :goto_73

    .line 214
    :cond_4c
    :goto_4c
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->setNnpSwitchState(Z)V

    .line 215
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object p1

    .line 216
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v1

    if-eqz p1, :cond_6e

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->getNnpPushTime()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getDurationTime(JJ)J

    move-result-wide v2

    goto :goto_70

    :cond_6e
    const-wide/16 v2, 0x0

    :goto_70
    invoke-virtual {v1, v0, v2, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpStatePush(ZJ)V

    :cond_73
    :goto_73
    return-void
.end method
