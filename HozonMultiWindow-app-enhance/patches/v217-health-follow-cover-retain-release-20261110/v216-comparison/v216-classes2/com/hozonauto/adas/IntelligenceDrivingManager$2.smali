.class Lcom/hozonauto/adas/IntelligenceDrivingManager$2;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected()V
    .registers 3

    .line 162
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->getNavInfoServiceManager()Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$202(Lcom/hozonauto/adas/IntelligenceDrivingManager;Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    .line 163
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$200(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 164
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$200(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$300(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->addListener(Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;)V

    :cond_24
    return-void
.end method

.method public onServiceDisconnected()V
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$200(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 171
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$200(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$300(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->removeListener(Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;)V

    :cond_17
    return-void
.end method
