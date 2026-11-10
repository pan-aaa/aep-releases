.class public Lcom/hozonauto/sr/util/UnityBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UnityBroadcastReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 14
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string p2, "UNITY_DEBUG_SWITCH"

    .line 15
    iput-object p2, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 16
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p2

    const-string v0, "SR"

    invoke-virtual {p2, v0, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
