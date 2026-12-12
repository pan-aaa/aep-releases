.class Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;
.super Ljava/lang/Object;
.source "MediaStatusManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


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

    .line 375
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->disconnected(Ljava/lang/Object;)V

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MediaServer binder died. tname:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_45

    .line 381
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    move-result-object v0

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1900(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Landroid/os/IBinder$DeathRecipient;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 382
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$1402(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/IAudioSourceInfoInterface;)Lof/mediaserver/hz/IAudioSourceInfoInterface;

    .line 384
    :cond_45
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z

    .line 386
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    const-string v0, "MediaServer rebind Service"

    .line 387
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
