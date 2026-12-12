.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;
.super Ljava/lang/Object;
.source "FaultActivityHooks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accepted(Landroid/view/View;)V
    .locals 6

    .line 95
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v1

    if-eqz v1, :cond_1c

    if-eqz v0, :cond_1c

    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->touch:J

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->accepted(JJ)V
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    goto :goto_1c

    :catchall_18
    move-exception v0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->cancel(Landroid/view/View;)V

    .line 96
    :cond_1c
    :goto_1c
    return-void
.end method

.method private static activity(Landroid/view/View;)Landroid/app/Activity;
    .locals 3

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    :goto_5
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ge v0, v1, :cond_24

    .line 36
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_11

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 37
    :cond_11
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_16

    return-object v2

    .line 38
    :cond_16
    move-object v1, p0

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    if-ne v1, p0, :cond_20

    return-object v2

    .line 35
    :cond_20
    add-int/lit8 v0, v0, 0x1

    move-object p0, v1

    goto :goto_5

    .line 39
    :cond_24
    return-object v2
.end method

.method private static bind(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;
    .locals 4

    .line 45
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->activity(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->state(Landroid/app/Activity;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    move-result-object v0

    .line 46
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->LAYOUTS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    .line 47
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_22

    if-eqz v1, :cond_22

    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    if-eq v2, v0, :cond_39

    .line 48
    :cond_22
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->attachLayout()J

    move-result-wide v2

    invoke-direct {v1, v0, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;-><init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;J)V

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->LAYOUTS:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    .line 49
    :cond_39
    return-object v1
.end method

.method public static cancel(Landroid/view/View;)V
    .locals 3

    .line 115
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-eqz v0, :cond_1d

    if-eqz p0, :cond_1d

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->touch:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->pending:J

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->programmatic(J)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    goto :goto_1d

    .line 116
    :catchall_1c
    move-exception p0

    :cond_1d
    :goto_1d
    nop

    .line 117
    return-void
.end method

.method public static commitPresented(Landroid/app/Activity;II)V
    .locals 3

    .line 79
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-eqz v0, :cond_57

    if-eqz p0, :cond_57

    if-gtz p1, :cond_b

    goto :goto_57

    :cond_b
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    if-nez p0, :cond_16

    return-void

    .line 80
    :cond_16
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->preparedEnvelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    if-ne v0, v1, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;)Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_56

    .line 81
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    if-nez v1, :cond_32

    return-void

    .line 82
    :cond_32
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v1

    if-eqz v1, :cond_55

    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    if-eq v2, p0, :cond_3d

    goto :goto_55

    :cond_3d
    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    .line 83
    invoke-interface {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultPageIndex()I

    move-result v2

    if-ne v2, p2, :cond_54

    invoke-interface {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultCurrentPage()I

    move-result v0

    if-eq v0, p2, :cond_4c

    goto :goto_54

    .line 84
    :cond_4c
    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v0, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {p0, v0, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->commit(JI)Z
    :try_end_53
    .catchall {:try_start_0 .. :try_end_53} :catchall_58

    goto :goto_59

    .line 83
    :cond_54
    :goto_54
    return-void

    .line 82
    :cond_55
    :goto_55
    return-void

    .line 80
    :cond_56
    :goto_56
    return-void

    .line 79
    :cond_57
    :goto_57
    return-void

    .line 85
    :catchall_58
    move-exception p0

    :goto_59
    nop

    .line 86
    return-void
.end method

.method private static current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;
    .locals 2

    .line 52
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->LAYOUTS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    if-eqz v0, :cond_15

    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_15

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return-object v0
.end method

.method public static destroyed(Landroid/app/Activity;)V
    .locals 1

    .line 137
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_d

    :catchall_c
    move-exception p0

    :cond_d
    :goto_d
    return-void
.end method

.method public static detached(Landroid/view/View;)V
    .locals 4

    .line 134
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->LAYOUTS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v1

    if-eqz v1, :cond_2c

    if-eqz v0, :cond_2c

    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {v1, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->detached(J)V

    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_2c

    iget-object p0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2b

    goto :goto_2c

    .line 135
    :catchall_2b
    move-exception p0

    :cond_2c
    :goto_2c
    nop

    .line 136
    return-void
.end method

.method public static flingStarted(Ljava/lang/Object;Landroid/view/View;)V
    .locals 8

    .line 103
    :try_start_0
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v1

    if-eqz v1, :cond_22

    if-eqz v0, :cond_22

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->FLINGS:Ljava/util/WeakHashMap;

    new-instance v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    iget-wide v6, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->pending:J
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_23

    move-object v3, p1

    :try_start_15
    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;-><init>(Landroid/view/View;JJ)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 p0, 0x0

    iput-wide p0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->pending:J
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_20

    goto :goto_22

    .line 104
    :catchall_20
    move-exception v0

    goto :goto_25

    :cond_22
    :goto_22
    goto :goto_28

    :catchall_23
    move-exception v0

    move-object v3, p1

    :goto_25
    invoke-static {v3}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->cancel(Landroid/view/View;)V

    .line 105
    :goto_28
    return-void
.end method

.method public static flingTerminal(Ljava/lang/Object;)V
    .locals 10

    .line 108
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->FLINGS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;

    if-nez p0, :cond_12

    return-void

    :cond_12
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;->view:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 109
    instance-of v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    if-nez v1, :cond_1f

    return-void

    :cond_1f
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v1

    if-eqz v1, :cond_4b

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;->generation:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2e

    goto :goto_4b

    .line 110
    :cond_2e
    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    .line 111
    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v3, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v4, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;->ticket:J

    invoke-interface {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultCurrentPage()I

    move-result p0

    invoke-interface {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultPageIndex()I

    move-result v0

    if-ne p0, v0, :cond_44

    const/4 p0, 0x1

    goto :goto_45

    :cond_44
    const/4 p0, 0x0

    :goto_45
    move v9, p0

    const/4 v8, 0x1

    invoke-virtual/range {v3 .. v9}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->settled(JJZZ)Z
    :try_end_4a
    .catchall {:try_start_0 .. :try_end_4a} :catchall_4c

    goto :goto_4d

    .line 109
    :cond_4b
    :goto_4b
    return-void

    .line 112
    :catchall_4c
    move-exception v0

    :goto_4d
    nop

    .line 113
    return-void
.end method

.method public static layoutReady(Landroid/view/View;)V
    .locals 4

    .line 125
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-eqz v0, :cond_3c

    instance-of v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    if-nez v0, :cond_b

    goto :goto_3c

    :cond_b
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v0

    if-nez v0, :cond_12

    return-void

    .line 127
    :cond_12
    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {v1, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->layoutReady(J)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    move-result-object v1

    .line 128
    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->RESTORE_FAULT:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    if-ne v1, v2, :cond_3b

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_3b

    .line 129
    :cond_2b
    check-cast p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    invoke-interface {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultPageIndex()I

    move-result v0

    .line 130
    invoke-interface {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultCurrentPage()I

    move-result v1

    if-eq v1, v0, :cond_3e

    invoke-interface {p0, v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;->mwFaultRestorePage(I)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3d

    goto :goto_3e

    .line 128
    :cond_3b
    :goto_3b
    return-void

    .line 125
    :cond_3c
    :goto_3c
    return-void

    .line 131
    :catchall_3d
    move-exception p0

    :cond_3e
    :goto_3e
    nop

    .line 132
    return-void
.end method

.method private static main()Z
    .locals 2

    .line 33
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public static noteActivity(Landroid/app/Activity;Z)V
    .locals 10

    .line 61
    const/4 v1, 0x0

    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-eqz v0, :cond_47

    if-nez p0, :cond_a

    goto :goto_47

    :cond_a
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->state(Landroid/app/Activity;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->current()Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    move-result-object v2

    .line 62
    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;)Z

    move-result v3

    if-eqz v3, :cond_1e

    iget-boolean v3, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->show:Z

    if-ne v3, p1, :cond_1e

    const/4 v3, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v3, 0x0

    :goto_1f
    move v6, v3

    .line 63
    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->preparedEnvelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    iput-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    .line 64
    iget-object v4, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    if-nez v2, :cond_2a

    move-object v5, v1

    goto :goto_2d

    :cond_2a
    iget-object v0, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    move-object v5, v0

    :goto_2d
    if-eqz v2, :cond_3a

    iget-object v0, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->snapshot:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    if-nez v0, :cond_34

    goto :goto_3a

    :cond_34
    iget-object v0, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->snapshot:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->active:Ljava/util/Set;

    move-object v7, v0

    goto :goto_3b

    :cond_3a
    :goto_3a
    move-object v7, v1

    :goto_3b
    if-nez v2, :cond_3f

    move-object v8, v1

    goto :goto_42

    :cond_3f
    iget-object v0, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->admitted:Ljava/util/Set;

    move-object v8, v0

    :goto_42
    move v9, p1

    invoke-virtual/range {v4 .. v9}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->update(Ljava/lang/Object;ZLjava/util/Set;Ljava/util/Set;Z)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_48

    goto :goto_57

    .line 61
    :cond_47
    :goto_47
    return-void

    .line 65
    :catchall_48
    move-exception v0

    :try_start_49
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    if-eqz p0, :cond_57

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    :try_end_55
    .catchall {:try_start_49 .. :try_end_55} :catchall_56

    goto :goto_57

    :catchall_56
    move-exception v0

    :cond_57
    :goto_57
    nop

    .line 66
    return-void
.end method

.method public static prepareForce(Landroid/view/View;)I
    .locals 4

    .line 69
    const/4 v0, -0x1

    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v1

    if-eqz v1, :cond_31

    instance-of v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultLayoutSource;

    if-nez v1, :cond_c

    goto :goto_31

    :cond_c
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->bind(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object p0

    if-nez p0, :cond_13

    return v0

    .line 70
    :cond_13
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;)Z

    move-result v1

    if-nez v1, :cond_1e

    return v0

    .line 71
    :cond_1e
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    iput-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->preparedEnvelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    .line 72
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {v1, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->prepare(J)I

    move-result p0
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_32

    return p0

    .line 69
    :cond_31
    :goto_31
    return v0

    .line 73
    :catchall_32
    move-exception p0

    return v0
.end method

.method public static rebuilding(Landroid/view/View;)V
    .locals 3

    .line 120
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-eqz v0, :cond_1d

    if-eqz p0, :cond_1d

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->touch:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->pending:J

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->rebuilding(J)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    goto :goto_1d

    .line 121
    :catchall_1c
    move-exception p0

    :cond_1d
    :goto_1d
    nop

    .line 122
    return-void
.end method

.method public static release(Landroid/view/View;)V
    .locals 8

    .line 99
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v1

    if-eqz v1, :cond_25

    if-eqz v0, :cond_25

    iget-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    iget-wide v5, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->touch:J

    iget v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->action:I

    const/4 v7, 0x1

    if-eq v1, v7, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v7, 0x0

    :goto_1b
    invoke-virtual/range {v2 .. v7}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->release(JJZ)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->pending:J

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->touch:J
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    .line 100
    :cond_25
    goto :goto_2a

    :catchall_26
    move-exception v0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->cancel(Landroid/view/View;)V

    .line 101
    :goto_2a
    return-void
.end method

.method public static runOnUiThread(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 1

    .line 55
    nop

    .line 56
    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->capture()Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->wrap(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception v0

    .line 57
    :goto_b
    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 58
    return-void
.end method

.method private static state(Landroid/app/Activity;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;
    .locals 2

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    if-nez v0, :cond_15

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;-><init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$1;)V

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    return-object v0
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 3

    .line 89
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->main()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->current(Landroid/view/View;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;

    move-result-object v0

    if-nez v0, :cond_e

    return-void

    .line 90
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    iput p1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->action:I

    .line 91
    iget p1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->action:I

    if-nez p1, :cond_28

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->pending:J

    iget-object p1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    iget-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    invoke-virtual {p1, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;->down(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->touch:J
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 92
    :cond_28
    goto :goto_2d

    :catchall_29
    move-exception p1

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->cancel(Landroid/view/View;)V

    .line 93
    :goto_2d
    return-void
.end method
