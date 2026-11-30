.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UiControlProof"
.end annotation


# instance fields
.field final argument:J

.field final command:I

.field private consumed:Z

.field final issued:J

.field final lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field final observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

.field final owner:Ljava/lang/Object;

.field final purpose:I

.field final route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field final sourceCallback:Ljava/lang/Object;

.field final sourceHelper:Ljava/lang/Object;

.field final sourceIndex:I

.field final sourceTarget:I

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final trackEpoch:J

.field final view:Landroid/view/View;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IILjava/lang/Object;)V
    .registers 7

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayProof()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 73
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->owner:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    const/4 p1, 0x2

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->command:I

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->argument:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->issued:J

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->trackEpoch:J

    .line 74
    const/16 p1, 0x8

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->purpose:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceIndex:I

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceTarget:I

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceCallback:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$300()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceHelper:Ljava/lang/Object;

    .line 75
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IILjava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V
    .registers 8

    .line 53
    invoke-direct/range {p0 .. p6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IILjava/lang/Object;)V

    return-void
.end method

.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IJ)V
    .registers 8

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayProof()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 67
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->owner:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->command:I

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->argument:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->issued:J

    .line 68
    const/4 p2, 0x5

    if-ne p4, p2, :cond_2d

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->currentDisplayTrackEpoch()J

    move-result-wide p1

    goto :goto_2f

    :cond_2d
    const-wide/16 p1, -0x1

    :goto_2f
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->trackEpoch:J

    .line 69
    const/4 p1, 0x0

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->purpose:I

    const/4 p2, -0x1

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceIndex:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceTarget:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceCallback:Ljava/lang/Object;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceHelper:Ljava/lang/Object;

    .line 70
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V
    .registers 8

    .line 53
    invoke-direct/range {p0 .. p6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IJ)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z
    .registers 1

    .line 53
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->consumed:Z

    return p0
.end method

.method static synthetic access$402(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Z)Z
    .registers 2

    .line 53
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->consumed:Z

    return p1
.end method
