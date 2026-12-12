.class Lcom/hozonauto/multiwindow/fresh/Diagnostic$4$1;
.super Ljava/lang/Object;
.source "Diagnostic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;

.field final synthetic val$payload:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 389
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4$1;->this$0:Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4$1;->val$payload:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    .line 391
    move-object/from16 v1, p0

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "text/plain"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "android.intent.extra.SUBJECT"

    const-string v3, "SFeatureDiag s-hunter-route-a-r2.2-20261212"

    .line 392
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "android.intent.extra.TEXT"

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4$1;->val$payload:Ljava/lang/String;

    .line 393
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 394
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4$1;->this$0:Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;->val$context:Landroid/content/Context;

    const-string v3, "\u5bfc\u51fa\u8bca\u65ad"

    invoke-static {v0, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v3, 0x10000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 395
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->export_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4$1;->val$payload:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    goto :goto_0

    .line 396
    :catchall_0
    move-exception v0

    .line 397
    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->export_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v15, -0x1

    const-wide/16 v17, -0x1

    const/4 v14, 0x0

    invoke-static/range {v11 .. v18}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 399
    :goto_0
    return-void
.end method
