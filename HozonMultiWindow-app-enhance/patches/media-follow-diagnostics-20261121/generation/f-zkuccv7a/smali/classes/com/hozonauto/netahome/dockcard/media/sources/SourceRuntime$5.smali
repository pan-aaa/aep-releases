.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;
.super Ljava/lang/Object;
.source "SourceRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final synthetic val$command:I

.field final synthetic val$id:I

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1038
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$id:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$command:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1039
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$id:I

    if-ne v0, v1, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1400()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 1040
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1400()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$command:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;->val$position:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJ)Z

    .line 1041
    :cond_2a
    return-void
.end method
