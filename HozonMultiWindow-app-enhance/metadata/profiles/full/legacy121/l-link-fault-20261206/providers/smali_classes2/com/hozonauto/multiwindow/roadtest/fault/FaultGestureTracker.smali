.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;
.super Ljava/lang/Object;
.source "FaultGestureTracker.java"


# instance fields
.field private disabled:Z

.field private dragging:Z

.field private generation:J

.field private pending:J

.field private touch:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private invalidate()V
    .locals 2

    .line 31
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->pending:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->dragging:Z

    return-void
.end method


# virtual methods
.method public acceptedHorizontalDrag(J)V
    .locals 2

    .line 18
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_f

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_f

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->dragging:Z

    .line 19
    :cond_f
    return-void
.end method

.method public down()J
    .locals 7

    .line 12
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->invalidate()V

    .line 13
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->disabled:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_a

    return-wide v1

    .line 14
    :cond_a
    iget-wide v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->generation:J

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v0, v3, v5

    if-nez v0, :cond_19

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->disabled:Z

    return-wide v1

    .line 15
    :cond_19
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->generation:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    return-wide v0
.end method

.method public layoutRebuilt()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->invalidate()V

    return-void
.end method

.method public programmaticOverride()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->invalidate()V

    return-void
.end method

.method public release(JZ)J
    .locals 4

    .line 21
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_24

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    cmp-long p1, p1, v2

    if-eqz p1, :cond_d

    goto :goto_24

    .line 22
    :cond_d
    if-nez p3, :cond_20

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->dragging:Z

    if-nez p1, :cond_14

    goto :goto_20

    .line 23
    :cond_14
    iget-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->pending:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->touch:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->dragging:Z

    iget-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->pending:J

    return-wide p1

    .line 22
    :cond_20
    :goto_20
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->invalidate()V

    return-wide v0

    .line 21
    :cond_24
    :goto_24
    return-wide v0
.end method

.method public settled(JZ)Z
    .locals 4

    .line 26
    if-eqz p3, :cond_13

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-eqz p3, :cond_13

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->pending:J

    cmp-long p1, p1, v2

    if-eqz p1, :cond_f

    goto :goto_13

    .line 27
    :cond_f
    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->pending:J

    const/4 p1, 0x1

    return p1

    .line 26
    :cond_13
    :goto_13
    const/4 p1, 0x0

    return p1
.end method
