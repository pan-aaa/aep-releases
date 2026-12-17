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

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->owner:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iput-wide p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    iput-object p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    .line 247
    return-void
.end method


# virtual methods
.method public run()V
    .locals 23

    .line 249
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->owner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 250
    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v2, v3, :cond_0

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 251
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$402(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    .line 252
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;J)V

    .line 253
    return-void

    .line 255
    :cond_0
    if-eqz v1, :cond_a

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v2, :cond_a

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$600(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    move-result-object v2

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    if-ne v2, v3, :cond_a

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Landroid/app/AlertDialog;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_7

    .line 259
    :cond_1
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$902(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z

    .line 260
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    invoke-static {v1, v3, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;J)V

    .line 261
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    if-eqz v3, :cond_2

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-boolean v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->added:Z

    if-eqz v3, :cond_2

    .line 262
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->access$1000()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v8, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v10, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 263
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1100(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    .line 264
    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery$1;

    invoke-direct {v2, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    invoke-virtual {v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->post(Ljava/lang/Runnable;)Z

    .line 267
    return-void

    .line 269
    :cond_2
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-static {v1, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1302(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    invoke-static {v1, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1400(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;)V

    .line 270
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    move-result-object v3

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    iput-wide v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->operation:J

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1500(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton$Rows;->invalidate()V

    .line 271
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    if-nez v1, :cond_3

    move v6, v2

    goto :goto_0

    :cond_3
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    move v6, v1

    :goto_0
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v9, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 272
    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_2

    :cond_5
    :goto_1
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_2
    move-object v12, v1

    .line 273
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    if-nez v1, :cond_6

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_3
    move-object v13, v1

    goto :goto_5

    :cond_6
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    if-eqz v1, :cond_7

    goto :goto_4

    :cond_7
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_3

    :cond_8
    :goto_4
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_3

    .line 274
    :goto_5
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    if-nez v1, :cond_9

    goto :goto_6

    :cond_9
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->model:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    :goto_6
    move v14, v2

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    .line 272
    move-wide v15, v1

    move-wide/from16 v17, v3

    invoke-static/range {v11 .. v18}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 275
    return-void

    .line 256
    :cond_a
    :goto_7
    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->stale_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v17, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    const/16 v18, 0x0

    move-wide/from16 v19, v1

    move-wide/from16 v21, v3

    invoke-static/range {v15 .. v22}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 257
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->lease:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;

    iget-wide v9, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-wide v11, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;->operation:J

    const/4 v8, 0x0

    invoke-static/range {v5 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-void
.end method
