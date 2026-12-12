.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;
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
    name = "Work"
.end annotation


# instance fields
.field final action:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

.field final choice:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

.field final context:Landroid/content/Context;

.field final lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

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
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)V
    .locals 1

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->owner:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->action:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    .line 203
    iput-object p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->choice:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iput-object p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iput-wide p6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    .line 204
    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    .line 206
    move-object/from16 v1, p0

    .line 207
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->context:Landroid/content/Context;

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->action:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->choice:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v6, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    invoke-static/range {v3 .. v8}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$100(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 211
    move-object/from16 v16, v2

    goto :goto_0

    .line 208
    :catch_0
    move-exception v0

    .line 209
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-direct {v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;)V

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    const-string v2, "\u672c\u6b21\u8bfb\u53d6\u5931\u8d25\uff0c\u8bf7\u5237\u65b0\u91cd\u8bd5\u3002"

    iput-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 210
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v7, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v9, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    move-object/from16 v16, v0

    goto :goto_0

    .line 207
    :cond_0
    move-object/from16 v16, v2

    .line 212
    :goto_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;

    iget-object v12, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->owner:Ljava/lang/ref/WeakReference;

    iget-object v13, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v14, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    invoke-direct/range {v11 .. v16}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;-><init>(Ljava/lang/ref/WeakReference;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    invoke-virtual {v0, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 213
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->output_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v8, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;->operation:J

    const/4 v5, 0x0

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 214
    :cond_1
    return-void
.end method
