.class Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;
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

    .line 34
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 36
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)I

    move-result v4

    invoke-static {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 38
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$302(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;I)I

    .line 40
    :cond_0
    return-void
.end method
