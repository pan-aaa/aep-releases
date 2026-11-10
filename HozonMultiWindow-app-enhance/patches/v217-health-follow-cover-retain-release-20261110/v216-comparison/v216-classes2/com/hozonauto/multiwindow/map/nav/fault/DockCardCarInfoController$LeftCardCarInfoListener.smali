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
    .registers 2

    .line 55
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .registers 5

    const-string v0, "DockCardCarInfoControl"

    .line 71
    :try_start_2
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v1

    sparse-switch v1, :sswitch_data_bc

    packed-switch v1, :pswitch_data_e6

    goto/16 :goto_ba

    .line 86
    :pswitch_e
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireLowBatteryUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 92
    :pswitch_17
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireSensorFailureUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 89
    :pswitch_20
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireQuickLeakUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 80
    :pswitch_29
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireTempWarnUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 74
    :pswitch_32
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTirePresWarnUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 117
    :sswitch_3b
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handlerLearnTst(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 95
    :sswitch_44
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleDoorStatusUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto/16 :goto_ba

    .line 98
    :sswitch_4d
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleSeatStatusUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_ba

    .line 77
    :sswitch_55
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTirePressureUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_ba

    .line 83
    :sswitch_5d
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleTireTempUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_ba

    .line 114
    :sswitch_65
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handlerRunMode(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_ba

    .line 107
    :sswitch_6d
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

    goto :goto_ba

    .line 111
    :sswitch_89
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handlerGearUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_ba

    .line 104
    :sswitch_91
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleBackCoverUpdate(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_ba

    .line 101
    :sswitch_99
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v1, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleFrontCoverUpdate(Landroid/car/hardware/CarPropertyValue;)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a0} :catch_a1

    goto :goto_ba

    :catch_a1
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

    :goto_ba
    return-void

    nop

    :sswitch_data_bc
    .sparse-switch
        0x21400551 -> :sswitch_99
        0x21400558 -> :sswitch_91
        0x2140062c -> :sswitch_89
        0x2140067e -> :sswitch_6d
        0x21400f34 -> :sswitch_65
        0x21410580 -> :sswitch_5d
        0x2161057f -> :sswitch_55
        0x25400642 -> :sswitch_4d
        0x26400553 -> :sswitch_44
        0x2740190e -> :sswitch_3b
    .end sparse-switch

    :pswitch_data_e6
    .packed-switch 0x2540057a
        :pswitch_32
        :pswitch_29
        :pswitch_20
        :pswitch_17
        :pswitch_e
    .end packed-switch
.end method

.method public onConnectSuccess()V
    .registers 3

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
    :try_start_16
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->carPropertyEnergyFlowOts2Listener()V
    :try_end_1d
    .catch Landroid/car/CarNotConnectedException; {:try_start_16 .. :try_end_1d} :catch_1e

    goto :goto_22

    :catch_1e
    move-exception v0

    .line 64
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :goto_22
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
