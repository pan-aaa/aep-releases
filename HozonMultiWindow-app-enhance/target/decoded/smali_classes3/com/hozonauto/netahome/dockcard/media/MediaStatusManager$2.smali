.class Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;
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

    .line 327
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 330
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    const-string p1, "MediaStatusManager"

    const-string v0, "mAudioServiceConnection onServiceConnected"

    .line 331
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    :try_start_0
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2}, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1402(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/IAudioSourceInfoInterface;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    .line 334
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    move-result-object v0


    # D1_BEGIN register_attempt
    :d1_register_attempt_start
    .catch Landroid/os/RemoteException; {:try_start_0 .. :d1_register_attempt_start} :catch_0
    const/4 v1, 0x1
    invoke-static {p0, p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :d1_register_attempt_end
    .catch Ljava/lang/Throwable; {:d1_register_attempt_start .. :d1_register_attempt_end} :d1_register_attempt_catch
    .catch Landroid/os/RemoteException; {:d1_register_attempt_start .. :d1_register_attempt_end} :catch_0
    goto :d1_register_attempt_done
    :d1_register_attempt_catch
    move-exception v1
    :d1_register_attempt_done
    # D1_END register_attempt
    invoke-interface {p1, v0}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_registerAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V

    # D1_BEGIN register_success
    :d1_register_success_start
    .catch Landroid/os/RemoteException; {:d1_register_attempt_end .. :d1_register_success_start} :catch_0
    const/4 v1, 0x2
    invoke-static {p0, p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :d1_register_success_end
    .catch Ljava/lang/Throwable; {:d1_register_success_start .. :d1_register_success_end} :d1_register_success_catch
    .catch Landroid/os/RemoteException; {:d1_register_success_start .. :d1_register_success_end} :catch_0
    goto :d1_register_success_done
    :d1_register_success_catch
    move-exception v1
    :d1_register_success_done
    # D1_END register_success

    .line 335
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p2}, Lof/mediaserver/hz/MediaServicelInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/MediaServicelInterface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/MediaServicelInterface;)Lof/mediaserver/hz/MediaServicelInterface;
    :try_end_0

    .catch Landroid/os/RemoteException; {:d1_register_success_end .. :try_end_0} :catch_0
    goto :goto_0

    :catch_0
    move-exception p1

    .line 337
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    # D1_BEGIN register_failure
    :d1_register_failure_start
    const/4 v0, 0x0
    const/4 v1, 0x4
    invoke-static {p0, v0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :d1_register_failure_end
    .catch Ljava/lang/Throwable; {:d1_register_failure_start .. :d1_register_failure_end} :d1_register_failure_catch
    goto :d1_register_failure_done
    :d1_register_failure_catch
    move-exception v1
    :d1_register_failure_done
    # D1_END register_failure

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    # D1_BEGIN register_disconnect
    :d1_register_disconnect_start
    const/4 v0, 0x0
    const/4 v1, 0x3
    invoke-static {p0, v0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :d1_register_disconnect_end
    .catch Ljava/lang/Throwable; {:d1_register_disconnect_start .. :d1_register_disconnect_end} :d1_register_disconnect_catch
    goto :d1_register_disconnect_done
    :d1_register_disconnect_catch
    move-exception v1
    :d1_register_disconnect_done
    # D1_END register_disconnect

    .line 343
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    const-string p1, "MediaStatusManager"

    const-string v1, "mAudioServiceConnection onServiceDisconnected:"

    .line 344
    invoke-static {p1, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1402(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/IAudioSourceInfoInterface;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    .line 346
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/MediaServicelInterface;)Lof/mediaserver/hz/MediaServicelInterface;

    .line 347
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    return-void
.end method
