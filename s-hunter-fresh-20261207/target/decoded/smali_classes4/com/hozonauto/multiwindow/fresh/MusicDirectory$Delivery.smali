.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;
.super Ljava/lang/Object;
.source "MusicDirectory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Delivery"
.end annotation


# instance fields
.field final lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

.field final model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

.field final operation:J

.field final owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;",
            ">;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;",
            "J",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;",
            ")V"
        }
    .end annotation

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->owner:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iput-wide p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    iput-object p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    .line 208
    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 210
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 211
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$300(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v1, v2, :cond_1

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Landroid/app/AlertDialog;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$602(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$702(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    .line 215
    return-void

    .line 212
    :cond_1
    :goto_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->stale_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-void
.end method
