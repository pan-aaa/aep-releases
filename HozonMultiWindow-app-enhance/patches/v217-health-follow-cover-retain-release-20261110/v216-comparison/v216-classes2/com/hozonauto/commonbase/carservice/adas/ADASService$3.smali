.class Lcom/hozonauto/commonbase/carservice/adas/ADASService$3;
.super Ljava/lang/Object;
.source "ADASService.java"

# interfaces
.implements Lics/com/runtime/ComProxySubscribedStateChangedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/carservice/adas/ADASService;->subscribe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$3;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(I)V
    .registers 4

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onStateChanged(), subscribe state changed to: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_10

    const-string v1, "SUBSCRIBE_PENDING"

    goto :goto_17

    :cond_10
    if-nez p1, :cond_15

    const-string v1, "SUBSCRIBED"

    goto :goto_17

    :cond_15
    const-string v1, "NOT_SUBSCRIBED"

    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zfADASService"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$3;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$300(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 137
    :try_start_2a
    iget-object v1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$3;->this$0:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->access$402(Lcom/hozonauto/commonbase/carservice/adas/ADASService;I)I

    .line 138
    monitor-exit v0

    return-void

    :catchall_31
    move-exception p1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_31

    throw p1
.end method
