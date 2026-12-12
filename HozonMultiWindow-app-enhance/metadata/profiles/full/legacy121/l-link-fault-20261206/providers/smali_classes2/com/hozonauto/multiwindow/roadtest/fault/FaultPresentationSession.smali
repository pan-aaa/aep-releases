.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;
.super Ljava/lang/Object;
.source "FaultPresentationSession.java"


# instance fields
.field private exhausted:Z

.field private gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

.field private latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

.field private layout:J

.field private live:Z

.field private policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

.field private prepared:I

.field private preparedLayout:J

.field private restore:Z

.field private serial:I

.field private source:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    .line 6
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    .line 13
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->OEM:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-void
.end method

.method private current(J)Z
    .locals 2

    .line 38
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->live:Z

    if-eqz v0, :cond_12

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_12

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->layout:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method


# virtual methods
.method public accepted(JJ)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p1, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->acceptedHorizontalDrag(J)V

    :cond_b
    return-void
.end method

.method public attachLayout()J
    .locals 6

    .line 35
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->layout:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_15

    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->live:Z

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->OEM:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-wide v1

    .line 36
    :cond_15
    iput v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    iput-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->layout:J

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->layout:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->live:Z

    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->restore:Z

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->layoutRebuilt()V

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->layout:J

    return-wide v0
.end method

.method public commit(JI)Z
    .locals 3

    .line 30
    const/4 v0, 0x0

    if-lez p3, :cond_27

    iget v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    if-ne p3, v1, :cond_27

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    cmp-long p3, p1, v1

    if-nez p3, :cond_27

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    sget-object p2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->FORCE_FAULT:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    if-eq p1, p2, :cond_1a

    goto :goto_27

    .line 32
    :cond_1a
    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->commitPresentation()Z

    move-result p1

    return p1

    .line 31
    :cond_27
    :goto_27
    return v0
.end method

.method public detached(J)V
    .locals 2

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x0

    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->live:Z

    iget-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->layoutRebuilt()V

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->restore:Z

    :cond_16
    return-void
.end method

.method public down(J)J
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->down()J

    move-result-wide p1

    goto :goto_f

    :cond_d
    const-wide/16 p1, 0x0

    :goto_f
    return-wide p1
.end method

.method public latest()Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object v0
.end method

.method public layoutReady(J)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->restore:Z

    if-nez p1, :cond_b

    goto :goto_15

    .line 50
    :cond_b
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->restore:Z

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->layoutRebuilt()Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    move-result-object p1

    return-object p1

    .line 49
    :cond_15
    :goto_15
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->KEEP:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object p1
.end method

.method public prepare(J)I
    .locals 4

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_f

    return v2

    .line 24
    :cond_f
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->KEEP:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    if-ne v1, v3, :cond_16

    return v0

    .line 25
    :cond_16
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->FORCE_FAULT:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    if-ne v0, v1, :cond_3c

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->exhausted:Z

    if-eqz v0, :cond_21

    goto :goto_3c

    .line 26
    :cond_21
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->serial:I

    const v1, 0x7fffffff

    const/4 v3, 0x1

    if-ne v0, v1, :cond_30

    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->exhausted:Z

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->OEM:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return v2

    .line 27
    :cond_30
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->serial:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->serial:I

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    iget p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    return p1

    .line 25
    :cond_3c
    :goto_3c
    return v2
.end method

.method public programmatic(J)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->programmaticOverride()V

    :cond_b
    return-void
.end method

.method public rebuilding(J)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_15

    const/4 p1, 0x0

    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->layoutRebuilt()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->restore:Z

    :cond_15
    return-void
.end method

.method public release(JJZ)J
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p1, p3, p4, p5}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->release(JZ)J

    move-result-wide p1

    goto :goto_f

    :cond_d
    const-wide/16 p1, 0x0

    :goto_f
    return-wide p1
.end method

.method public settled(JJZZ)Z
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->current(J)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {p1, p3, p4, p5}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->settled(JZ)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_1d

    .line 44
    :cond_10
    iput p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    invoke-virtual {p1, p6}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->manualSettled(Z)V

    const/4 p1, 0x1

    return p1

    .line 43
    :cond_1d
    :goto_1d
    return p2
.end method

.method public update(Ljava/lang/Object;ZLjava/util/Set;Ljava/util/Set;Z)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;"
        }
    .end annotation

    .line 15
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepared:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->preparedLayout:J

    .line 16
    if-eqz p2, :cond_1f

    if-eqz p1, :cond_1f

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->source:Ljava/lang/Object;

    if-eq p1, v1, :cond_1f

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->source:Ljava/lang/Object;

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->gestures:Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultGestureTracker;->programmaticOverride()V

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->restore:Z

    .line 17
    :cond_1f
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->policy:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;

    if-eqz p2, :cond_26

    if-eqz p1, :cond_26

    const/4 v0, 0x1

    :cond_26
    invoke-virtual {v1, v0, p3, p4, p5}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->observe(ZLjava/util/Set;Ljava/util/Set;Z)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->latest:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object p1
.end method
