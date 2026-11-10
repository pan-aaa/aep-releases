.class Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;
.super Ljava/util/TimerTask;
.source "SmallFaultCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

.field final synthetic val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 3

    .line 425
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;->val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 428
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$500(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)I

    move-result v1

    if-nez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$502(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;I)I

    .line 429
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x3e6

    .line 430
    iput v1, v0, Landroid/os/Message;->what:I

    .line 431
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$500(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 432
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;->val$carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 433
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/commonbase/utils/WeakHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
