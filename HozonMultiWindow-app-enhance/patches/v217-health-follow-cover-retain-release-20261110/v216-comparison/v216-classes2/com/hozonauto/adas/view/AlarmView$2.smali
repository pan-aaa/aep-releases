.class Lcom/hozonauto/adas/view/AlarmView$2;
.super Lcom/hozonauto/commonbase/utils/WeakHandler;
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

    .line 280
    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-direct {p0}, Lcom/hozonauto/commonbase/utils/WeakHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 283
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$300(Lcom/hozonauto/adas/view/AlarmView;)I

    move-result p1

    if-gtz p1, :cond_35

    .line 284
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$400(Lcom/hozonauto/adas/view/AlarmView;)V

    .line 286
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;

    move-result-object p1

    if-eqz p1, :cond_d0

    .line 287
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v0, 0x14

    if-eq p1, v0, :cond_27

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_27

    goto/16 :goto_d0

    .line 290
    :cond_27
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->nnpLaneChangeCommandCancel(ZJ)V

    goto/16 :goto_d0

    .line 295
    :cond_35
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 296
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$600(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {v1}, Lcom/hozonauto/adas/view/AlarmView;->access$310(Lcom/hozonauto/adas/view/AlarmView;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c4

    .line 298
    :cond_5e
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c4

    .line 299
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AlarmView;->access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 300
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {v0}, Lcom/hozonauto/adas/view/AlarmView;->access$600(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ( "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$310(Lcom/hozonauto/adas/view/AlarmView;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "s )"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    :cond_c4
    :goto_c4
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView$2;->this$0:Lcom/hozonauto/adas/view/AlarmView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->access$700(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/commonbase/utils/WeakHandler;

    move-result-object p1

    const/4 v0, 0x1

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Lcom/hozonauto/commonbase/utils/WeakHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_d0
    :goto_d0
    return-void
.end method
