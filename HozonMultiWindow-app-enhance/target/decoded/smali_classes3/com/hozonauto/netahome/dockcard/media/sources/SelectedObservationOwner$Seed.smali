.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Seed"
.end annotation


# instance fields
.field final controller:Landroid/media/session/MediaController;

.field final explicitPublic:Z

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;IJZ)V
    .registers 7

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->uid:I

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->updated:J

    iput-boolean p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    .line 72
    return-void
.end method
