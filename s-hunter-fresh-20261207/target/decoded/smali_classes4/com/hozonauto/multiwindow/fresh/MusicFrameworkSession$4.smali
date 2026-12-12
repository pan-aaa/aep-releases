.class Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;
.super Landroid/media/session/MediaController$Callback;
.source "MusicFrameworkSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;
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

    .line 49
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .locals 0

    .line 50
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    :cond_0
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .locals 0

    .line 51
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    :cond_0
    return-void
.end method

.method public onSessionDestroyed()V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    const-string v1, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$700(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    :cond_0
    return-void
.end method
