.class Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;
.super Landroid/media/session/MediaController$Callback;
.source "BrowserSession.java"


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

    .line 28
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 3

    .line 29
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$402(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v0, "\u5df2\u8fde\u63a5"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 3

    .line 30
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$602(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v0, "\u5df2\u8fde\u63a5"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 3

    .line 31
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void
.end method
