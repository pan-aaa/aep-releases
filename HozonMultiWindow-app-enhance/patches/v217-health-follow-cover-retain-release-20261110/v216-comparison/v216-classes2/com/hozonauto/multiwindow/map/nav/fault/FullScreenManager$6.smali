.class Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;
.super Landroid/content/BroadcastReceiver;
.source "FullScreenManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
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

    .line 224
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    if-nez p2, :cond_3

    return-void

    .line 228
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "hozon.intent.action.APA_STATUS"

    .line 229
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "SeatBeltFullScreenManager"

    if-eqz v0, :cond_67

    const-string p1, "from"

    .line 230
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "status"

    .line 231
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "APA_STATUS--onReceive--from:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "apa"

    .line 233
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_ae

    .line 234
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 235
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    .line 236
    iput v0, p1, Landroid/os/Message;->what:I

    const-string v0, "on"

    .line 237
    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 238
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p2}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_ae

    :cond_67
    const-string v0, "avm.intent.action.AVM_FLOAT_COVER_LEFT"

    .line 240
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_ae

    const/4 p1, -0x1

    const-string v0, "positionY"

    .line 241
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AVM_FLOAT_COVER_LEFT--onReceive--positionY:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 244
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 245
    iput v1, v0, Landroid/os/Message;->what:I

    if-eq p2, p1, :cond_9e

    const/4 p1, 0x1

    goto :goto_9f

    :cond_9e
    const/4 p1, 0x0

    .line 246
    :goto_9f
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 247
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;->this$0:Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_ae
    :goto_ae
    return-void
.end method
