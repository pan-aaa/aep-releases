.class Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2;
.super Ljava/lang/Object;
.source "FullScreenManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->addListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)V
    .registers 2

    .line 155
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 158
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v1, "com.hozonauto.panoramic.avm.AVM_STATUS"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAVMStatus--avmStatus\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SeatBeltFullScreenManager"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 161
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 162
    iput v2, v1, Landroid/os/Message;->what:I

    const-string v2, "avmOn"

    .line 163
    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 164
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
