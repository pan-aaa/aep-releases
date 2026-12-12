.class final Lcom/hozonauto/netahome/dockcard/media/LyricHealth;
.super Ljava/lang/Object;
.source "LyricHealth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;
    }
.end annotation


# static fields
.field static final ACTIVE:I = 0x1

.field static final CLEARED:I = 0x10

.field static final CLOSED:I = 0x5

.field static final DETACHED:I = 0x4

.field static final DISC:I = 0xe

.field static final DISPOSED:I = 0xb

.field static final EMPTY_UI:I = 0x8

.field static final ERROR:I = 0x6

.field private static final ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

.field static final EXCEPTION:I = 0xf

.field static final HEIGHT:I = 0xd

.field private static final IDS:Ljava/util/concurrent/atomic/AtomicLong;

.field static final NOT_ATTACHED:I = 0xa

.field static final NO_DOCUMENT:I = 0x4

.field static final PANEL_HIDDEN:I = 0x9

.field static final PRELUDE:I = 0x3

.field static final ROOT_HIDDEN:I = 0x7

.field static final ROW_EMPTY:I = 0x6

.field static final ROW_INVALID:I = 0x5

.field static final SLEEP:I = 0x3

.field static final STARTUP:I = 0x0

.field static final STATUS:I = 0x2

.field static final SUBMITTED:I = 0x1

.field static final UNATTACHED:I = 0x2

.field static final WIDTH:I = 0xc

.field private static lastFailed:J

.field private static lastUnattached:J

.field private static markerSequence:J

.field private static started:Z


# instance fields
.field display:I

.field private drawCount:J

.field private drawEpoch:J

.field private frameEpoch:J

.field final id:J

.field lastClear:I

.field private lastDraw:J

.field private lastSample:J

.field private lastSubmitted:J

.field private lifecycle:I

.field private pendingSession:Z

.field private sequence:J

.field private submittedCount:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->id:J

    .line 18
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->frameEpoch:J

    const-wide/16 v0, -0x2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawEpoch:J

    .line 20
    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    .line 21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->pendingSession:Z

    return-void
.end method

.method static age(JJ)I
    .registers 6

    .line 33
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_8

    const/4 p0, 0x0

    goto :goto_29

    :cond_8
    cmp-long v0, p2, p0

    if-gez v0, :cond_e

    const/4 p0, 0x5

    goto :goto_29

    :cond_e
    sub-long/2addr p2, p0

    const-wide/16 p0, 0x1388

    cmp-long p0, p2, p0

    if-gtz p0, :cond_17

    const/4 p0, 0x1

    goto :goto_29

    :cond_17
    const-wide/16 p0, 0x7530

    cmp-long p0, p2, p0

    if-gtz p0, :cond_1f

    const/4 p0, 0x2

    goto :goto_29

    :cond_1f
    const-wide/32 p0, 0x1d4c0

    cmp-long p0, p2, p0

    if-gtz p0, :cond_28

    const/4 p0, 0x3

    goto :goto_29

    :cond_28
    const/4 p0, 0x4

    :goto_29
    return p0
.end method

.method static bucket(I)I
    .registers 2

    .line 31
    if-gtz p0, :cond_4

    const/4 p0, 0x0

    goto :goto_16

    :cond_4
    const/4 v0, 0x1

    if-ne p0, v0, :cond_9

    move p0, v0

    goto :goto_16

    :cond_9
    const/16 v0, 0x8

    if-gt p0, v0, :cond_f

    const/4 p0, 0x2

    goto :goto_16

    :cond_f
    const/16 v0, 0x40

    if-gt p0, v0, :cond_15

    const/4 p0, 0x3

    goto :goto_16

    :cond_15
    const/4 p0, 0x4

    :goto_16
    return p0
.end method

.method private static captureFailure()V
    .registers 1

    .line 30
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->captureFailure()V

    return-void
.end method

.method private static emit(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;JJIIIIIIJ)V
    .registers 16

    .line 114
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " holder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " seq="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " lifecycle="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " trigger="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " route="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->route:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " connection_state="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->connectionState:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " metadata="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->metadata:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " playback="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playback:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " playback_gate="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playbackGate:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " capability_state="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->capabilityState:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " facts_generation="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->factsGeneration:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " status_generation="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->statusGeneration:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " request_state="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->requestState:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cache_state="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->cacheState:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cache_entries="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->cacheEntries:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " document="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->document:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " rows="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->rows:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " display="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " last_clear="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " sample_age="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->sampleAge:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " draw_age="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " draw_current="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " submitted_count="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->submittedCount:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " draw_count="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->drawCount:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " last_submit_mono_ms="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->lastSubmitted:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " last_draw_mono_ms="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->lastDraw:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " sampler_errors="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p11, p12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->health(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Ljava/lang/String;)V

    .line 124
    return-void
.end method

.method static failed()V
    .registers 6

    .line 54
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 55
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastFailed:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_17

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastFailed:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    if-gez v2, :cond_17

    return-void

    .line 56
    :cond_17
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastFailed:J

    const/4 v0, 0x6

    const/4 v1, 0x7

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->marker(II)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 57
    goto :goto_23

    :catchall_1f
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 58
    :goto_23
    return-void
.end method

.method private life(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)I
    .registers 3

    .line 68
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p1, 0x2

    goto :goto_15

    :cond_a
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWindowVisibility()I

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x3

    goto :goto_15

    :cond_14
    const/4 p1, 0x1

    :goto_15
    return p1
.end method

.method private static marker(II)V
    .registers 15

    .line 60
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;-><init>()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 61
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->markerSequence:J

    const-wide v3, 0x7fffffffffffffffL

    cmp-long v1, v1, v3

    if-nez v1, :cond_17

    goto :goto_1c

    :cond_17
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->markerSequence:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    :goto_1c
    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->markerSequence:J

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v11

    const-wide/16 v1, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move v5, p0

    move v6, p1

    invoke-static/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->emit(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;JJIIIIIIJ)V

    .line 62
    return-void
.end method

.method static readiness(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)I
    .registers 5

    .line 36
    if-nez p0, :cond_4

    const/4 p0, 0x1

    goto :goto_29

    :cond_4
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_28

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-lez p0, :cond_26

    goto :goto_28

    :cond_26
    const/4 p0, 0x3

    goto :goto_29

    :cond_28
    :goto_28
    const/4 p0, 0x2

    :goto_29
    return p0
.end method

.method private sample(Lcom/hozonauto/netahome/dockcard/media/LyricHost;IZ)V
    .registers 21

    .line 103
    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 104
    if-nez p3, :cond_1b

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastSample:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_1b

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastSample:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x7530

    cmp-long v3, v3, v5

    if-gez v3, :cond_1b

    return-void

    .line 105
    :cond_1b
    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastSample:J

    .line 106
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;

    invoke-direct {v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;-><init>()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    iput-object v3, v4, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 107
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V

    .line 108
    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->submittedCount:J

    iput-wide v5, v4, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->submittedCount:J

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawCount:J

    iput-wide v5, v4, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->drawCount:J

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastSubmitted:J

    iput-wide v5, v4, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->lastSubmitted:J

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastDraw:J

    iput-wide v5, v4, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->lastDraw:J

    .line 109
    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->id:J

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sequence:J

    const-wide v9, 0x7fffffffffffffffL

    cmp-long v3, v7, v9

    if-nez v3, :cond_49

    goto :goto_4e

    :cond_49
    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sequence:J

    const-wide/16 v9, 0x1

    add-long/2addr v9, v7

    :goto_4e
    move-wide v7, v9

    iput-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sequence:J

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    iget v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastClear:I

    iget-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastDraw:J

    invoke-static {v13, v14, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->age(JJ)I

    move-result v13

    .line 110
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6c

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->frameEpoch:J

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawEpoch:J

    cmp-long v1, v14, v2

    if-nez v1, :cond_6c

    const/4 v14, 0x1

    goto :goto_6e

    :cond_6c
    const/4 v2, 0x0

    move v14, v2

    :goto_6e
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v15

    .line 109
    move/from16 v10, p2

    invoke-static/range {v4 .. v16}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->emit(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;JJIIIIIIJ)V

    .line 111
    return-void
.end method

.method static startup()V
    .registers 1

    .line 40
    :try_start_0
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->started:Z

    if-eqz v0, :cond_5

    return-void

    .line 41
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->started:Z

    .line 42
    const/4 v0, 0x0

    invoke-static {v0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->marker(II)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 43
    goto :goto_11

    :catchall_d
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 44
    :goto_11
    return-void
.end method

.method static unattached()V
    .registers 6

    .line 47
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->startup()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 48
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastUnattached:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1a

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastUnattached:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    if-gez v2, :cond_1a

    return-void

    .line 49
    :cond_1a
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastUnattached:J

    const/4 v0, 0x2

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->marker(II)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 50
    goto :goto_26

    :catchall_22
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 51
    :goto_26
    return-void
.end method


# virtual methods
.method changed()V
    .registers 2

    .line 98
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->pendingSession:Z

    return-void
.end method

.method created(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 3

    .line 64
    :try_start_0
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->life(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sample(Lcom/hozonauto/netahome/dockcard/media/LyricHost;IZ)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 65
    goto :goto_f

    :catchall_b
    move-exception p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 66
    :goto_f
    return-void
.end method

.method drawn(J)V
    .registers 5

    .line 100
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawEpoch:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastDraw:J

    iget-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawCount:J

    const-wide v0, 0x7fffffffffffffffL

    cmp-long p1, p1, v0

    if-gez p1, :cond_1a

    iget-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawCount:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawCount:J

    .line 101
    :cond_1a
    return-void
.end method

.method frame(J)V
    .registers 5

    .line 95
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->frameEpoch:J

    iget-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->submittedCount:J

    const-wide v0, 0x7fffffffffffffffL

    cmp-long p1, p1, v0

    if-gez p1, :cond_14

    iget-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->submittedCount:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->submittedCount:J

    .line 96
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastSubmitted:J

    .line 97
    return-void
.end method

.method stop(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V
    .registers 6

    .line 90
    const/4 v0, 0x4

    const/4 v1, 0x5

    if-eqz p2, :cond_6

    move v2, v0

    goto :goto_7

    :cond_6
    move v2, v1

    :goto_7
    :try_start_7
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/16 v2, 0xb

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 91
    if-eqz p2, :cond_10

    goto :goto_11

    :cond_10
    move v0, v1

    :goto_11
    const/4 p2, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sample(Lcom/hozonauto/netahome/dockcard/media/LyricHost;IZ)V
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_16

    .line 92
    goto :goto_1a

    :catchall_16
    move-exception p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 93
    :goto_1a
    return-void
.end method

.method tick(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 7

    .line 72
    :try_start_0
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3a

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_b

    goto :goto_3a

    .line 73
    :cond_b
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->life(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)I

    move-result v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_17

    move v1, v3

    goto :goto_18

    :cond_17
    move v1, v2

    :goto_18
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    .line 75
    if-eqz v1, :cond_26

    if-ne v0, v3, :cond_21

    const/16 v1, 0x8

    goto :goto_22

    :cond_21
    const/4 v1, 0x3

    :goto_22
    invoke-direct {p0, p1, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sample(Lcom/hozonauto/netahome/dockcard/media/LyricHost;IZ)V

    goto :goto_35

    .line 76
    :cond_26
    if-ne v0, v3, :cond_35

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->pendingSession:Z

    if-eqz v1, :cond_2f

    const/16 v1, 0x9

    goto :goto_30

    :cond_2f
    const/4 v1, 0x2

    :goto_30
    iget-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->pendingSession:Z

    invoke-direct {p0, p1, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sample(Lcom/hozonauto/netahome/dockcard/media/LyricHost;IZ)V

    .line 77
    :cond_35
    :goto_35
    if-ne v0, v3, :cond_39

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->pendingSession:Z
    :try_end_39
    .catchall {:try_start_0 .. :try_end_39} :catchall_3b

    .line 78
    :cond_39
    goto :goto_3f

    .line 72
    :cond_3a
    :goto_3a
    return-void

    .line 78
    :catchall_3b
    move-exception p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 79
    :goto_3f
    return-void
.end method

.method window(Lcom/hozonauto/netahome/dockcard/media/LyricHost;I)V
    .registers 6

    .line 82
    :try_start_0
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2b

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_b

    goto :goto_2b

    .line 83
    :cond_b
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-nez v0, :cond_17

    const/4 p2, 0x2

    goto :goto_1c

    :cond_17
    if-nez p2, :cond_1b

    move p2, v2

    goto :goto_1c

    :cond_1b
    move p2, v1

    .line 84
    :goto_1c
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    if-ne p2, v0, :cond_21

    return-void

    .line 85
    :cond_21
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lifecycle:I

    if-ne p2, v2, :cond_27

    const/16 v1, 0x8

    :cond_27
    invoke-direct {p0, p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->sample(Lcom/hozonauto/netahome/dockcard/media/LyricHost;IZ)V
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_2c

    .line 86
    goto :goto_30

    .line 82
    :cond_2b
    :goto_2b
    return-void

    .line 86
    :catchall_2c
    move-exception p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->captureFailure()V

    .line 87
    :goto_30
    return-void
.end method
