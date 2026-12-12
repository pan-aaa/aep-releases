.class Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;
.super Landroid/media/browse/MediaBrowser$ConnectionCallback;
.source "MusicFrameworkSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->connect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-direct {p0}, Landroid/media/browse/MediaBrowser$ConnectionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/media/browse/MediaBrowser;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$900(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 76
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v1

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v2

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/media/browse/MediaBrowser;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/browse/MediaBrowser;->getServiceComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    const-string v1, "\u5a92\u4f53\u670d\u52a1\u8eab\u4efd\u4e0d\u7b26"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$700(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 79
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    new-instance v1, Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1100(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/media/browse/MediaBrowser;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/browse/MediaBrowser;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1200(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Landroid/media/session/MediaController;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    .line 81
    :goto_0
    return-void

    .line 74
    :cond_2
    :goto_1
    return-void
.end method

.method public onConnectionFailed()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$900(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    :cond_0
    return-void
.end method

.method public onConnectionSuspended()V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$900(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    const-string v1, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u4e2d\u65ad\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$700(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 85
    :cond_0
    return-void
.end method
