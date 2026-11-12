.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Proof"
.end annotation


# instance fields
.field final card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field final controller:Landroid/media/session/MediaController;

.field final desktopEpoch:J

.field final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field final explicitPublic:Z

.field final installed:J

.field final issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field final membership:J

.field final observation:J

.field final origin:I

.field final selection:J

.field final token:Landroid/media/session/MediaSession$Token;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Landroid/media/session/MediaController;)V
    .registers 4

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    .line 61
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->desktopEpoch:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->selection:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    .line 62
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->membership:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->origin:I

    .line 63
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    .line 64
    return-void
.end method
