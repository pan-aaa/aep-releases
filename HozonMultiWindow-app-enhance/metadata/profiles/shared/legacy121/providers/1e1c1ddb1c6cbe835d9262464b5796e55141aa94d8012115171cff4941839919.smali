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

.field private connection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final controller:Landroid/media/session/MediaController;

.field final desktopEpoch:J

.field final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field final explicitPublic:Z

.field final installed:J

.field final issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field final membership:J

.field final observation:J

.field final origin:I

.field final scope:I

.field final selection:J

.field final token:Landroid/media/session/MediaSession$Token;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Landroid/media/session/MediaController;)V
    .registers 4

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    .line 76
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->desktopEpoch:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->selection:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    .line 77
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

    .line 78
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    .line 79
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z

    move-result p1

    if-eqz p1, :cond_51

    const/4 p1, 0x2

    goto :goto_58

    :cond_51
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-eqz p1, :cond_57

    const/4 p1, 0x1

    goto :goto_58

    :cond_57
    const/4 p1, 0x0

    :goto_58
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->scope:I

    .line 80
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 81
    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->connection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p1
.end method
