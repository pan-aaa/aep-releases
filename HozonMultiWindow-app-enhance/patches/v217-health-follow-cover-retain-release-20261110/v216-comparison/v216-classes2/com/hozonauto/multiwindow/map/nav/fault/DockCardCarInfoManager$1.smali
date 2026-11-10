.class Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;
.super Ljava/lang/Object;
.source "DockCardCarInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->create(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)V
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 37
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 38
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->access$000(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    .line 39
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->access$100(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_1a

    :cond_34
    return-void
.end method
