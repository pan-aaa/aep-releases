.class final Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;
.super Ljava/lang/Object;
.source "OemCoverGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Ticket"
.end annotation


# instance fields
.field pendingNewSong:Z

.field final replacesPending:Z

.field final source:I

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final target:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;",
            ">;"
        }
    .end annotation
.end field

.field track:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;

.field work:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Work;


# direct methods
.method constructor <init>(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;ZLcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;Z)V
    .registers 7

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->source:I

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->target:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 131
    iput-boolean p4, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->replacesPending:Z

    .line 132
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->track:Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$TrackIdentity;

    iput-boolean p6, p0, Lcom/hozonauto/netahome/dockcard/media/OemCoverGuard$Ticket;->pendingNewSong:Z

    .line 133
    return-void
.end method
