.class Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;
.super Ljava/lang/Object;
.source "MediaStatusManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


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
    .locals 0

    .line 351
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->disconnected(Ljava/lang/Object;)V

    .line 353
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$902(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    const-string p1, "MediaStatusManager"

    const-string v0, "mMediaServerConnection onServiceConnected"

    .line 354
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    :try_start_12
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    .line 357
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

    move-result-object p2

    invoke-interface {p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->registerMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V

    .line 358
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object p1

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1900(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Landroid/os/IBinder$DeathRecipient;

    move-result-object p2

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 360
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2000(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_43} :catch_44

    goto :goto_48

    :catch_44
    move-exception p1

    .line 362
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_48
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->disconnected(Ljava/lang/Object;)V

    .line 368
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$902(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    const-string p1, "MediaStatusManager"

    const-string v1, "mMediaServerConnection onServiceDisconnected"

    .line 369
    invoke-static {p1, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    .line 371
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    return-void
.end method
