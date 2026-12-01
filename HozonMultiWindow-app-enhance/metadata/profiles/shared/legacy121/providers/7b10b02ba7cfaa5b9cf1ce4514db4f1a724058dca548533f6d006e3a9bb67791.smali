.class Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveSessionsChanged(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 60
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const-wide/16 v0, 0x96

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;J)V

    return-void
.end method
