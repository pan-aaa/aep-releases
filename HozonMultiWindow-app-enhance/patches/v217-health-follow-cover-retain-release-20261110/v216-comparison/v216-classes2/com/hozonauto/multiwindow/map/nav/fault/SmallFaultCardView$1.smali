.class Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;
.super Lcom/hozonauto/commonbase/utils/WeakHandler;
.source "SmallFaultCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/os/Looper;)V
    .registers 3

    .line 345
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/utils/WeakHandler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 9

    .line 348
    invoke-super {p0, p1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->handleMessage(Landroid/os/Message;)V

    .line 350
    :try_start_3
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e7

    if-ne v0, v1, :cond_6e

    .line 351
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 352
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLf:Landroid/widget/ImageView;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;II)V

    .line 353
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRf:Landroid/widget/ImageView;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;II)V

    .line 354
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLb:Landroid/widget/ImageView;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;II)V

    .line 355
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatMb:Landroid/widget/ImageView;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;II)V

    .line 356
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRb:Landroid/widget/ImageView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    invoke-static {v1, v2, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;II)V

    goto/16 :goto_f6

    .line 357
    :cond_6e
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e6

    if-ne v0, v1, :cond_f6

    .line 358
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 359
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_92

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v3

    if-nez v3, :cond_92

    move v3, v4

    goto :goto_93

    :cond_92
    move v3, v5

    :goto_93
    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v2, v3, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;ZI)V

    .line 360
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v3

    if-eqz v3, :cond_b0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v3

    if-nez v3, :cond_b0

    move v3, v4

    goto :goto_b1

    :cond_b0
    move v3, v5

    :goto_b1
    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v2, v3, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;ZI)V

    .line 361
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v3

    if-eqz v3, :cond_ce

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v3

    if-nez v3, :cond_ce

    move v3, v4

    goto :goto_cf

    :cond_ce
    move v3, v5

    :goto_cf
    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v2, v3, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;ZI)V

    .line 362
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v3

    if-eqz v3, :cond_eb

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v0

    if-nez v0, :cond_eb

    goto :goto_ec

    :cond_eb
    move v4, v5

    :goto_ec
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v2, v4, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;ZI)V
    :try_end_f1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_f1} :catch_f2

    goto :goto_f6

    :catch_f2
    move-exception p1

    .line 365
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_f6
    :goto_f6
    return-void
.end method
