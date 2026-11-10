.class final Lcom/hozonauto/adas/AdasToSysUIDispatcher$1;
.super Ljava/lang/Object;
.source "AdasToSysUIDispatcher.java"

# interfaces
.implements Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/AdasToSysUIDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectStatusChange(Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V
    .registers 4

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SystemUILibManager:connectStatus: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdasOuterDispatcher"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    sget-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->CONNECTED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    if-ne p1, v0, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    invoke-static {p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->access$002(Z)Z

    .line 31
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->access$100()Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 32
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->access$100()Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->access$000()Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;->onConnectCallback(Z)V

    :cond_31
    return-void
.end method
