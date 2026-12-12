.class Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work$1;
.super Ljava/lang/Object;
.source "OemCoverGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;)V
    .registers 2

    .line 153
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;->access$000(Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;)V

    return-void
.end method
