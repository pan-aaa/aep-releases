.class public abstract Lcom/github/penfeizhou/animation/FrameAnimationDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "FrameAnimationDrawable.java"

# interfaces
.implements Landroidx/vectordrawable/graphics/drawable/Animatable2Compat;
.implements Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Decoder:",
        "Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;",
        ">",
        "Landroid/graphics/drawable/Drawable;",
        "Landroidx/vectordrawable/graphics/drawable/Animatable2Compat;",
        "Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;"
    }
.end annotation


# instance fields
.field private final animationCallbacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;",
            ">;"
        }
    .end annotation
.end field

.field private autoPlay:Z

.field private bitmap:Landroid/graphics/Bitmap;

.field private final drawFilter:Landroid/graphics/DrawFilter;

.field private final frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TDecoder;"
        }
    .end annotation
.end field

.field private final matrix:Landroid/graphics/Matrix;

.field private noMeasure:Z

.field private final obtainedCallbacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable$Callback;",
            ">;>;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;

    return-void
.end method

.method private hookRecordCallbacks()V
    .locals 6

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 317
    invoke-virtual {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    .line 319
    iget-object v2, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->obtainedCallbacks:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    .line 320
    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable$Callback;

    if-nez v5, :cond_0

    .line 322
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    if-ne v5, v1, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    .line 327
    :cond_1
    invoke-interface {v5, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 331
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 332
    iget-object v4, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->obtainedCallbacks:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    if-nez v3, :cond_4

    .line 335
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->obtainedCallbacks:Ljava/util/Set;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4
    return-void
.end method

.method private innerStart()V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0, p0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->addRenderListener(Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;)V

    .line 139
    iget-boolean v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->autoPlay:Z

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->start()V

    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private innerStop()V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0, p0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->removeRenderListener(Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder$RenderListener;)V

    .line 159
    iget-boolean v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->autoPlay:Z

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->stop()V

    goto :goto_0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->stopIfNeeded()V

    :goto_0
    return-void
.end method


# virtual methods
.method public clearAnimationCallbacks()V
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->animationCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 173
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->drawFilter:Landroid/graphics/DrawFilter;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 177
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->bitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->matrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getCallback()Landroid/graphics/drawable/Drawable$Callback;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 312
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    return-object v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 272
    iget-boolean v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->noMeasure:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 276
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 260
    iget-boolean v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->noMeasure:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 264
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public invalidateSelf()V
    .locals 3

    .line 341
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 342
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->obtainedCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 343
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v1, :cond_0

    .line 344
    invoke-virtual {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v2

    if-eq v1, v2, :cond_0

    .line 345
    invoke-interface {v1, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public isRunning()Z
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->isRunning()Z

    move-result v0

    return v0
.end method

.method public registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
    .locals 1
    .param p1    # Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 284
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->animationCallbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setBounds(IIII)V
    .locals 1

    .line 182
    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 183
    iget-object p1, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->setDesiredSize(II)Z

    move-result p1

    .line 184
    iget-object p2, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->matrix:Landroid/graphics/Matrix;

    .line 185
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, 0x3f800000    # 1.0f

    mul-float/2addr p3, p4

    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getSampleSize()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p3, v0

    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    .line 186
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p4

    iget-object p4, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {p4}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getSampleSize()I

    move-result p4

    int-to-float p4, p4

    mul-float/2addr v0, p4

    iget-object p4, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {p4}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getBounds()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p4

    int-to-float p4, p4

    div-float/2addr v0, p4

    .line 184
    invoke-virtual {p2, p3, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    if-eqz p1, :cond_0

    .line 189
    iget-object p1, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    .line 190
    invoke-virtual {p1}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    iget-object p2, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {p2}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getSampleSize()I

    move-result p2

    div-int/2addr p1, p2

    iget-object p2, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    .line 191
    invoke-virtual {p2}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    iget-object p3, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {p3}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->getSampleSize()I

    move-result p3

    div-int/2addr p2, p3

    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 189
    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->bitmap:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setVisible(ZZ)Z
    .locals 1

    .line 242
    invoke-direct {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->hookRecordCallbacks()V

    .line 243
    iget-boolean v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->autoPlay:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 248
    invoke-virtual {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    .line 249
    invoke-direct {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->innerStart()V

    goto :goto_0

    .line 251
    :cond_0
    invoke-virtual {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 252
    invoke-direct {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->innerStop()V

    .line 255
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1
.end method

.method public start()V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->stop()V

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->frameSeqDecoder:Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;

    invoke-virtual {v0}, Lcom/github/penfeizhou/animation/decode/FrameSeqDecoder;->reset()V

    .line 130
    invoke-direct {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->innerStart()V

    return-void
.end method

.method public stop()V
    .locals 0

    .line 150
    invoke-direct {p0}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->innerStop()V

    return-void
.end method

.method public unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
    .locals 1
    .param p1    # Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 289
    iget-object v0, p0, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->animationCallbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
