.class Lcom/hozonauto/multiwindow/fresh/MusicFollow$1;
.super Landroid/media/session/MediaController$Callback;
.source "MusicFollow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicFollow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicFollow;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicFollow;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .locals 0

    .line 32
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFollow;)V

    return-void
.end method

.method public onSessionDestroyed()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFollow$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFollow;)V

    return-void
.end method
