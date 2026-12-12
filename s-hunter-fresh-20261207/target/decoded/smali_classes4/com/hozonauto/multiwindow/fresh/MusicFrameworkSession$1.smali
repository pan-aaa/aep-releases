.class Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;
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

    .line 31
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$100(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$200(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    :cond_0
    return-void
.end method
