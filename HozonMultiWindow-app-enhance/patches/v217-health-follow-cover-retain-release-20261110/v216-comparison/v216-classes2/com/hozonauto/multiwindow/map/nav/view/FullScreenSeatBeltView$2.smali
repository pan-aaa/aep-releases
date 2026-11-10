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
    .registers 3

    .line 71
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 11

    .line 74
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 76
    :try_start_3
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_180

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

    if-ne v2, v5, :cond_39

    .line 79
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_29

    move v8, v4

    goto :goto_2a

    :cond_29
    move v8, v7

    :goto_2a
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 80
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_58

    .line 82
    :cond_39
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

    if-ne v8, v1, :cond_54

    move v8, v6

    goto :goto_55

    :cond_54
    move v8, v3

    :goto_55
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 85
    :goto_58
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v2

    if-ne v2, v5, :cond_7c

    .line 86
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_6c

    move v8, v4

    goto :goto_6d

    :cond_6c
    move v8, v7

    :goto_6d
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 87
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_9b

    .line 89
    :cond_7c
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

    if-ne v8, v1, :cond_97

    move v8, v6

    goto :goto_98

    :cond_97
    move v8, v3

    :goto_98
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 92
    :goto_9b
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v2

    if-ne v2, v5, :cond_bf

    .line 93
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_af

    move v8, v4

    goto :goto_b0

    :cond_af
    move v8, v7

    :goto_b0
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 94
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_de

    .line 96
    :cond_bf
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

    if-ne v8, v1, :cond_da

    move v8, v6

    goto :goto_db

    :cond_da
    move v8, v3

    :goto_db
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 99
    :goto_de
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v2

    if-ne v2, v5, :cond_102

    .line 100
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    iget v8, p1, Landroid/os/Message;->arg1:I

    if-nez v8, :cond_f2

    move v8, v4

    goto :goto_f3

    :cond_f2
    move v8, v7

    :goto_f3
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 101
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_121

    .line 103
    :cond_102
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

    if-ne v8, v1, :cond_11d

    move v8, v6

    goto :goto_11e

    :cond_11d
    move v8, v3

    :goto_11e
    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 106
    :goto_121
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v2

    if-ne v2, v5, :cond_144

    .line 107
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-nez p1, :cond_134

    goto :goto_135

    :cond_134
    move v4, v7

    :goto_135
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 108
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {p1, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_180

    .line 110
    :cond_144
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

    if-ne v0, v1, :cond_15e

    move v3, v6

    :cond_15e
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_161
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_161} :catch_162

    goto :goto_180

    :catch_162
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

    :cond_180
    :goto_180
    return-void
.end method
