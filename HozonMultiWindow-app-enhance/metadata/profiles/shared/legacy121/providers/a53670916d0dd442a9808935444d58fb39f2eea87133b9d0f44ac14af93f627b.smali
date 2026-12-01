.class Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;
.super Ljava/lang/Object;
.source "BrowserSession.java"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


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

    .line 140
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveSessionsChanged(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-nez v0, :cond_62

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_62

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$2000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_62

    .line 144
    :cond_1d
    :try_start_1d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$2100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object p1

    .line 145
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_3b

    .line 146
    if-eqz p1, :cond_3a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$2200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/MediaController;)V

    .line 147
    :cond_3a
    return-void

    .line 149
    :cond_3b
    if-eqz p1, :cond_51

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_58

    .line 150
    :cond_51
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9\u97f3\u6e90"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V
    :try_end_58
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_58} :catch_59

    .line 151
    :cond_58
    goto :goto_61

    :catch_59
    move-exception p1

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    .line 152
    :goto_61
    return-void

    .line 142
    :cond_62
    :goto_62
    return-void
.end method
