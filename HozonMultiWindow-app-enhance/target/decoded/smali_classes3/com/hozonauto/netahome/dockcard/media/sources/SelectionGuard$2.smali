.class Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;
.super Ljava/lang/Object;
.source "SelectionGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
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

    .line 55
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;->val$event:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;->val$event:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 58
    :cond_13
    return-void
.end method
