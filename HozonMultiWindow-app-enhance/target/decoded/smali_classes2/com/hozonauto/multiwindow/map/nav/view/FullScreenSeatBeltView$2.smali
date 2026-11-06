.class Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;
.super Landroid/os/Handler;
.source "FullScreenSeatBeltView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;Landroid/os/Looper;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 9

    .line 74
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 76
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 77
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 78
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v2

    const v3, 0x7f070193

    const/4 v4, 0x4

    const/4 v5, 0x2

    const v6, 0x7f070192

    const/4 v7, 0x0

    if-ne v2, v5, :cond_1

    .line 79
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_0

    move v8, v4

    goto :goto_0

    :cond_0
    move v8, v7

    :goto_0
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 80
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 82
    :cond_1
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 83
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v8

    if-ne v8, v1, :cond_2

    move v8, v6

    goto :goto_1

    :cond_2
    move v8, v3

    :goto_1
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 85
    :goto_2
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v2

    if-ne v2, v5, :cond_4

    .line 86
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_3

    move v8, v4

    goto :goto_3

    :cond_3
    move v8, v7

    :goto_3
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 87
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_5

    .line 89
    :cond_4
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 90
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v8

    if-ne v8, v1, :cond_5

    move v8, v6

    goto :goto_4

    :cond_5
    move v8, v3

    :goto_4
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 92
    :goto_5
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v2

    if-ne v2, v5, :cond_7

    .line 93
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_6

    move v8, v4

    goto :goto_6

    :cond_6
    move v8, v7

    :goto_6
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 94
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_8

    .line 96
    :cond_7
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 97
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v8

    if-ne v8, v1, :cond_8

    move v8, v6

    goto :goto_7

    :cond_8
    move v8, v3

    :goto_7
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 99
    :goto_8
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v2

    if-ne v2, v5, :cond_a

    .line 100
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_9

    move v8, v4

    goto :goto_9

    :cond_9
    move v8, v7

    :goto_9
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 101
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b

    .line 103
    :cond_a
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 104
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v8

    if-ne v8, v1, :cond_b

    move v8, v6

    goto :goto_a

    :cond_b
    move v8, v3

    :goto_a
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 106
    :goto_b
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v2

    if-ne v2, v5, :cond_d

    .line 107
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_c

    goto :goto_c

    :cond_c
    move v4, v7

    :goto_c
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 108
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {p1, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_d

    .line 110
    :cond_d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {p1, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 111
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v1, :cond_e

    move v3, v6

    :cond_e
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_d

    :catch_0
    move-exception p1

    .line 115
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage--> exception:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FullScreenSeatBeltView"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    :goto_d
    return-void
.end method
