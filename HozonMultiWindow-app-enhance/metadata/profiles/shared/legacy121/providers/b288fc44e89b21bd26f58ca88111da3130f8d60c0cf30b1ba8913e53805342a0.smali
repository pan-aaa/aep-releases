.class Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;
.super Ljava/lang/Object;
.source "QqServiceBinding.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

.field final synthetic val$service:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;Landroid/os/IBinder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;->val$service:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 242
    :try_start_0
    const-string v0, "com.tencent.qqmusic.third.api.contract.IQQMusicApi"

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;->val$service:Landroid/os/IBinder;

    invoke-interface {v1}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_c} :catch_d

    .line 243
    goto :goto_11

    :catch_d
    move-exception v0

    goto :goto_10

    :catch_f
    move-exception v0

    :goto_10
    const/4 v0, 0x0

    .line 244
    :goto_11
    nop

    .line 245
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$1100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;

    invoke-direct {v2, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 248
    return-void
.end method
