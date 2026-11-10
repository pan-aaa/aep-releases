.class Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;
.super Ljava/util/TimerTask;
.source "FullScreenSeatBeltView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

.field final synthetic val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 3

    .line 185
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;->val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 188
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_b

    move v1, v2

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$102(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;I)I

    .line 189
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 190
    iput v2, v0, Landroid/os/Message;->what:I

    .line 191
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 192
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;->val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 193
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
