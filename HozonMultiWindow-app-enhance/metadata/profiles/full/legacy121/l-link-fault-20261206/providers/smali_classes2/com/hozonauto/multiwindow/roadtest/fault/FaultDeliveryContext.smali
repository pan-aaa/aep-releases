.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;
.super Ljava/lang/Object;
.source "FaultDeliveryContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;,
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    }
.end annotation


# static fields
.field public static final NON_REAR:I = 0x1

.field public static final REAR_LEFT:I = 0x4

.field public static final REAR_MIDDLE:I = 0x8

.field public static final REAR_RIGHT:I = 0x10

.field public static final WHEELS:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static begin(Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;
    .locals 0

    .line 36
    invoke-static {p0, p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->begin(Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Ljava/lang/Object;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    move-result-object p0

    return-object p0
.end method

.method public static begin(Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Ljava/lang/Object;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;
    .locals 4

    .line 39
    nop

    .line 41
    const/4 v0, 0x0

    :try_start_2
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->enter(Ljava/lang/Object;)Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_23

    .line 42
    :try_start_6
    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    if-nez p0, :cond_c

    move-object v2, v0

    goto :goto_10

    :cond_c
    invoke-interface {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;->mwFaultSnapshot()Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    move-result-object v2

    :goto_10
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    invoke-direct {v1, p0, v2, v3, p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;-><init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V

    .line 43
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_20
    .catchall {:try_start_6 .. :try_end_20} :catchall_21

    return-object v1

    .line 44
    :catchall_21
    move-exception p0

    goto :goto_25

    :catchall_23
    move-exception p0

    move-object p1, v0

    :goto_25
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->leave(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->clearInspection()V

    return-object v0
.end method

.method public static capture()Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    .locals 1

    .line 81
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    if-nez v0, :cond_13

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    goto :goto_15

    :cond_13
    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->emission:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    :goto_15
    return-object v0

    :catchall_16
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private static clearInspection()V
    .locals 1

    .line 102
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    :goto_7
    return-void
.end method

.method public static current()Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    .locals 1

    .line 83
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object v0

    :catchall_9
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method public static end(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;)V
    .locals 2

    .line 47
    if-nez p0, :cond_3

    return-void

    .line 49
    :cond_3
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_16

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_28

    .line 52
    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->leave(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V

    .line 49
    return-void

    .line 50
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->parent:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    if-nez v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_2c

    :cond_20
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->parent:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_27
    .catchall {:try_start_16 .. :try_end_27} :catchall_28

    goto :goto_2c

    .line 51
    :catchall_28
    move-exception v0

    :try_start_29
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->clearInspection()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_32

    .line 52
    :goto_2c
    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->leave(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V

    .line 53
    return-void

    .line 52
    :catchall_32
    move-exception v0

    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->leave(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V

    throw v0
.end method

.method public static isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;)Z
    .locals 5

    .line 86
    const/4 v0, 0x0

    if-eqz p0, :cond_32

    :try_start_3
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->known:Z

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->snapshot:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_32

    .line 87
    :cond_18
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    invoke-interface {v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;->mwFaultSnapshot()Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    move-result-object v1

    .line 88
    if-eqz v1, :cond_2f

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->known:Z

    if-eqz v2, :cond_2f

    iget-wide v1, v1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->generation:J

    iget-object p0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->snapshot:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->generation:J
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_30

    cmp-long p0, v1, v3

    if-nez p0, :cond_2f

    const/4 v0, 0x1

    :cond_2f
    return v0

    .line 89
    :catchall_30
    move-exception p0

    return v0

    .line 86
    :cond_32
    :goto_32
    return v0
.end method

.method public static prepare(IZ)V
    .locals 10

    .line 56
    const/4 v1, 0x0

    :try_start_1
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    if-nez v0, :cond_c

    return-void

    .line 57
    :cond_c
    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->emission:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    .line 58
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    if-nez v2, :cond_14

    move-object v8, v1

    goto :goto_1b

    :cond_14
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    invoke-interface {v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;->mwFaultSnapshot()Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    move-result-object v2

    move-object v8, v2

    .line 59
    :goto_1b
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;->isCurrent(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)Z

    move-result v2

    if-eqz v2, :cond_45

    if-ltz p0, :cond_45

    and-int/lit8 v2, p0, -0x20

    if-nez v2, :cond_45

    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->before:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    if-eqz v2, :cond_45

    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->before:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->known:Z

    if-eqz v2, :cond_45

    if-eqz v8, :cond_45

    iget-boolean v2, v8, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->known:Z

    if-eqz v2, :cond_45

    iget-wide v2, v8, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->generation:J

    iget-object v4, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->before:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iget-wide v4, v4, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->generation:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_45

    const/4 v2, 0x1

    goto :goto_46

    :cond_45
    const/4 v2, 0x0

    :goto_46
    move v4, v2

    .line 61
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 62
    if-eqz v4, :cond_a2

    if-eqz p1, :cond_a2

    .line 63
    iget-object v2, v8, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->active:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_56
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 64
    const-string v5, "belt:rear-"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    .line 65
    if-nez v5, :cond_6e

    and-int/lit8 v5, p0, 0x1

    if-nez v5, :cond_9e

    :cond_6e
    const-string v5, "wheel:"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7a

    and-int/lit8 v5, p0, 0x2

    if-nez v5, :cond_9e

    :cond_7a
    const-string v5, "belt:rear-left@"

    .line 66
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_86

    and-int/lit8 v5, p0, 0x4

    if-nez v5, :cond_9e

    :cond_86
    const-string v5, "belt:rear-middle@"

    .line 67
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_92

    and-int/lit8 v5, p0, 0x8

    if-nez v5, :cond_9e

    :cond_92
    const-string v5, "belt:rear-right@"

    .line 68
    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a1

    and-int/lit8 v5, p0, 0x10

    if-eqz v5, :cond_a1

    :cond_9e
    invoke-interface {v6, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 69
    :cond_a1
    goto :goto_56

    .line 71
    :cond_a2
    new-instance v3, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

    iget-object v7, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    iget-object v9, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    move v5, p1

    invoke-direct/range {v3 .. v9}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;-><init>(ZZLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V

    iput-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->emission:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    :try_end_ae
    .catchall {:try_start_1 .. :try_end_ae} :catchall_af

    .line 74
    goto :goto_c1

    .line 72
    :catchall_af
    move-exception v0

    .line 73
    :try_start_b0
    sget-object p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    if-eqz p0, :cond_c1

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->emission:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
    :try_end_bc
    .catchall {:try_start_b0 .. :try_end_bc} :catchall_bd

    goto :goto_c1

    :catchall_bd
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;->clearInspection()V

    .line 75
    :cond_c1
    :goto_c1
    return-void
.end method

.method public static prepareSmall()V
    .locals 0

    .line 79
    return-void
.end method

.method public static wrap(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 1

    .line 92
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$1;-><init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;Ljava/lang/Runnable;)V

    return-object v0
.end method
