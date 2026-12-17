.class Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;
.super Ljava/lang/Object;
.source "MusicPlayback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicPlayback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$100(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)V

    .line 53
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 54
    return-void
.end method
