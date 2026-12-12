.class Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;
.super Ljava/lang/Object;
.source "MusicPlayback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->command(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

.field final synthetic val$attempt:J


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->val$attempt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 155
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->val$attempt:J

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 156
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;)I

    move-result v5

    invoke-static {v0, v2, v3, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 157
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$2;->this$0:Lcom/hozonauto/multiwindow/fresh/MusicPlayback;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback;->access$402(Lcom/hozonauto/multiwindow/fresh/MusicPlayback;I)I

    .line 159
    :cond_0
    return-void
.end method
