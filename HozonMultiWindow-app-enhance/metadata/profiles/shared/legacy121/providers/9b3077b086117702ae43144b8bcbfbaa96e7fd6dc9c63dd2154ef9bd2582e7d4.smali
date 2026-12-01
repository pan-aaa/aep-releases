.class Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;
.super Ljava/lang/Object;
.source "BrowserSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_46

    .line 119
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/16 v1, 0x1c

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff1b\u7b49\u5f85\u7cfb\u7edf\u4f1a\u8bdd\u8d85\u65f6\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    goto :goto_46

    .line 120
    :cond_3f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u5a92\u4f53\u8fde\u63a5\u8d85\u65f6\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    .line 122
    :cond_46
    :goto_46
    return-void
.end method
