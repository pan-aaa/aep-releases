.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Scan"
.end annotation


# instance fields
.field final controller:Landroid/media/session/MediaController;

.field final reason:I


# direct methods
.method constructor <init>(ILandroid/media/session/MediaController;)V
    .registers 3

    .line 360
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    return-void
.end method
