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
    .registers 3

    .line 467
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/utils/WeakHandler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 9

    .line 470
    invoke-super {p0, p1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->handleMessage(Landroid/os/Message;)V

    .line 472
    :try_start_3
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e7

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ne v0, v1, :cond_f2

    .line 473
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 474
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v1

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_2a

    .line 475
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_25

    move v6, v2

    goto :goto_26

    :cond_25
    move v6, v3

    :goto_26
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3e

    .line 477
    :cond_2a
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v6

    if-ne v6, v4, :cond_3a

    move v6, v3

    goto :goto_3b

    :cond_3a
    move v6, v2

    :goto_3b
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 479
    :goto_3e
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    if-ne v1, v5, :cond_57

    .line 480
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_52

    move v6, v2

    goto :goto_53

    :cond_52
    move v6, v3

    :goto_53
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_6b

    .line 482
    :cond_57
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v6

    if-ne v6, v4, :cond_67

    move v6, v3

    goto :goto_68

    :cond_67
    move v6, v2

    :goto_68
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 484
    :goto_6b
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v1

    if-ne v1, v5, :cond_84

    .line 485
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_7f

    move v6, v2

    goto :goto_80

    :cond_7f
    move v6, v3

    :goto_80
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_98

    .line 487
    :cond_84
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v6

    if-ne v6, v4, :cond_94

    move v6, v3

    goto :goto_95

    :cond_94
    move v6, v2

    :goto_95
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 489
    :goto_98
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v1

    if-ne v1, v5, :cond_b1

    .line 490
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    iget v6, p1, Landroid/os/Message;->arg1:I

    if-nez v6, :cond_ac

    move v6, v2

    goto :goto_ad

    :cond_ac
    move v6, v3

    :goto_ad
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c5

    .line 492
    :cond_b1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v6

    if-ne v6, v4, :cond_c1

    move v6, v3

    goto :goto_c2

    :cond_c1
    move v6, v2

    :goto_c2
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 494
    :goto_c5
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v1

    if-ne v1, v5, :cond_de

    .line 495
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_d8

    goto :goto_d9

    :cond_d8
    move v2, v3

    :goto_d9
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_1c2

    .line 497
    :cond_de
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v4, :cond_ed

    move v2, v3

    :cond_ed
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_1c2

    .line 499
    :cond_f2
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e6

    if-ne v0, v1, :cond_1c2

    .line 500
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 501
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v1

    if-eqz v1, :cond_11b

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v1

    if-nez v1, :cond_11b

    .line 502
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-nez v4, :cond_116

    move v4, v2

    goto :goto_117

    :cond_116
    move v4, v3

    :goto_117
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_126

    .line 504
    :cond_11b
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 506
    :goto_126
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v1

    if-eqz v1, :cond_145

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v1

    if-nez v1, :cond_145

    .line 507
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-nez v4, :cond_140

    move v4, v2

    goto :goto_141

    :cond_140
    move v4, v3

    :goto_141
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_150

    .line 509
    :cond_145
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 511
    :goto_150
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v1

    if-eqz v1, :cond_16f

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v1

    if-nez v1, :cond_16f

    .line 512
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-nez v4, :cond_16a

    move v4, v2

    goto :goto_16b

    :cond_16a
    move v4, v3

    :goto_16b
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_17a

    .line 514
    :cond_16f
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 516
    :goto_17a
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v1

    if-eqz v1, :cond_198

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v0

    if-nez v0, :cond_198

    .line 517
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_193

    goto :goto_194

    :cond_193
    move v2, v3

    :goto_194
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1c2

    .line 519
    :cond_198
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1a3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1a3} :catch_1a4

    goto :goto_1c2

    :catch_1a4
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

    :cond_1c2
    :goto_1c2
    return-void
.end method
