.class final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SrStore"
.end annotation


# instance fields
.field attempts:J

.field final capDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field credit:J

.field final failures:Ljava/util/concurrent/atomic/AtomicLong;

.field final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field final lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field observationAttempts:I

.field observationOutstanding:I

.field final observed:Ljava/util/concurrent/atomic/AtomicLong;

.field ownerSequence:I

.field positionOperations:I

.field final queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field refilledAt:J

.field final slotDropped:Ljava/util/concurrent/atomic/AtomicLong;

.field final slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

.field final stages:[Ljava/lang/String;

.field final suppressed:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method private constructor <init>()V
    .registers 37

    .line 370
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 371
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 372
    const/16 v1, 0x10

    new-array v1, v1, [Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slots:[Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;

    .line 373
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->suppressed:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slotDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    .line 379
    const-wide/16 v1, 0x3e80

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->credit:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->refilledAt:J

    .line 380
    const-string v34, "unused31"

    const-string v35, "page_field_write"

    const-string v3, "unused"

    const-string v4, "helper_init_enter"

    const-string v5, "helper_init_return"

    const-string v6, "loading_applied"

    const-string v7, "current_applied"

    const-string v8, "paused_applied"

    const-string v9, "helper_destroy_enter"

    const-string v10, "helper_destroy_return"

    const-string v11, "callback_received"

    const-string v12, "request_captured"

    const-string v13, "post_return"

    const-string v14, "bridge_enter"

    const-string v15, "bridge_return"

    const-string v16, "view_init_enter"

    const-string v17, "view_init_return"

    const-string v18, "view_pause_enter"

    const-string v19, "player_pause_return"

    const-string v20, "view_pause_return"

    const-string v21, "view_resume_enter"

    const-string v22, "player_resume_return"

    const-string v23, "view_resume_return"

    const-string v24, "view_destroy_enter"

    const-string v25, "player_destroy_return"

    const-string v26, "view_destroy_return"

    const-string v27, "focus_call"

    const-string v28, "focus_return"

    const-string v29, "surface_visibility_return"

    const-string v30, "page_attach"

    const-string v31, "page_detach"

    const-string v32, "page_request"

    const-string v33, "page_method_return"

    filled-new-array/range {v3 .. v35}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->stages:[Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$1;)V
    .registers 2

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;-><init>()V

    return-void
.end method
