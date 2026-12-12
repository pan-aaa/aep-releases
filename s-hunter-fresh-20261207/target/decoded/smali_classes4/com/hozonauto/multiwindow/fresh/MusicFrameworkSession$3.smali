.class Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;
.super Ljava/lang/Object;
.source "MusicFrameworkSession.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 42
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 44
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    .line 46
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$600(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 47
    :cond_1
    return-void
.end method
