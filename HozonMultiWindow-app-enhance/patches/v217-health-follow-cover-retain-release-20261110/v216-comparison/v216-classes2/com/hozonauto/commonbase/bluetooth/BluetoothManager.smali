.class public Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;
.super Ljava/lang/Object;
.source "BluetoothManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$A2dpListener;,
        Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;,
        Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$BluetoothMonitorReceiver;
    }
.end annotation


# instance fields
.field private final a2dpListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$A2dpListener;",
            ">;"
        }
    .end annotation
.end field

.field private final foundDeviceListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/bluetooth/BluetoothManager$FoundDeviceListener;",
            ">;"
        }
    .end annotation
.end field

.field private isA2dpConnected:Z

.field private isConnected:Z


# direct methods
.method static synthetic access$202(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z
    .registers 2

    .line 33
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->isConnected:Z

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->foundDeviceListenerList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$402(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;Z)Z
    .registers 2

    .line 33
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->isA2dpConnected:Z

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;)Ljava/util/List;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/commonbase/bluetooth/BluetoothManager;->a2dpListenerList:Ljava/util/List;

    return-object p0
.end method
