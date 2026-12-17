.class Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;
.super Ljava/lang/Object;
.source "MusicLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)I

    move-result v0

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicLyrics;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 120
    :cond_0
    return-void
.end method
