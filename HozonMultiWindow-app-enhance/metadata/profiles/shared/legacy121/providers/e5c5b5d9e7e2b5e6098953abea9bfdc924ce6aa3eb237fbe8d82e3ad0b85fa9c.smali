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

    .line 154
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 155
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-eq v0, v1, :cond_9

    return-void

    .line 156
    :cond_9
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300(Z)V

    return-void

    .line 157
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    if-eqz v0, :cond_b5

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    if-eqz v0, :cond_b5

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.hozonauto.systemui"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b5

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$name:Landroid/content/ComponentName;

    .line 158
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.hozonauto.systemui.service.SystemUILibService"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    goto/16 :goto_b5

    .line 160
    :cond_3a
    :try_start_3a
    const-string v0, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    invoke-interface {v1}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1400(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void

    .line 161
    :cond_4e
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    if-ne v0, v1, :cond_57

    return-void

    .line 162
    :cond_57
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_67

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 163
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 164
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->val$binder:Landroid/os/IBinder;

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    .line 165
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_85

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1600()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 166
    :cond_85
    const/16 v0, 0xbb8

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1702(I)I

    .line 167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1300(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 170
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;)V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    .line 178
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, v1, :cond_ad

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1600()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->readyReplay:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_ad
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_ad} :catch_ae

    .line 179
    :cond_ad
    goto :goto_b4

    :catch_ae
    move-exception v0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1400(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 180
    :goto_b4
    return-void

    .line 158
    :cond_b5
    :goto_b5
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1400(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    return-void
.end method
