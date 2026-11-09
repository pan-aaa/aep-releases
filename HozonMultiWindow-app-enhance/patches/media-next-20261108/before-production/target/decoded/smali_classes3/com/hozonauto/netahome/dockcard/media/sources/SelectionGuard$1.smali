.class Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;
.super Ljava/lang/Object;
.source "SelectionGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final synthetic val$event:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;->val$event:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 46
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->access$100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_1f

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;->val$event:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 48
    :cond_1f
    return-void
.end method
