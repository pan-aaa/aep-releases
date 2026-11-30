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

    .line 124
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onExtrasChanged(Landroid/os/Bundle;)V
    .registers 3

    .line 135
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)V

    .line 136
    :cond_e
    return-void
.end method

.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$902(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez p1, :cond_19

    const/16 p1, 0xb

    goto :goto_1a

    :cond_19
    const/4 p1, 0x1

    :goto_1a
    const/16 v1, 0x19

    invoke-static {v0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 127
    :cond_24
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 13

    .line 129
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    .line 130
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v2

    .line 131
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    invoke-static/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v1

    if-eqz v0, :cond_19

    const/4 v4, 0x0

    goto :goto_1f

    :cond_19
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)I

    move-result v4

    :goto_1f
    const/4 v8, 0x0

    move-wide v9, v2

    move-object v3, v1

    move-object v1, v7

    move v7, v4

    move-wide v4, v9

    const/4 v2, 0x1

    move-object v6, p1

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    .line 132
    move-wide v2, v4

    if-eqz v0, :cond_52

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1502(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1602(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;J)J

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1702(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;I)I

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v6, :cond_48

    const/16 v0, 0xb

    :cond_48
    const/16 v1, 0x1a

    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 133
    :cond_52
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$1902(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const-string v1, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V

    return-void
.end method
