.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RestoredFence"
.end annotation


# instance fields
.field final audioEpoch:Ljava/lang/Object;

.field final ingressOrder:J

.field final lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field final proof:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

.field final route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 4

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->proof:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 44
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$100()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->audioEpoch:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$200()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->ingressOrder:J

    .line 45
    return-void
.end method
