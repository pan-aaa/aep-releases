.class Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;
.super Landroid/media/session/MediaController$Callback;
.source "PlaybackSourceFollower.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;)V
    .registers 2

    .line 289
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 4

    .line 291
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-ne p1, v0, :cond_23

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const-wide/16 v0, 0x96

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;J)V

    .line 292
    :cond_23
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 4

    .line 294
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eq v0, v1, :cond_1b

    goto :goto_4a

    .line 295
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->destroyed:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 296
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 297
    :cond_40
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;J)V

    .line 298
    return-void

    .line 294
    :cond_4a
    :goto_4a
    return-void
.end method
