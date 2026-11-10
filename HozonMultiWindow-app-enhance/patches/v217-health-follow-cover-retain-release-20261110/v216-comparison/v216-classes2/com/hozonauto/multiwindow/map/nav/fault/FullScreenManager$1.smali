.class Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;
.super Landroid/os/Handler;
.source "FullScreenManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Landroid/os/Looper;)V
    .registers 3

    .line 93
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 11
    .param p1    # Landroid/os/Message;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "SeatBeltFullScreenManager"

    .line 96
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 98
    :try_start_5
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_7} :catch_2aa

    const-string v2, " isFloatCoverLeftShow:"

    const-string v3, " isFullScreen:"

    const-string v4, " isAPAShow:"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v1, v6, :cond_d5

    .line 99
    :try_start_11
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$102(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 100
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage--isAVMShow\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-eqz p1, :cond_9f

    .line 102
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$500(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->updateSeatBeltState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 103
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isNotFastened()Z

    move-result p1

    if-eqz p1, :cond_266

    .line 104
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 105
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$800(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_266

    .line 108
    :cond_9f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-eqz p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    .line 109
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 110
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    goto/16 :goto_266

    .line 113
    :cond_d5
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_d7
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_d7} :catch_2aa

    const/4 v7, 0x2

    const-string v8, " isAVMShow:"

    if-ne v1, v7, :cond_1a0

    .line 114
    :try_start_dc
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$202(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 115
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage--isAPAShow\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-eqz p1, :cond_16a

    .line 117
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$500(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->updateSeatBeltState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 118
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isNotFastened()Z

    move-result p1

    if-eqz p1, :cond_266

    .line 119
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 120
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$800(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_266

    .line 123
    :cond_16a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-eqz p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    .line 124
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 125
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    goto/16 :goto_266

    .line 128
    :cond_1a0
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_266

    .line 129
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$302(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 130
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage--isFloatCoverLeftShow\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-eqz p1, :cond_232

    .line 132
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$500(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->updateSeatBeltState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 133
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isNotFastened()Z

    move-result p1

    if-eqz p1, :cond_266

    .line 134
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 135
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$800(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_266

    .line 138
    :cond_232
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-eqz p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result p1

    if-nez p1, :cond_266

    .line 139
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z

    .line 140
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 144
    :cond_266
    :goto_266
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage----handler-----isAVMShow\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v1, Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v2

    if-nez v2, :cond_2a3

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z

    move-result v2

    if-nez v2, :cond_2a3

    move v5, v6

    :cond_2a3
    invoke-direct {v1, v5}, Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;-><init>(Z)V

    invoke-virtual {p1, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_2a9
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_2a9} :catch_2aa

    goto :goto_2c3

    :catch_2aa
    move-exception p1

    .line 147
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage--exception--:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2c3
    return-void
.end method
