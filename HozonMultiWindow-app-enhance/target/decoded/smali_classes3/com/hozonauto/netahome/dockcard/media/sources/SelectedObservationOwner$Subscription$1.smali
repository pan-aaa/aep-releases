.class Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;
.super Landroid/media/session/MediaController$Callback;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;)V
    .registers 2

    .line 478
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 4

    .line 479
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->valid()Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const-wide/16 v0, 0x96

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;J)V

    :cond_11
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 4

    .line 480
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->valid()Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const-wide/16 v0, 0x96

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;J)V

    :cond_11
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 4

    .line 482
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->valid()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 483
    :cond_9
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->destroyed:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const/16 v1, 0x2c

    const/16 v2, 0x9

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;II)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    .line 484
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$308(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1508(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;J)V

    .line 485
    return-void
.end method
