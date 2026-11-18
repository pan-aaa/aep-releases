.class Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$5;
.super Ljava/lang/Object;
.source "NetaControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->changed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V
    .registers 2

    .line 249
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 249
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshNetaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    :cond_15
    return-void
.end method
