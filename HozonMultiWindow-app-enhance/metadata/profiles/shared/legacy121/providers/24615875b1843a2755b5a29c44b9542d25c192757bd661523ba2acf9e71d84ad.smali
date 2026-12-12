.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

.field final synthetic val$binder:Landroid/os/IBinder;

.field final synthetic val$name:Landroid/content/ComponentName;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Landroid/os/IBinder;Landroid/content/ComponentName;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 292
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 293
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eq v0, v1, :cond_9

    .line 294
    return-void

    .line 296
    :cond_9
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1600()Z

    move-result v0

    const-string v1, "sr_conn"

    if-nez v0, :cond_21

    .line 297
    :try_start_11
    const-string v0, "callback_rejected_gate"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v2

    invoke-static {v1, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$200(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_1b

    goto :goto_1c

    :catchall_1b
    move-exception v0

    .line 298
    :goto_1c
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$700(Z)V

    .line 299
    return-void

    .line 301
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    const-string v2, "callback_rejected"

    if-eqz v0, :cond_e7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    if-eqz v0, :cond_e7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.hozonauto.systemui"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    .line 302
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.hozonauto.systemui.service.SystemUILibService"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    goto/16 :goto_e7

    .line 308
    :cond_49
    :try_start_49
    const-string v0, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    invoke-interface {v3}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_55} :catch_d3

    if-nez v0, :cond_68

    .line 309
    :try_start_57
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v0

    const-string v3, "descriptor"

    invoke-static {v1, v2, v0, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2000(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_60
    .catchall {:try_start_57 .. :try_end_60} :catchall_61

    goto :goto_62

    :catchall_61
    move-exception v0

    .line 310
    :goto_62
    :try_start_62
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1800(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 311
    return-void

    .line 313
    :cond_68
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    if-ne v0, v2, :cond_71

    return-void

    .line 314
    :cond_71
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v2, 0x0

    if-eqz v0, :cond_81

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-interface {v0, v3, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 315
    :cond_81
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-interface {v0, v3, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 316
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    iput-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    .line 317
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_9f

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2100()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 318
    :cond_9f
    const/16 v0, 0xbb8

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2202(I)I
    :try_end_a4
    .catch Landroid/os/RemoteException; {:try_start_62 .. :try_end_a4} :catch_d3

    .line 319
    :try_start_a4
    const-string v0, "callback_connected_validated"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v2

    invoke-static {v1, v0, v2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$200(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_ad
    .catchall {:try_start_a4 .. :try_end_ad} :catchall_ae

    goto :goto_af

    :catchall_ae
    move-exception v0

    .line 320
    :goto_af
    :try_start_af
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1700(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 323
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    new-instance v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;)V

    iput-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    .line 331
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, v2, :cond_d2

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2100()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    const-wide/16 v3, 0xfa

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_d2
    .catch Landroid/os/RemoteException; {:try_start_af .. :try_end_d2} :catch_d3

    .line 335
    :cond_d2
    goto :goto_e6

    .line 332
    :catch_d3
    move-exception v0

    .line 333
    :try_start_d4
    const-string v0, "callback_remote_exception"

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v2

    const-string v3, "remote_exception"

    invoke-static {v1, v0, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2000(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_df
    .catchall {:try_start_d4 .. :try_end_df} :catchall_e0

    goto :goto_e1

    :catchall_e0
    move-exception v0

    .line 334
    :goto_e1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1800(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 336
    :goto_e6
    return-void

    .line 303
    :cond_e7
    :goto_e7
    :try_start_e7
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()I

    move-result v0

    const-string v3, "component_or_binder"

    invoke-static {v1, v2, v0, v3}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2000(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_f0
    .catchall {:try_start_e7 .. :try_end_f0} :catchall_f1

    goto :goto_f2

    :catchall_f1
    move-exception v0

    .line 304
    :goto_f2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1800(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 305
    return-void
.end method
