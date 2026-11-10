.class public Lorg/libpag/PAGView;
.super Landroid/view/TextureView;
.source "SourceFile"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lorg/extra/tools/d;
.implements Lorg/libpag/PAGAnimator$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/libpag/PAGView$PAGViewListener;,
        Lorg/libpag/PAGView$PAGFlushListener;
    }
.end annotation


# instance fields
.field private a:Landroid/view/TextureView$SurfaceTextureListener;

.field private b:Lorg/libpag/PAGPlayer;

.field private c:Lorg/libpag/PAGSurface;

.field private d:Lorg/libpag/PAGAnimator;

.field private e:Ljava/lang/String;

.field private f:Z

.field private g:Landroid/opengl/EGLContext;

.field private h:Ljava/util/ArrayList;

.field private i:Ljava/util/ArrayList;

.field private j:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    .line 2
    iput-object p1, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    const/4 p1, 0x0

    .line 3
    iput-boolean p1, p0, Lorg/libpag/PAGView;->f:Z

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lorg/libpag/PAGView;->g:Landroid/opengl/EGLContext;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    .line 516
    iput-boolean p1, p0, Lorg/libpag/PAGView;->j:Z

    .line 517
    invoke-direct {p0}, Lorg/libpag/PAGView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/opengl/EGLContext;)V
    .registers 4

    .line 518
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    .line 519
    iput-object p1, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    const/4 p1, 0x0

    .line 520
    iput-boolean p1, p0, Lorg/libpag/PAGView;->f:Z

    const/4 v0, 0x0

    .line 521
    iput-object v0, p0, Lorg/libpag/PAGView;->g:Landroid/opengl/EGLContext;

    .line 537
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    .line 538
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    .line 1033
    iput-boolean p1, p0, Lorg/libpag/PAGView;->j:Z

    .line 1034
    iput-object p2, p0, Lorg/libpag/PAGView;->g:Landroid/opengl/EGLContext;

    .line 1035
    invoke-direct {p0}, Lorg/libpag/PAGView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 1036
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, ""

    .line 1037
    iput-object p1, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    const/4 p1, 0x0

    .line 1038
    iput-boolean p1, p0, Lorg/libpag/PAGView;->f:Z

    const/4 p2, 0x0

    .line 1039
    iput-object p2, p0, Lorg/libpag/PAGView;->g:Landroid/opengl/EGLContext;

    .line 1055
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    .line 1056
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    .line 1551
    iput-boolean p1, p0, Lorg/libpag/PAGView;->j:Z

    .line 1552
    invoke-direct {p0}, Lorg/libpag/PAGView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 1553
    invoke-direct {p0, p1, p2, p3}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, ""

    .line 1554
    iput-object p1, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    const/4 p1, 0x0

    .line 1555
    iput-boolean p1, p0, Lorg/libpag/PAGView;->f:Z

    const/4 p2, 0x0

    .line 1556
    iput-object p2, p0, Lorg/libpag/PAGView;->g:Landroid/opengl/EGLContext;

    .line 1572
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    .line 1573
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    .line 2068
    iput-boolean p1, p0, Lorg/libpag/PAGView;->j:Z

    .line 2069
    invoke-direct {p0}, Lorg/libpag/PAGView;->b()V

    return-void
.end method

.method static synthetic a(Lorg/libpag/PAGView;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    return-object p0
.end method

.method private a()V
    .registers 4

    .line 5
    iget-boolean v0, p0, Lorg/libpag/PAGView;->f:Z

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 6
    :goto_d
    iget-boolean v1, p0, Lorg/libpag/PAGView;->j:Z

    if-ne v1, v0, :cond_12

    return-void

    .line 9
    :cond_12
    iput-boolean v0, p0, Lorg/libpag/PAGView;->j:Z

    if-eqz v0, :cond_27

    .line 11
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    iget-object v1, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v1}, Lorg/libpag/PAGPlayer;->duration()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    .line 12
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->update()V

    goto :goto_2e

    .line 14
    :cond_27
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    :goto_2e
    return-void
.end method

.method private synthetic a(Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V
    .registers 3

    .line 2
    invoke-virtual {p0, p1}, Lorg/libpag/PAGView;->setPath(Ljava/lang/String;)Z

    if-eqz p2, :cond_10

    .line 4
    iget-object p1, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {p1}, Lorg/libpag/PAGPlayer;->getComposition()Lorg/libpag/PAGComposition;

    move-result-object p1

    check-cast p1, Lorg/libpag/PAGFile;

    invoke-interface {p2, p1}, Lorg/libpag/PAGFile$LoadListener;->onLoad(Lorg/libpag/PAGFile;)V

    :cond_10
    return-void
.end method

.method private b()V
    .registers 2

    .line 1
    invoke-static {}, Lorg/extra/tools/b;->a()Lorg/extra/tools/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/extra/tools/b;->a(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/TextureView;->setOpaque(Z)V

    .line 3
    new-instance v0, Lorg/libpag/PAGPlayer;

    invoke-direct {v0}, Lorg/libpag/PAGPlayer;-><init>()V

    iput-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    .line 4
    invoke-virtual {p0, p0}, Lorg/libpag/PAGView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/libpag/PAGAnimator;->a(Landroid/content/Context;Lorg/libpag/PAGAnimator$Listener;)Lorg/libpag/PAGAnimator;

    move-result-object v0

    iput-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    return-void
.end method

.method private c()V
    .registers 2

    .line 1
    new-instance v0, Lorg/libpag/PAGView$a;

    invoke-direct {v0, p0}, Lorg/libpag/PAGView$a;-><init>(Lorg/libpag/PAGView;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static synthetic lambda$FuF5gykMzV9RW0VvSz8p1AGOp6c(Lorg/libpag/PAGView;Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/libpag/PAGView;->a(Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V

    return-void
.end method


# virtual methods
.method public addListener(Lorg/libpag/PAGView$PAGViewListener;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public addPAGFlushListener(Lorg/libpag/PAGView$PAGFlushListener;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public cacheEnabled()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->cacheEnabled()Z

    move-result v0

    return v0
.end method

.method public cacheScale()F
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->cacheScale()F

    move-result v0

    return v0
.end method

.method public currentFrame()J
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->currentFrame()J

    move-result-wide v0

    return-wide v0
.end method

.method public duration()J
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->duration()J

    move-result-wide v0

    return-wide v0
.end method

.method public flush()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->flush()Z

    move-result v0

    return v0
.end method

.method public freeCache()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-eqz v0, :cond_7

    .line 2
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->freeCache()V

    :cond_7
    return-void
.end method

.method public getBounds(Lorg/libpag/PAGLayer;)Landroid/graphics/RectF;
    .registers 3

    if-eqz p1, :cond_9

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->getBounds(Lorg/libpag/PAGLayer;)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1

    .line 3
    :cond_9
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    return-object p1
.end method

.method public getComposition()Lorg/libpag/PAGComposition;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->getComposition()Lorg/libpag/PAGComposition;

    move-result-object v0

    return-object v0
.end method

.method public getLayersUnderPoint(FF)[Lorg/libpag/PAGLayer;
    .registers 4

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1, p2}, Lorg/libpag/PAGPlayer;->getLayersUnderPoint(FF)[Lorg/libpag/PAGLayer;

    move-result-object p1

    return-object p1
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getProgress()D
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->getProgress()D

    move-result-wide v0

    return-wide v0
.end method

.method public isPlaying()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->isRunning()Z

    move-result v0

    return v0
.end method

.method public isSync()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->isSync()Z

    move-result v0

    return v0
.end method

.method public makeSnapshot()Landroid/graphics/Bitmap;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-eqz v0, :cond_9

    .line 2
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->makeSnapshot()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public matrix()Landroid/graphics/Matrix;
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->matrix()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0
.end method

.method public maxFrameRate()F
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->maxFrameRate()F

    move-result v0

    return v0
.end method

.method public onAnimationCancel(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGView$PAGViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGView$PAGViewListener;->onAnimationCancel(Lorg/libpag/PAGView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationEnd(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGView$PAGViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGView$PAGViewListener;->onAnimationEnd(Lorg/libpag/PAGView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationRepeat(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGView$PAGViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGView$PAGViewListener;->onAnimationRepeat(Lorg/libpag/PAGView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationStart(Lorg/libpag/PAGAnimator;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGView$PAGViewListener;

    .line 5
    invoke-interface {v0, p0}, Lorg/libpag/PAGView$PAGViewListener;->onAnimationStart(Lorg/libpag/PAGView;)V

    goto :goto_d

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    .line 6
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public onAnimationUpdate(Lorg/libpag/PAGAnimator;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {p1}, Lorg/libpag/PAGAnimator;->progress()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/libpag/PAGPlayer;->setProgress(D)V

    .line 2
    monitor-enter p0

    .line 3
    :try_start_a
    iget-boolean v0, p0, Lorg/libpag/PAGView;->f:Z

    if-nez v0, :cond_10

    .line 4
    monitor-exit p0

    return-void

    .line 6
    :cond_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_58

    .line 7
    iget-boolean v0, p0, Lorg/libpag/PAGView;->j:Z

    if-eqz v0, :cond_1e

    .line 8
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->duration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    .line 10
    :cond_1e
    invoke-virtual {p0}, Lorg/libpag/PAGView;->flush()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 12
    invoke-direct {p0}, Lorg/libpag/PAGView;->c()V

    .line 15
    :cond_27
    monitor-enter p0

    .line 16
    :try_start_28
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 17
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_55

    .line 18
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_34
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/libpag/PAGView$PAGViewListener;

    .line 19
    invoke-interface {v0, p0}, Lorg/libpag/PAGView$PAGViewListener;->onAnimationUpdate(Lorg/libpag/PAGView;)V

    goto :goto_34

    .line 21
    :cond_44
    iget-object p1, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_54

    .line 22
    new-instance p1, Lorg/libpag/PAGView$c;

    invoke-direct {p1, p0}, Lorg/libpag/PAGView$c;-><init>(Lorg/libpag/PAGView;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_54
    return-void

    :catchall_55
    move-exception p1

    .line 23
    :try_start_56
    monitor-exit p0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_55

    throw p1

    :catchall_58
    move-exception p1

    .line 24
    :try_start_59
    monitor-exit p0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    throw p1
.end method

.method protected onAttachedToWindow()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lorg/libpag/PAGView;->f:Z

    .line 2
    invoke-super {p0}, Landroid/view/TextureView;->onAttachedToWindow()V

    .line 3
    invoke-direct {p0}, Lorg/libpag/PAGView;->a()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lorg/libpag/PAGView;->f:Z

    .line 2
    invoke-super {p0}, Landroid/view/TextureView;->onDetachedFromWindow()V

    .line 3
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-eqz v0, :cond_10

    .line 4
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->release()V

    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    .line 7
    :cond_10
    invoke-direct {p0}, Lorg/libpag/PAGView;->a()V

    return-void
.end method

.method public onResume()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Lorg/libpag/PAGView;->j:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x4

    .line 2
    invoke-virtual {p0, v0}, Lorg/libpag/PAGView;->setVisibility(I)V

    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0, v0}, Lorg/libpag/PAGView;->setVisibility(I)V

    :cond_c
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-eqz v0, :cond_a

    .line 2
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->release()V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    .line 5
    :cond_a
    iget-object v0, p0, Lorg/libpag/PAGView;->g:Landroid/opengl/EGLContext;

    invoke-static {p1, v0}, Lorg/libpag/PAGSurface;->FromSurfaceTexture(Landroid/graphics/SurfaceTexture;Landroid/opengl/EGLContext;)Lorg/libpag/PAGSurface;

    move-result-object v0

    iput-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    .line 6
    iget-object v1, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v1, v0}, Lorg/libpag/PAGPlayer;->setSurface(Lorg/libpag/PAGSurface;)V

    .line 7
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-nez v0, :cond_1c

    return-void

    .line 10
    :cond_1c
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->clearAll()Z

    .line 11
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->update()V

    .line 12
    iget-object v0, p0, Lorg/libpag/PAGView;->a:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v0, :cond_2b

    .line 13
    invoke-interface {v0, p1, p2, p3}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V

    :cond_2b
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/libpag/PAGPlayer;->setSurface(Lorg/libpag/PAGSurface;)V

    .line 2
    iget-object v0, p0, Lorg/libpag/PAGView;->a:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v0, :cond_d

    .line 3
    invoke-interface {v0, p1}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    .line 5
    :cond_d
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-eqz v0, :cond_14

    .line 6
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->freeCache()V

    .line 10
    :cond_14
    new-instance v0, Lorg/libpag/PAGView$b;

    invoke-direct {v0, p0, p1}, Lorg/libpag/PAGView$b;-><init>(Lorg/libpag/PAGView;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x0

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 5

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    if-eqz v0, :cond_11

    .line 2
    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->updateSize()V

    .line 3
    iget-object v0, p0, Lorg/libpag/PAGView;->c:Lorg/libpag/PAGSurface;

    invoke-virtual {v0}, Lorg/libpag/PAGSurface;->clearAll()Z

    .line 4
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->update()V

    .line 6
    :cond_11
    iget-object v0, p0, Lorg/libpag/PAGView;->a:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v0, :cond_18

    .line 7
    invoke-interface {v0, p1, p2, p3}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    :cond_18
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->a:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0, p1}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V

    :cond_7
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/view/TextureView;->onVisibilityAggregated(Z)V

    .line 2
    invoke-direct {p0}, Lorg/libpag/PAGView;->a()V

    return-void
.end method

.method public pause()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->cancel()V

    return-void
.end method

.method public play()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->prepare()V

    .line 2
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->a()V

    return-void
.end method

.method public removeListener(Lorg/libpag/PAGView$PAGViewListener;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/PAGView;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 3
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public removePAGFlushListener(Lorg/libpag/PAGView$PAGFlushListener;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lorg/libpag/PAGView;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 3
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public repeatCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->repeatCount()I

    move-result v0

    return v0
.end method

.method public scaleMode()I
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->scaleMode()I

    move-result v0

    return v0
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_b

    if-eqz p1, :cond_b

    .line 2
    invoke-super {p0, p1}, Landroid/view/TextureView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_b
    return-void
.end method

.method public setCacheEnabled(Z)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setCacheEnabled(Z)V

    return-void
.end method

.method public setCacheScale(F)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setCacheScale(F)V

    return-void
.end method

.method public setComposition(Lorg/libpag/PAGComposition;)V
    .registers 4

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    .line 2
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setComposition(Lorg/libpag/PAGComposition;)V

    .line 3
    iget-object p1, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->getProgress()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/libpag/PAGAnimator;->setProgress(D)V

    .line 4
    iget-boolean p1, p0, Lorg/libpag/PAGView;->j:Z

    if-eqz p1, :cond_22

    .line 5
    iget-object p1, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->duration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/libpag/PAGAnimator;->setDuration(J)V

    :cond_22
    return-void
.end method

.method public setMatrix(Landroid/graphics/Matrix;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public setMaxFrameRate(F)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setMaxFrameRate(F)V

    return-void
.end method

.method public setPath(Ljava/lang/String;)Z
    .registers 4

    if-eqz p1, :cond_1d

    const-string v0, "assets://"

    .line 1
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/libpag/PAGFile;->Load(Landroid/content/res/AssetManager;Ljava/lang/String;)Lorg/libpag/PAGFile;

    move-result-object v0

    goto :goto_21

    .line 4
    :cond_1d
    invoke-static {p1}, Lorg/libpag/PAGFile;->Load(Ljava/lang/String;)Lorg/libpag/PAGFile;

    move-result-object v0

    .line 6
    :goto_21
    invoke-virtual {p0, v0}, Lorg/libpag/PAGView;->setComposition(Lorg/libpag/PAGComposition;)V

    .line 7
    iput-object p1, p0, Lorg/libpag/PAGView;->e:Ljava/lang/String;

    if-eqz v0, :cond_2a

    const/4 p1, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p1, 0x0

    :goto_2b
    return p1
.end method

.method public setPathAsync(Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V
    .registers 4

    .line 1
    new-instance v0, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;

    invoke-direct {v0, p0, p1, p2}, Lorg/libpag/-$$Lambda$PAGView$FuF5gykMzV9RW0VvSz8p1AGOp6c;-><init>(Lorg/libpag/PAGView;Ljava/lang/String;Lorg/libpag/PAGFile$LoadListener;)V

    invoke-static {v0}, Lorg/libpag/NativeTask;->Run(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setProgress(D)V
    .registers 5

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1, p2}, Lorg/libpag/PAGPlayer;->setProgress(D)V

    .line 2
    iget-object p1, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    iget-object p2, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {p2}, Lorg/libpag/PAGPlayer;->getProgress()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lorg/libpag/PAGAnimator;->setProgress(D)V

    .line 4
    iget-object p1, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {p1}, Lorg/libpag/PAGAnimator;->update()V

    return-void
.end method

.method public setRepeatCount(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGAnimator;->setRepeatCount(I)V

    return-void
.end method

.method public setScaleMode(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setScaleMode(I)V

    return-void
.end method

.method public setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V
    .registers 2

    if-ne p1, p0, :cond_6

    .line 1
    invoke-super {p0, p1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    goto :goto_8

    .line 3
    :cond_6
    iput-object p1, p0, Lorg/libpag/PAGView;->a:Landroid/view/TextureView$SurfaceTextureListener;

    :goto_8
    return-void
.end method

.method public setSync(Z)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGAnimator;->setSync(Z)V

    return-void
.end method

.method public setUseDiskCache(Z)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setUseDiskCache(Z)V

    return-void
.end method

.method public setVideoEnabled(Z)V
    .registers 3

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0, p1}, Lorg/libpag/PAGPlayer;->setVideoEnabled(Z)V

    return-void
.end method

.method public setVisibility(I)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/view/TextureView;->setVisibility(I)V

    .line 5
    invoke-direct {p0}, Lorg/libpag/PAGView;->a()V

    return-void
.end method

.method public stop()V
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->d:Lorg/libpag/PAGAnimator;

    invoke-virtual {v0}, Lorg/libpag/PAGAnimator;->cancel()V

    return-void
.end method

.method public useDiskCache()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->useDiskCache()Z

    move-result v0

    return v0
.end method

.method public videoEnabled()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lorg/libpag/PAGView;->b:Lorg/libpag/PAGPlayer;

    invoke-virtual {v0}, Lorg/libpag/PAGPlayer;->videoEnabled()Z

    move-result v0

    return v0
.end method
