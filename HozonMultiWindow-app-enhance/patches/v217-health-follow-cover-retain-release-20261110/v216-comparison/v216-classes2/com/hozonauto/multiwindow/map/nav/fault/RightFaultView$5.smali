.class Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;
.super Ljava/util/TimerTask;
.source "RightFaultView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

.field final synthetic val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 3

    .line 538
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;->val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 541
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)I

    move-result v1

    if-nez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$302(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;I)I

    .line 542
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x3e7

    .line 543
    iput v1, v0, Landroid/os/Message;->what:I

    .line 544
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$300(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 545
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;->val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 546
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/commonbase/utils/WeakHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
