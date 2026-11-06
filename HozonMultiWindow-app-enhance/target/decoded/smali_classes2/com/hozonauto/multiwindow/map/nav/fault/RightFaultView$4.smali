.class Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;
.super Lcom/hozonauto/commonbase/utils/WeakHandler;
.source "RightFaultView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Landroid/os/Looper;)V
    .locals 0

    .line 467
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/utils/WeakHandler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 470
    invoke-super {p0, p1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->handleMessage(Landroid/os/Message;)V

    .line 472
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e7

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne v0, v1, :cond_f

    .line 473
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 474
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v1

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_1

    .line 475
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_0

    move v6, v2

    goto :goto_0

    :cond_0
    move v6, v3

    :goto_0
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 477
    :cond_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v6

    if-ne v6, v4, :cond_2

    move v6, v3

    goto :goto_1

    :cond_2
    move v6, v2

    :goto_1
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 479
    :goto_2
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    if-ne v1, v5, :cond_4

    .line 480
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_3

    move v6, v2

    goto :goto_3

    :cond_3
    move v6, v3

    :goto_3
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_5

    .line 482
    :cond_4
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v6

    if-ne v6, v4, :cond_5

    move v6, v3

    goto :goto_4

    :cond_5
    move v6, v2

    :goto_4
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 484
    :goto_5
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v1

    if-ne v1, v5, :cond_7

    .line 485
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_6

    move v6, v2

    goto :goto_6

    :cond_6
    move v6, v3

    :goto_6
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_8

    .line 487
    :cond_7
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v6

    if-ne v6, v4, :cond_8

    move v6, v3

    goto :goto_7

    :cond_8
    move v6, v2

    :goto_7
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 489
    :goto_8
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v1

    if-ne v1, v5, :cond_a

    .line 490
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_9

    move v6, v2

    goto :goto_9

    :cond_9
    move v6, v3

    :goto_9
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_b

    .line 492
    :cond_a
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v6

    if-ne v6, v4, :cond_b

    move v6, v3

    goto :goto_a

    :cond_b
    move v6, v2

    :goto_a
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 494
    :goto_b
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v1

    if-ne v1, v5, :cond_d

    .line 495
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_c

    goto :goto_c

    :cond_c
    move v2, v3

    :goto_c
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_14

    .line 497
    :cond_d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v4, :cond_e

    move v2, v3

    :cond_e
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_14

    .line 499
    :cond_f
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e6

    if-ne v0, v1, :cond_18

    .line 500
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 501
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v1

    if-nez v1, :cond_11

    .line 502
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-nez v4, :cond_10

    move v4, v2

    goto :goto_d

    :cond_10
    move v4, v3

    :goto_d
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_e

    .line 504
    :cond_11
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 506
    :goto_e
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v1

    if-nez v1, :cond_13

    .line 507
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-nez v4, :cond_12

    move v4, v2

    goto :goto_f

    :cond_12
    move v4, v3

    :goto_f
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_10

    .line 509
    :cond_13
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 511
    :goto_10
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v1

    if-nez v1, :cond_15

    .line 512
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-nez v4, :cond_14

    move v4, v2

    goto :goto_11

    :cond_14
    move v4, v3

    :goto_11
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_12

    .line 514
    :cond_15
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 516
    :goto_12
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v0

    if-nez v0, :cond_17

    .line 517
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_16

    goto :goto_13

    :cond_16
    move v2, v3

    :goto_13
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_14

    .line 519
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_14

    :catch_0
    move-exception p1

    .line 523
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage--> exception:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RightFaultView"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    :goto_14
    return-void
.end method
