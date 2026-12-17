.class Lcom/hozonauto/multiwindow/fresh/MusicCardPanel$5;
.super Ljava/lang/Object;
.source "MusicCardPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->oemSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    .line 327
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manualOem()V

    .line 328
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->access$800()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    .line 329
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->dispose()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 332
    :catch_0
    move-exception v0

    .line 333
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v5, -0x1

    const-wide/16 v7, -0x1

    const/4 v4, 0x0

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_1

    .line 330
    :catch_1
    move-exception v0

    .line 331
    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v13, -0x1

    const-wide/16 v15, -0x1

    const/4 v12, 0x0

    invoke-static/range {v9 .. v16}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 334
    :cond_0
    :goto_0
    nop

    .line 335
    :goto_1
    return-void
.end method
