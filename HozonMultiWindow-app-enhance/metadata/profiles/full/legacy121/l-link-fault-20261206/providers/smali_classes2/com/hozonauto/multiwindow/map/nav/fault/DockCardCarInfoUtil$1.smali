.class Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;
.super Landroid/os/Handler;
.source "DockCardCarInfoUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;Landroid/os/Looper;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;
    iget-object v0, v2, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;
    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->begin(Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Ljava/lang/Object;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;
    move-result-object v1

    :mw_handler_start
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->mwOriginalHandleMessage(Landroid/os/Message;)V
    :mw_handler_end
    .catchall {:mw_handler_start .. :mw_handler_end} :mw_handler_failed

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->end(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;)V
    return-void

    :mw_handler_failed
    move-exception v2
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->end(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;)V
    throw v2
.end method

.method private mwOriginalHandleMessage(Landroid/os/Message;)V
    .locals 6

    .line 79
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 80
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "DockCardCarInfoUtil"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 81
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "handleMessage-ignore\uff1a otherFault:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " isGearP:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$202(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;Z)Z

    .line 83
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$302(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;Z)Z

    .line 84
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 86
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result v0

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    const/4 v4, 0x4

    invoke-virtual {v5, v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mwPrepareFaultContext(ZI)V

    invoke-interface {p1, v0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    .line 87
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$500(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showSmallFaultCard(Z)V

    goto/16 :goto_0

    :cond_0
    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eq v0, v4, :cond_1

    if-ne v0, v3, :cond_3

    .line 90
    :cond_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 91
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    .line 92
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v4}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$600(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Landroid/os/Handler;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v3

    .line 93
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleMessage-dismiss\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has15:"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " has60:"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " showFaultCardDueToFrontSeatBelt:"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_3

    if-nez v3, :cond_3

    .line 94
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$700(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 97
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 98
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$400(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z

    move-result v0

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    const/4 v4, 0x0

    invoke-virtual {v5, v2, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mwPrepareFaultContext(ZI)V

    invoke-interface {p1, v2, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    nop

    :cond_3
    :goto_0
    return-void
.end method
