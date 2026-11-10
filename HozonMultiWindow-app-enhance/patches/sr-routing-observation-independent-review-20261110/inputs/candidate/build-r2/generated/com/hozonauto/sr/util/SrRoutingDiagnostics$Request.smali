.class final Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;
.super Ljava/lang/Object;
.source "SrRoutingDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrRoutingDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final calls:Ljava/util/concurrent/atomic/AtomicInteger;

.field final events:Ljava/util/concurrent/atomic/AtomicInteger;

.field final id:I

.field final owner:I

.field final source:I


# direct methods
.method constructor <init>(III)V
    .registers 5

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->calls:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->events:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 273
    iput p1, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->id:I

    iput p2, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->source:I

    iput p3, p0, Lcom/hozonauto/sr/util/SrRoutingDiagnostics$Request;->owner:I

    return-void
.end method
