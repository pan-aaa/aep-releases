.class public final Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;
.super Landroid/view/View;
.source "SmallLyricView.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private anchorMs:J

.field private big:Z

.field private final current:Landroid/text/TextPaint;

.field private currentText:Ljava/lang/String;

.field private diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private durationMs:J

.field private elapsedMs:J

.field private epoch:J

.field private healthOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/netahome/dockcard/media/LyricHost;",
            ">;"
        }
    .end annotation
.end field

.field private healthRevision:J

.field private index:I

.field private lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final normal:Landroid/text/TextPaint;

.field private playing:Z

.field private statusPreview:Ljava/lang/String;

.field private statusText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    .line 16
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    .line 17
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    .line 18
    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    .line 19
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    const-wide/16 v1, 0x1f40

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    .line 20
    const-string p1, ""

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    .line 21
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    .line 22
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    .line 35
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFocusable(Z)V

    .line 36
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setImportantForAccessibility(I)V

    .line 37
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 38
    return-void
.end method

.method private drawableNow()Z
    .registers 2

    .line 137
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    .line 138
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 137
    :goto_15
    return v0
.end method


# virtual methods
.method clear()V
    .registers 5

    .line 60
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    const/4 v1, 0x0

    if-gez v0, :cond_10

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_10

    :cond_e
    move v0, v1

    goto :goto_11

    :cond_10
    :goto_10
    const/4 v0, 0x1

    .line 61
    :goto_11
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 62
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    const/4 v2, -0x1

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    .line 63
    const-string v2, ""

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    .line 64
    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 65
    :cond_34
    return-void
.end method

.method healthRevision()J
    .registers 3

    .line 27
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    return-wide v0
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 148
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 150
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 151
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 79
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 80
    invoke-virtual {v1, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 81
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v2

    if-nez v2, :cond_11

    return-void

    .line 82
    :cond_11
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v5, 0x42400000    # 48.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/4 v7, 0x0

    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v9, 0x40000000    # 2.0f

    if-nez v2, :cond_b7

    .line 83
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 84
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3c

    goto :goto_41

    :cond_3c
    mul-float/2addr v3, v2

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v8

    :goto_41
    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 85
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v6

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v5, v8}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 86
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 87
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v9

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->descent()F

    move-result v8

    add-float/2addr v5, v8

    div-float/2addr v5, v9

    sub-float/2addr v4, v5

    .line 88
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v8, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v5, v8

    div-float/2addr v5, v9

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0, v3, v5, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 89
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b6

    .line 90
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v6

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v5, v6, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 91
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 92
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    sub-float/2addr v5, v6

    div-float/2addr v5, v9

    add-float/2addr v4, v2

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0, v3, v5, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 95
    :cond_b6
    return-void

    .line 97
    :cond_b7
    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ltz v2, :cond_207

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-lt v2, v10, :cond_c7

    goto/16 :goto_207

    .line 98
    :cond_c7
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 99
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v2

    const/high16 v10, 0x42080000    # 34.0f

    invoke-static {v10, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 100
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    mul-float/2addr v3, v2

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 101
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_102

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    float-to-int v3, v3

    const/4 v5, 0x5

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 102
    :cond_102
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v9

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->descent()F

    move-result v8

    add-float/2addr v5, v8

    div-float/2addr v5, v9

    sub-float/2addr v3, v5

    .line 103
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v6

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 104
    neg-int v6, v4

    :goto_122
    if-gt v6, v4, :cond_1e0

    .line 105
    iget v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    add-int/2addr v7, v6

    .line 106
    if-ltz v7, :cond_1da

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lt v7, v8, :cond_134

    move v13, v9

    goto/16 :goto_1db

    .line 107
    :cond_134
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 108
    int-to-float v8, v6

    mul-float/2addr v8, v2

    add-float/2addr v8, v3

    .line 109
    if-nez v6, :cond_1ba

    .line 110
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v10, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v10

    .line 111
    cmpg-float v11, v10, v5

    if-gtz v11, :cond_159

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v11, v10

    div-float/2addr v11, v9

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0, v7, v11, v8, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move v13, v9

    goto :goto_1b9

    .line 113
    :cond_159
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iget-boolean v13, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v14, 0x0

    if-eqz v13, :cond_171

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    move v13, v9

    move/from16 v18, v10

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long v9, v16, v9

    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    goto :goto_174

    :cond_171
    move v13, v9

    move/from16 v18, v10

    :goto_174
    add-long/2addr v11, v14

    .line 114
    long-to-float v9, v11

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    long-to-float v10, v10

    div-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 115
    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    move-result v11

    .line 116
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v12, v8

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x41400000    # 12.0f

    sub-float/2addr v14, v15

    move/from16 v16, v10

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v10}, Landroid/text/TextPaint;->descent()F

    move-result v10

    add-float/2addr v10, v8

    add-float/2addr v10, v13

    invoke-virtual {v0, v15, v12, v14, v10}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 117
    sub-float v10, v18, v5

    mul-float/2addr v10, v9

    sub-float/2addr v15, v10

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0, v7, v15, v8, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 118
    invoke-virtual {v0, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 119
    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v7, :cond_1b9

    cmpg-float v7, v9, v16

    if-gez v7, :cond_1b9

    const-wide/16 v7, 0x20

    invoke-virtual {v1, v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 121
    :cond_1b9
    :goto_1b9
    goto :goto_1db

    .line 122
    :cond_1ba
    move v13, v9

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v7, v9, v5, v10}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    .line 123
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v10, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v10

    sub-float/2addr v9, v10

    div-float/2addr v9, v13

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0, v7, v9, v8, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1db

    .line 106
    :cond_1da
    move v13, v9

    .line 104
    :goto_1db
    add-int/lit8 v6, v6, 0x1

    move v9, v13

    goto/16 :goto_122

    .line 126
    :cond_1e0
    const/16 v0, 0x11

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 127
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->frameDrawn(J)V

    .line 128
    :try_start_1ec
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_1f2

    const/4 v0, 0x0

    goto :goto_1fa

    :cond_1f2
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 129
    :goto_1fa
    if-eqz v0, :cond_205

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    invoke-virtual {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawn(J)V
    :try_end_203
    .catchall {:try_start_1ec .. :try_end_203} :catchall_204

    goto :goto_205

    .line 130
    :catchall_204
    move-exception v0

    :cond_205
    :goto_205
    nop

    .line 131
    return-void

    .line 97
    :cond_207
    :goto_207
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 4

    .line 153
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 154
    :try_start_3
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_9

    const/4 v0, 0x0

    goto :goto_11

    :cond_9
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 155
    :goto_11
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->window(Lcom/hozonauto/netahome/dockcard/media/LyricHost;I)V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_19

    goto :goto_1a

    .line 156
    :catchall_19
    move-exception v0

    :cond_1a
    :goto_1a
    nop

    .line 157
    if-eqz p1, :cond_21

    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_24

    :cond_21
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 158
    :goto_24
    return-void
.end method

.method public run()V
    .registers 2

    .line 159
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    :cond_9
    return-void
.end method

.method setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    return-void
.end method

.method setFrame(Ljava/util/List;IJJZJZ)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJJZJZ)V"
        }
    .end annotation

    .line 42
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 43
    invoke-interface/range {p1 .. p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 44
    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    const/16 v16, 0x1

    if-eqz v14, :cond_37

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v14, v8, v14

    if-nez v14, :cond_37

    iget v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne v2, v14, :cond_37

    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_35

    goto :goto_37

    :cond_35
    const/4 v14, 0x0

    goto :goto_39

    :cond_37
    :goto_37
    move/from16 v14, v16

    .line 45
    :goto_39
    if-nez v14, :cond_43

    iget-object v15, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    if-eq v15, v1, :cond_40

    goto :goto_43

    :cond_40
    move/from16 v17, v14

    goto :goto_58

    :cond_43
    :goto_43
    move/from16 v17, v14

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    const-wide v18, 0x7fffffffffffffffL

    cmp-long v14, v14, v18

    if-gez v14, :cond_58

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    const-wide/16 v18, 0x1

    add-long v14, v14, v18

    iput-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 46
    :cond_58
    :goto_58
    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    move-wide/from16 v18, v14

    iget-boolean v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    move/from16 v20, v14

    const-wide/16 v14, 0x0

    if-eqz v20, :cond_6d

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long v3, v11, v3

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    goto :goto_6e

    :cond_6d
    move-wide v3, v14

    :goto_6e
    add-long v3, v18, v3

    .line 47
    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/16 v18, 0xfa

    cmp-long v3, v3, v18

    if-lez v3, :cond_7e

    move/from16 v3, v16

    goto :goto_7f

    :cond_7e
    const/4 v3, 0x0

    .line 48
    :goto_7f
    if-nez v17, :cond_87

    if-nez v3, :cond_87

    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eq v7, v4, :cond_8f

    .line 49
    :cond_87
    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iput-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    .line 51
    :cond_8f
    if-nez v17, :cond_a8

    if-nez v3, :cond_a8

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-ne v7, v3, :cond_a8

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    if-ne v10, v3, :cond_a8

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    if-ne v3, v1, :cond_a8

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    cmp-long v3, p3, v3

    if-eqz v3, :cond_a6

    goto :goto_a8

    :cond_a6
    const/4 v15, 0x0

    goto :goto_aa

    :cond_a8
    :goto_a8
    move/from16 v15, v16

    .line 53
    :goto_aa
    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    iput v2, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iput-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    iput-boolean v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    .line 54
    const-wide/16 v1, 0x7530

    move-wide/from16 v3, p3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x9c4

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    iput-boolean v7, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    .line 55
    iput-object v13, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    .line 56
    if-eqz v15, :cond_d1

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 57
    :cond_d1
    return-void
.end method

.method setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 3

    .line 29
    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    :cond_4
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object p1, v0

    :goto_a
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    .line 30
    return-void
.end method

.method setStatus(Ljava/lang/String;)V
    .registers 3

    .line 69
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    return-void
.end method

.method setStatus(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 74
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-gez v0, :cond_15

    return-void

    .line 75
    :cond_15
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 76
    return-void
.end method

.method setTextColors(II)V
    .registers 4

    .line 143
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    if-ne v0, p1, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    if-ne v0, p2, :cond_11

    return-void

    .line 144
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 145
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 146
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 147
    return-void
.end method
