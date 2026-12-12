.class public final Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;,
        Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;
    }
.end annotation


# static fields
.field private static final BUSY:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

.field private static final ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LOCK:Ljava/util/concurrent/locks/ReentrantLock;

.field private static final REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

.field private static admitted:I

.field private static healthAt:J

.field private static ingress:J

.field private static metadataDrop:J

.field private static metadataIngress:J

.field private static metadataRows:I

.field private static metadataWindow:J

.field private static notAdmitted:J

.field private static overwritten:J

.field private static registrationCount:J

.field private static registrationDrop:J

.field private static registrationRows:I

.field private static registrationWindow:J

.field private static window:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 9
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 11
    const/4 v0, 0x4

    new-array v1, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    .line 12
    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static arbitration(JIIII)V
    .registers 7

    .line 121
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 122
    :cond_7
    :try_start_7
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0

    if-eqz p0, :cond_15

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->boundToken:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->boundState:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->matched:I

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->unmatched:I
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_1b

    .line 123
    :cond_15
    :goto_15
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_22

    :catchall_1b
    move-exception p0

    :try_start_1c
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_23

    goto :goto_15

    .line 124
    :goto_22
    return-void

    .line 123
    :catchall_23
    move-exception p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method static context(JJJII)V
    .registers 11

    .line 106
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 107
    :cond_7
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_e

    goto :goto_f

    :cond_e
    move-wide p0, p2

    :goto_f
    :try_start_f
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0

    if-eqz p0, :cond_23

    cmp-long p1, p4, v0

    if-ltz p1, :cond_1b

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->desktop:J

    :cond_1b
    if-ltz p6, :cond_1f

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->origin:I

    :cond_1f
    if-ltz p7, :cond_23

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->latest:I
    :try_end_23
    .catchall {:try_start_f .. :try_end_23} :catchall_29

    .line 108
    :cond_23
    :goto_23
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_30

    :catchall_29
    move-exception p0

    :try_start_2a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_31

    goto :goto_23

    .line 109
    :goto_30
    return-void

    .line 108
    :catchall_31
    move-exception p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method private static counts()Ljava/lang/String;
    .registers 3

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ingress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ingress:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " metadata_ingress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataIngress:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " chain_not_admitted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " summary_overwritten="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->overwritten:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " metadata_drop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " registration_drop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " busy_drop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    .line 68
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " observation_errors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    return-object v0
.end method

.method private static emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
    .registers 8

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xf0

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 50
    const/4 v1, 0x1

    :goto_8
    const/16 v2, 0xe

    if-ge v1, v2, :cond_3d

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aget v2, v2, v1

    if-ltz v2, :cond_3a

    .line 51
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    :cond_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aget v4, v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    aget-wide v3, v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 50
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 54
    :cond_3d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v=1 seq="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " source="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->source:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " at="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " end="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mask="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stages="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " terminal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " selected_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " connection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->connection:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " end_selection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelection:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " end_connection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endConnection:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " explicit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->explicit:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " origin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->origin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " card="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->card:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " desktop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->desktop:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " latest_observed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->latest:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sessions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->sessions:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " playing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->playing:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bound_token_local="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->boundToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bound_state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->boundState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " controller_matches="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->matched:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " controller_unknown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->unmatched:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " observed_registration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registration:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reg_state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registrationState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reused="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reused:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " provenance_unknown=1"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 62
    const-string v0, "music_chain"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->health(J)V

    .line 64
    return-void
.end method

.method private static enter()Z
    .registers 1

    .line 33
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    .line 34
    :cond_a
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->BUSY:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    return v0
.end method

.method private static expire(J)V
    .registers 8

    .line 43
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x4

    if-ge v0, v1, :cond_23

    .line 44
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v1, v1, v0

    .line 45
    if-eqz v1, :cond_20

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    sub-long v2, p0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-ltz v2, :cond_20

    const/16 v2, 0x384

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    invoke-static {v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    .line 43
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 47
    :cond_23
    return-void
.end method

.method private static find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;
    .registers 9

    .line 37
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 38
    :cond_8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1c

    aget-object v4, v0, v3

    if-eqz v4, :cond_19

    iget-wide v5, v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    cmp-long v5, v5, p0

    if-nez v5, :cond_19

    return-object v4

    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 39
    :cond_1c
    return-object v1
.end method

.method private static health(J)V
    .registers 6

    .line 71
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_13

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    sub-long v0, p0, v0

    const-wide/16 v2, 0x2710

    cmp-long v0, v0, v2

    if-gez v0, :cond_13

    return-void

    :cond_13
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "v=1 mono="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->counts()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "music_chain_health"

    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method static metadata(JIIII)V
    .registers 14

    .line 127
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 129
    :cond_7
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->expire(J)V

    .line 130
    const-wide/16 v2, 0x1

    if-ltz p4, :cond_17

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataIngress:J

    add-long/2addr v4, v2

    sput-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataIngress:J

    .line 131
    :cond_17
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_29

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x2710

    cmp-long v4, v4, v6

    if-ltz v4, :cond_2e

    :cond_29
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    const/4 v4, 0x0

    sput v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    .line 132
    :cond_2e
    sget v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    const/4 v5, 0x4

    if-lt v4, v5, :cond_3e

    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J

    add-long/2addr p0, v2

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_98

    .line 136
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 132
    return-void

    :cond_3e
    :try_start_3e
    sget v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    .line 133
    const-string v2, "music_chain_meta"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v=1 seq="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " source="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " mono="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " playing="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " gate="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " replay="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " correlation_only=1"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->health(J)V
    :try_end_97
    .catchall {:try_start_3e .. :try_end_97} :catchall_98

    goto :goto_9e

    .line 136
    :catchall_98
    move-exception p0

    :try_start_99
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_9e
    .catchall {:try_start_99 .. :try_end_9e} :catchall_a4

    :goto_9e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 137
    return-void

    .line 136
    :catchall_a4
    move-exception p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method static notice(JLjava/lang/Object;)V
    .registers 7

    .line 111
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 113
    :cond_7
    :try_start_7
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_3a

    if-nez p0, :cond_13

    .line 117
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 113
    return-void

    :cond_13
    :try_start_13
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result p1

    .line 114
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    array-length v0, p2

    const/4 v1, 0x0

    :goto_1b
    if-ge v1, v0, :cond_40

    aget-object v2, p2, v1

    if-eqz v2, :cond_37

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    if-ne v3, p1, :cond_37

    .line 115
    iget-wide p1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registration:J

    iget p1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->state:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registrationState:I

    iget p1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reused:I
    :try_end_31
    .catchall {:try_start_13 .. :try_end_31} :catchall_3a

    .line 117
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 115
    return-void

    .line 114
    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 117
    :catchall_3a
    move-exception p0

    :try_start_3b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_46

    :cond_40
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 118
    return-void

    .line 117
    :catchall_46
    move-exception p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method private static number(Ljava/lang/Object;)I
    .registers 1

    .line 41
    if-nez p0, :cond_4

    const/4 p0, -0x1

    goto :goto_8

    :cond_4
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    :goto_8
    return p0
.end method

.method public static registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 16

    .line 140
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 142
    :cond_7
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->expire(J)V

    .line 143
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result p0

    .line 144
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_17
    const/4 v6, 0x0

    if-ge v5, v3, :cond_26

    aget-object v7, v2, v5

    if-eqz v7, :cond_23

    iget v8, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->owner:I

    if-ne v8, p0, :cond_23

    goto :goto_27

    :cond_23
    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    :cond_26
    move-object v7, v6

    .line 145
    :goto_27
    const/4 v2, 0x4

    if-nez v7, :cond_42

    move v3, v4

    :goto_2b
    if-ge v3, v2, :cond_42

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    aget-object v5, v5, v3

    if-nez v5, :cond_3f

    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    invoke-direct {v7, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;)V

    iput p0, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->owner:I

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    aput-object v7, p0, v3

    goto :goto_42

    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 146
    :cond_42
    :goto_42
    const-wide/16 v5, 0x1

    if-nez v7, :cond_51

    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    add-long/2addr p0, v5

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J
    :try_end_4b
    .catchall {:try_start_7 .. :try_end_4b} :catchall_fe

    .line 158
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 146
    return-void

    .line 147
    :cond_51
    const-wide/16 v8, 0x0

    const/4 p0, 0x1

    if-ne p3, p0, :cond_78

    .line 148
    :try_start_56
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result p2

    iget-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    cmp-long v3, v10, v8

    if-eqz v3, :cond_66

    iget v3, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    if-ne v3, p2, :cond_66

    move v3, p0

    goto :goto_67

    :cond_66
    move v3, v4

    :goto_67
    iput v3, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    .line 149
    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationCount:J

    add-long/2addr v10, v5

    sput-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationCount:J

    iput-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result p1

    iput p1, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->binder:I

    iput p2, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    .line 151
    :cond_78
    iput p3, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->state:I

    .line 152
    sget-wide p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationWindow:J

    cmp-long p1, p1, v8

    if-eqz p1, :cond_8a

    sget-wide p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationWindow:J

    sub-long p1, v0, p1

    const-wide/16 v8, 0x2710

    cmp-long p1, p1, v8

    if-ltz p1, :cond_8e

    :cond_8a
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationWindow:J

    sput v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    .line 153
    :cond_8e
    sget p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    if-lt p1, v2, :cond_9d

    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    add-long/2addr p0, v5

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J
    :try_end_97
    .catchall {:try_start_56 .. :try_end_97} :catchall_fe

    .line 158
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 153
    return-void

    :cond_9d
    :try_start_9d
    sget p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    add-int/2addr p1, p0

    sput p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    .line 154
    const-string p0, "music_chain_registration"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "v=1 mono="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " observed_registration="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " binder_local="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->binder:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " callback_local="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " state="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " reused="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, v7, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " provenance_unknown=1"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->health(J)V
    :try_end_fd
    .catchall {:try_start_9d .. :try_end_fd} :catchall_fe

    goto :goto_104

    .line 158
    :catchall_fe
    move-exception p0

    :try_start_ff
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_104
    .catchall {:try_start_ff .. :try_end_104} :catchall_10a

    :goto_104
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 159
    return-void

    .line 158
    :catchall_10a
    move-exception p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method static route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIJ)V
    .registers 40

    .line 77
    move/from16 v0, p0

    move/from16 v1, p5

    move-object/from16 v3, p8

    move-wide/from16 v4, p9

    move-wide/from16 v6, p11

    move/from16 v8, p13

    move/from16 v9, p14

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v10

    if-nez v10, :cond_15

    return-void

    .line 79
    :cond_15
    :try_start_15
    invoke-static/range {p15 .. p16}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->expire(J)V

    .line 80
    const-wide/16 v16, 0x1

    const/4 v10, 0x4

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/4 v11, 0x1

    if-ne v0, v11, :cond_7b

    if-ne v1, v11, :cond_7b

    if-nez p6, :cond_7b

    .line 81
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ingress:J

    add-long v12, v12, v16

    sput-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ingress:J

    .line 82
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J

    cmp-long v12, v12, v19

    if-eqz v12, :cond_3c

    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J

    sub-long v12, p15, v12

    const-wide/16 v14, 0x2710

    cmp-long v12, v12, v14

    if-ltz v12, :cond_40

    :cond_3c
    sput-wide p15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J

    sput v18, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    .line 83
    :cond_40
    move/from16 v12, v18

    :goto_42
    if-ge v12, v10, :cond_4e

    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v13, v13, v12

    if-nez v13, :cond_4b

    goto :goto_4f

    :cond_4b
    add-int/lit8 v12, v12, 0x1

    goto :goto_42

    :cond_4e
    const/4 v12, -0x1

    :goto_4f
    move/from16 v21, v12

    .line 84
    sget v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    if-ge v12, v10, :cond_6f

    if-gez v21, :cond_58

    goto :goto_6f

    .line 85
    :cond_58
    sget v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    add-int/2addr v12, v11

    sput v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    sget-object v22, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move v12, v10

    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move/from16 v13, p7

    move-wide/from16 v14, p15

    move v2, v11

    move-wide/from16 v11, p1

    invoke-direct/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;-><init>(JIJ)V

    aput-object v10, v22, v21

    goto :goto_7e

    .line 84
    :cond_6f
    :goto_6f
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    add-long v0, v0, v16

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J
    :try_end_75
    .catchall {:try_start_15 .. :try_end_75} :catchall_130

    .line 102
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 84
    return-void

    .line 80
    :cond_7b
    move-wide/from16 v14, p15

    move v2, v11

    .line 87
    :goto_7e
    if-ne v0, v2, :cond_83

    move-wide/from16 v10, p1

    goto :goto_85

    :cond_83
    move-wide/from16 v10, p3

    :goto_85
    :try_start_85
    invoke-static {v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object v10

    .line 88
    if-eqz v10, :cond_12a

    if-lt v1, v2, :cond_12a

    const/16 v11, 0xd

    if-le v1, v11, :cond_93

    goto/16 :goto_12a

    .line 89
    :cond_93
    iget-wide v12, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    shl-long v16, v16, v1

    or-long v12, v12, v16

    iput-wide v12, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    iget-object v12, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aput p6, v12, v1

    iget-object v12, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    move-object v13, v12

    iget-wide v11, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    sub-long v11, v14, v11

    aput-wide v11, v13, v1

    .line 90
    if-nez v3, :cond_ad

    const-wide/16 v11, -0x1

    goto :goto_af

    :cond_ad
    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    :goto_af
    iput-wide v11, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelection:J

    .line 91
    if-nez v3, :cond_b6

    const-wide/16 v11, -0x1

    goto :goto_b8

    :cond_b6
    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_b8
    iput-wide v11, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endConnection:J

    .line 92
    iget-wide v11, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    cmp-long v11, v11, v19

    if-gez v11, :cond_ca

    if-eqz v3, :cond_ca

    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v11, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    iput-wide v11, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->connection:J

    .line 93
    :cond_ca
    cmp-long v3, v4, v19

    if-ltz v3, :cond_d0

    iput-wide v4, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->explicit:J

    :cond_d0
    cmp-long v3, v6, v19

    if-ltz v3, :cond_d6

    iput-wide v6, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->card:J

    .line 94
    :cond_d6
    if-ltz v8, :cond_da

    iput v8, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->sessions:I

    :cond_da
    if-ltz v9, :cond_de

    iput v9, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->playing:I

    .line 95
    :cond_de
    if-ne v0, v2, :cond_fd

    if-ne v1, v2, :cond_e9

    if-nez p6, :cond_e5

    goto :goto_e9

    :cond_e5
    move/from16 v3, p6

    const/4 v12, 0x4

    goto :goto_109

    :cond_e9
    :goto_e9
    const/4 v3, 0x3

    if-ne v1, v3, :cond_f4

    if-eqz p6, :cond_f4

    move/from16 v3, p6

    const/4 v12, 0x4

    if-ne v3, v12, :cond_109

    goto :goto_f7

    :cond_f4
    move/from16 v3, p6

    const/4 v12, 0x4

    :goto_f7
    const/4 v4, 0x5

    if-ne v1, v4, :cond_100

    if-nez v3, :cond_109

    goto :goto_100

    :cond_fd
    move/from16 v3, p6

    const/4 v12, 0x4

    :cond_100
    :goto_100
    const/4 v4, 0x2

    if-ne v0, v4, :cond_10b

    const/16 v0, 0xd

    if-ne v1, v0, :cond_10b

    if-eqz v3, :cond_10b

    :cond_109
    :goto_109
    move v11, v2

    goto :goto_10d

    :cond_10b
    move/from16 v11, v18

    .line 97
    :goto_10d
    if-eqz v11, :cond_136

    .line 98
    mul-int/lit8 v0, v1, 0x64

    add-int/2addr v0, v3

    iput v0, v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    invoke-static {v10, v14, v15}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V

    .line 99
    move/from16 v0, v18

    :goto_119
    if-ge v0, v12, :cond_136

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v1, v1, v0

    if-ne v1, v10, :cond_127

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    const/4 v2, 0x0

    aput-object v2, v1, v0
    :try_end_126
    .catchall {:try_start_85 .. :try_end_126} :catchall_130

    goto :goto_136

    :cond_127
    add-int/lit8 v0, v0, 0x1

    goto :goto_119

    .line 102
    :cond_12a
    :goto_12a
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 88
    return-void

    .line 101
    :catchall_130
    move-exception v0

    :try_start_131
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_136
    .catchall {:try_start_131 .. :try_end_136} :catchall_13c

    .line 102
    :cond_136
    :goto_136
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 103
    return-void

    .line 102
    :catchall_13c
    move-exception v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method static tick()V
    .registers 2

    .line 162
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->enter()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 163
    :cond_7
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->expire(J)V

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->health(J)V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_17

    :goto_11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_1e

    :catchall_17
    move-exception v0

    :try_start_18
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_1f

    goto :goto_11

    .line 164
    :goto_1e
    return-void

    .line 163
    :catchall_1f
    move-exception v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method
