.class public Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;
.super Ljava/lang/Object;
.source "DockCardCarInfoController.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LeftCardCarInfoListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;


# direct methods
.method public constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3

    const-string v0, "DockCardCarInfoControl"

    .line 71
    :try_start_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 86
    :pswitch_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireLowBatteryUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 92
    :pswitch_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireSensorFailureUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 89
    :pswitch_2
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireQuickLeakUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 80
    :pswitch_3
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireTempWarnUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 74
    :pswitch_4
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTirePresWarnUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 117
    :sswitch_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handlerLearnTst(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 95
    :sswitch_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleDoorStatusUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_0

    .line 98
    :sswitch_2
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleSeatStatusUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 77
    :sswitch_3
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTirePressureUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 83
    :sswitch_4
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireTempUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 114
    :sswitch_5
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handlerRunMode(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 107
    :sswitch_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7535\u6e90\u6a21\u5f0f\u7684\u4fe1\u53f7\uff1a\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleClearRuntime(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 111
    :sswitch_7
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handlerGearUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 104
    :sswitch_8
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleBackCoverUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 101
    :sswitch_9
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleFrontCoverUpdate(Landroid/car/hardware/CarPropertyValue;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent--error:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x21400551 -> :sswitch_9
        0x21400558 -> :sswitch_8
        0x2140062c -> :sswitch_7
        0x2140067e -> :sswitch_6
        0x21400f34 -> :sswitch_5
        0x21410580 -> :sswitch_4
        0x2161057f -> :sswitch_3
        0x25400642 -> :sswitch_2
        0x26400553 -> :sswitch_1
        0x2740190e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x2540057a
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onConnectSuccess()V
    .locals 2

    const-string v0, "DockCardCarInfoControl"

    const-string v1, "onConnectSuccess"

    .line 58
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->setCarPropertyManager(Landroid/car/hardware/property/CarPropertyManager;)V

    .line 62
    :try_start_0
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->carPropertyEnergyFlowOts2Listener()V
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 64
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onDisconnect()V
    .locals 0

    return-void
.end method

.method public onErrorEvent(II)V
    .locals 0

    return-void
.end method
