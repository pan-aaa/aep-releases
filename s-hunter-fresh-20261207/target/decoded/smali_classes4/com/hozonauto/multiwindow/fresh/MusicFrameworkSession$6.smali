.class Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;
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

    .line 215
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 217
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1300(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1400(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->access$1302(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    .line 219
    return-void
.end method
