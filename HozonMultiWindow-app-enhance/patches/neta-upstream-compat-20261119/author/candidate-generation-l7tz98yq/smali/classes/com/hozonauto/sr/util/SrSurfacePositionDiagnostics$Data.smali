.class final Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;
.super Ljava/lang/Object;
.source "SrSurfacePositionDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Data"
.end annotation


# instance fields
.field active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

.field final cap:[B

.field final clip:Landroid/graphics/Rect;

.field failures:I

.field final fields:[Ljava/lang/reflect/Field;

.field final handler:Landroid/os/Handler;

.field final location:[I

.field final matrix:[F

.field final names:[Ljava/lang/String;

.field volatile pending:Z

.field pendingDropped:I

.field rows:I

.field searchTruncated:Z

.field final values:[J

.field walk:I


# direct methods
.method private constructor <init>()V
    .registers 13

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    const/16 v0, 0x400

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->values:[J

    .line 249
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->location:[I

    .line 250
    const/16 v0, 0x9

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->matrix:[F

    .line 251
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->clip:Landroid/graphics/Rect;

    .line 252
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->handler:Landroid/os/Handler;

    .line 253
    const-string v10, "mHaveFrame"

    const-string v11, "mRtReleaseSurfaces"

    const-string v3, "mScreenRect"

    const-string v4, "mRTLastReportedPosition"

    const-string v5, "mRtHandlingPositionUpdates"

    const-string v6, "mWindowSpaceLeft"

    const-string v7, "mWindowSpaceTop"

    const-string v8, "mSurfaceWidth"

    const-string v9, "mSurfaceHeight"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->names:[Ljava/lang/String;

    .line 255
    new-array v1, v0, [Ljava/lang/reflect/Field;

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->fields:[Ljava/lang/reflect/Field;

    .line 256
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->cap:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$1;)V
    .registers 2

    .line 247
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;-><init>()V

    return-void
.end method
