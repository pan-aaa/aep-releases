.class final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SrSlot"
.end annotation


# instance fields
.field final action:[I

.field final bits:[I

.field final detail:[I

.field epoch:I

.field final id:I

.field final lastEpoch:[I

.field final length:[I

.field final object:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field positionOperations:I

.field final seen:[Z

.field stateBits:I

.field final time:[J

.field final value:[I


# direct methods
.method constructor <init>(Ljava/lang/Object;I)V
    .registers 5

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 362
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->stateBits:I

    .line 363
    const/16 v0, 0x21

    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->seen:[Z

    .line 364
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->time:[J

    .line 365
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->action:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->value:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->length:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->bits:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->detail:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->lastEpoch:[I

    .line 367
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->object:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrSlot;->id:I

    return-void
.end method
