.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Subscription"
.end annotation


# instance fields
.field final callback:Landroid/media/session/MediaController$Callback;

.field final controller:Landroid/media/session/MediaController;

.field destroyed:Z

.field final generation:J

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field final token:Landroid/media/session/MediaSession$Token;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;J)V
    .registers 5

    .line 476
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 478
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->callback:Landroid/media/session/MediaController$Callback;

    .line 476
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->token:Landroid/media/session/MediaSession$Token;

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->generation:J

    return-void
.end method


# virtual methods
.method valid()Z
    .registers 5

    .line 477
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->destroyed:Z

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    move-result-object v0

    if-ne v0, p0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->generation:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2a

    const/4 v0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    return v0
.end method
