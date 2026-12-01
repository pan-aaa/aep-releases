.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SeekGesture"
.end annotation


# instance fields
.field fromUser:Z

.field final lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field final owner:Ljava/lang/Object;

.field progress:I

.field final proof:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

.field final route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final started:J

.field final trackEpoch:J

.field final view:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/widget/SeekBar;)V
    .registers 6

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->started:J

    .line 119
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayProof()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->proof:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->owner:Ljava/lang/Object;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->view:Landroid/widget/SeekBar;

    .line 120
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->currentDisplayTrackEpoch()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->trackEpoch:J

    .line 121
    return-void
.end method


# virtual methods
.method current(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 9

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->started:J

    sub-long/2addr v0, v2

    .line 124
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_8d

    const-wide/16 v4, 0x7530

    cmp-long v0, v0, v4

    if-gtz v0, :cond_8d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->owner:Ljava/lang/Object;

    if-ne v0, p1, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->view:Landroid/widget/SeekBar;

    if-ne p1, p2, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$500()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    move-result-object p2

    if-ne p1, p2, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->proof:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 125
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayProof()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    move-result-object p2

    if-ne p1, p2, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object p2

    if-ne p1, p2, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->owner:Ljava/lang/Object;

    .line 126
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$600()Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->owner:Ljava/lang/Object;

    if-ne p1, p2, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->view:Landroid/widget/SeekBar;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_8d

    .line 127
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$700()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    move-result-object p1

    if-eqz p1, :cond_8d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$700()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->view:Landroid/widget/SeekBar;

    const-string v0, "seek_bar"

    invoke-virtual {p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result p1

    if-eqz p1, :cond_8d

    iget-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->trackEpoch:J

    cmp-long p1, p1, v2

    if-ltz p1, :cond_8d

    iget-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->trackEpoch:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 128
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->currentDisplayTrackEpoch()J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-nez p1, :cond_8d

    const/4 p1, 0x1

    goto :goto_8e

    :cond_8d
    const/4 p1, 0x0

    .line 124
    :goto_8e
    return p1
.end method
