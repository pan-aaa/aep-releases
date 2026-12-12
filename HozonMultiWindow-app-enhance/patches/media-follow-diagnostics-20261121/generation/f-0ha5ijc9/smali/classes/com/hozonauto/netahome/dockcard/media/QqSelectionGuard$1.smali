.class Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$1;
.super Ljava/lang/Object;
.source "QqSelectionGuard.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invalidated()V
    .registers 4

    .line 61
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 62
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    const/4 v1, 0x6

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->access$000(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;IZ)V

    .line 63
    return-void
.end method
