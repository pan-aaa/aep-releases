.class Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$4;
.super Ljava/lang/Object;
.source "NetaControls.java"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;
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

    .line 60
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveSessionsChanged(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 61
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Z

    move-result p1

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;I)V

    :cond_e
    return-void
.end method
