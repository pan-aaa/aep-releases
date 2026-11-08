.class Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;
.super Landroid/media/browse/MediaBrowser$ConnectionCallback;
.source "BrowserSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connect()V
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

    .line 42
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {p0}, Landroid/media/browse/MediaBrowser$ConnectionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .registers 4

    .line 44
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 46
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserComponent()Landroid/content/ComponentName;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/browse/MediaBrowser;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/browse/MediaBrowser;->getServiceComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u5a92\u4f53\u670d\u52a1\u8eab\u4efd\u4e0d\u7b26"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void

    .line 47
    :cond_2b
    new-instance v0, Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/browse/MediaBrowser;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/browse/MediaBrowser;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    .line 48
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u64ad\u653e\u4f1a\u8bdd\u5305\u540d\u4e0d\u7b26"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void

    .line 49
    :cond_5a
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$102(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/MediaController;)Landroid/media/session/MediaController;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController$Callback;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 50
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$402(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$602(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    .line 51
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u5df2\u8fde\u63a5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V
    :try_end_a8
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_a8} :catch_a9

    .line 52
    goto :goto_b1

    :catch_a9
    move-exception v0

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    .line 53
    :goto_b1
    return-void
.end method

.method public onConnectionFailed()V
    .registers 3

    .line 54
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u5a92\u4f53\u670d\u52a1\u62d2\u7edd\u8fde\u63a5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectionSuspended()V
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u4e2d\u65ad"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void
.end method
