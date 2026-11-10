.class Lcom/hozonauto/multiwindow/App$1;
.super Ljava/lang/Object;
.source "App.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/App;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/App;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/App;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/hozonauto/multiwindow/App$1;->this$0:Lcom/hozonauto/multiwindow/App;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .registers 4

    .line 79
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x2140062c

    if-ne v0, v1, :cond_2a

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "carPropertyValue.getPropertyId() =="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SR_AppImpl"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->changeUnity()V

    :cond_2a
    return-void
.end method

.method public onConnectSuccess()V
    .registers 3

    const-string v0, "SR_AppImpl"

    const-string v1, "onConnectSuccess "

    .line 73
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lcom/hozonauto/multiwindow/App$1;->this$0:Lcom/hozonauto/multiwindow/App;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/App;->access$000(Lcom/hozonauto/multiwindow/App;)V

    return-void
.end method

.method public onDisconnect()V
    .registers 1

    return-void
.end method

.method public onErrorEvent(II)V
    .registers 3

    return-void
.end method
