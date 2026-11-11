.class final Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;
.super Ljava/lang/Object;
.source "SrSurfacePositionDiagnostics.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Window"
.end annotation


# instance fields
.field coalesced:I

.field draws:I

.field extraCaptured:Z

.field layoutCaptured:Z

.field observer:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewTreeObserver;",
            ">;"
        }
    .end annotation
.end field

.field final owner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final scope:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final target:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/SurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field final token:J


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/SurfaceView;Landroid/view/View;J)V
    .registers 7

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 273
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->owner:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->target:Ljava/lang/ref/WeakReference;

    .line 274
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->scope:Ljava/lang/ref/WeakReference;

    iput-wide p4, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->token:J

    .line 275
    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 11

    .line 278
    const/4 v1, 0x1

    :try_start_1
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$100()Z

    move-result v0

    if-nez v0, :cond_8

    return v1

    .line 279
    :cond_8
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$200()Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    move-result-object v2

    .line 280
    if-eqz v2, :cond_3b

    iget-object v0, v2, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;->active:Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;

    if-ne v0, p0, :cond_3b

    .line 281
    iget v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->draws:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->draws:I

    .line 282
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->scope:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/view/View;

    iget v0, p0, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->draws:I
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_3d

    if-ne v0, v1, :cond_26

    const/4 v0, 0x6

    goto :goto_27

    :cond_26
    const/4 v0, 0x7

    :goto_27
    move v5, v0

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object v3, p0

    :try_start_2d
    invoke-static/range {v2 .. v9}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$300(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;Landroid/view/View;IIIII)V

    .line 283
    iget v0, v3, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;->draws:I

    const/4 v4, 0x2

    if-lt v0, v4, :cond_3c

    invoke-static {v2, p0, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$400(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    :try_end_38
    .catchall {:try_start_2d .. :try_end_38} :catchall_39

    goto :goto_3c

    .line 285
    :catchall_39
    move-exception v0

    goto :goto_3f

    .line 280
    :cond_3b
    move-object v3, p0

    .line 285
    :cond_3c
    :goto_3c
    goto :goto_42

    :catchall_3d
    move-exception v0

    move-object v3, p0

    :goto_3f
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$500()V

    .line 286
    :goto_42
    return v1
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 292
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    .line 294
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$100()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$200()Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    move-result-object p1

    if-eqz p1, :cond_11

    const/4 v0, 0x3

    invoke-static {p1, p0, v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$400(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 295
    :cond_11
    goto :goto_16

    :catchall_12
    move-exception p1

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$500()V

    .line 296
    :goto_16
    return-void
.end method

.method public run()V
    .registers 3

    .line 289
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$100()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$200()Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;

    move-result-object v0

    if-eqz v0, :cond_11

    const/4 v1, 0x2

    invoke-static {v0, p0, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$400(Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Data;Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics$Window;I)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 290
    :cond_11
    goto :goto_16

    :catchall_12
    move-exception v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->access$500()V

    .line 291
    :goto_16
    return-void
.end method
