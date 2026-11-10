.class Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;
.super Landroid/content/BroadcastReceiver;
.source "MediaStatusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 2

    .line 204
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0()V
    .registers 2

    .line 269
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaInfoChanged(I)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11

    if-nez p2, :cond_4

    const/4 p1, 0x0

    goto :goto_8

    .line 207
    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 208
    :goto_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mBtReceiver action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_13a

    .line 209
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_28

    goto/16 :goto_13a

    .line 213
    :cond_28
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result v0

    .line 215
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x5b36f014

    const/4 v4, -0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eq v2, v3, :cond_5a

    const v3, 0x264968e

    if-eq v2, v3, :cond_50

    const v3, 0x42f3be3f

    if-eq v2, v3, :cond_46

    goto :goto_64

    :cond_46
    const-string v2, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    move p1, v7

    goto :goto_65

    :cond_50
    const-string v2, "android.bluetooth.a2dp-sink.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    move p1, v5

    goto :goto_65

    :cond_5a
    const-string v2, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    move p1, v6

    goto :goto_65

    :cond_64
    :goto_64
    move p1, v4

    :goto_65
    if-eqz p1, :cond_fd

    const-string v2, ", device="

    const-string v3, "android.bluetooth.device.extra.DEVICE"

    if-eq p1, v7, :cond_b2

    if-eq p1, v5, :cond_71

    goto/16 :goto_12d

    .line 250
    :cond_71
    invoke-virtual {p2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    const-string v3, "android.bluetooth.profile.extra.STATE"

    .line 251
    invoke-virtual {p2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 252
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mBtReceiver a2dpState="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p2, v5, :cond_a0

    .line 254
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto/16 :goto_12d

    :cond_a0
    if-nez p2, :cond_12d

    .line 256
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-eqz p1, :cond_af

    .line 258
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->reset()V

    :cond_af
    move v0, v4

    goto/16 :goto_12d

    .line 232
    :cond_b2
    invoke-virtual {p2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    const-string v3, "android.bluetooth.adapter.extra.CONNECTION_STATE"

    .line 233
    invoke-virtual {p2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 234
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mBtReceiver connectState="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p2, v5, :cond_e0

    .line 236
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto :goto_12d

    :cond_e0
    if-ne p2, v7, :cond_e8

    .line 238
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v5}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    goto :goto_12d

    :cond_e8
    if-nez p2, :cond_12d

    .line 240
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v6}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    .line 241
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-eqz p1, :cond_12d

    .line 243
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->reset()V

    goto :goto_12d

    :cond_fd
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    .line 218
    invoke-virtual {p2, p1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 219
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mBtReceiver extraState="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p2, 0xa

    if-ne p1, p2, :cond_12d

    .line 222
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v6}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I

    .line 223
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-eqz p1, :cond_12d

    .line 225
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->reset()V

    .line 268
    :cond_12d
    :goto_12d
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I

    move-result p1

    if-eq p1, v0, :cond_13a

    .line 269
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$1$xoz5oHhg7zUFoa24YhFLeowxnck;

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    :cond_13a
    :goto_13a
    return-void
.end method
