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

    .line 51
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onExtrasChanged(Landroid/os/Bundle;)V
    .registers 3

    .line 59
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)V

    .line 60
    :cond_e
    return-void
.end method

.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 4

    .line 53
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$802(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez p1, :cond_19

    const/16 p1, 0xb

    goto :goto_1a

    :cond_19
    const/4 p1, 0x1

    :goto_1a
    const/16 v1, 0x19

    invoke-static {v0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 54
    :cond_24
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 4

    .line 56
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1102(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez p1, :cond_19

    const/16 p1, 0xb

    goto :goto_1a

    :cond_19
    const/4 p1, 0x1

    :goto_1a
    const/16 v1, 0x1a

    invoke-static {v0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 57
    :cond_24
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 3

    .line 61
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1302(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void
.end method
