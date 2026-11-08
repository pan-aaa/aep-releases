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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 27
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    .line 17
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    .line 18
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    .line 19
    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    .line 20
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    const-wide/16 v1, 0x1f40

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    .line 21
    const-string p1, ""

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    .line 28
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFocusable(Z)V

    .line 29
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setImportantForAccessibility(I)V

    .line 30
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 31
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->applyColors()V

    .line 32
    return-void
.end method

.method private applyColors()V
    .registers 4

    .line 105
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    const-string v1, "lyric_current_text_color"

    const v2, -0x291801

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->color(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 106
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    const-string v1, "lyric_normal_text_color"

    const v2, 0x72ffffff

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->color(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 107
    return-void
.end method

.method private color(Ljava/lang/String;I)I
    .registers 6

    .line 109
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 110
    if-nez p1, :cond_15

    :goto_14
    goto :goto_26

    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_25} :catch_27

    goto :goto_14

    :goto_26
    return p2

    .line 111
    :catch_27
    move-exception p1

    return p2
.end method

.method private drawableNow()Z
    .registers 2

    .line 100
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    .line 101
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 100
    :goto_15
    return v0
.end method


# virtual methods
.method clear()V
    .registers 5

    .line 53
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    const/4 v1, 0x0

    if-ltz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    move v0, v1

    .line 54
    :goto_8
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 55
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    const/4 v2, -0x1

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    .line 56
    const-string v2, ""

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    .line 57
    if-eqz v0, :cond_27

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 58
    :cond_27
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 116
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->applyColors()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 114
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->applyColors()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 115
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 118
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 119
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 61
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 62
    invoke-virtual {v0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 63
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v2

    if-eqz v2, :cond_15f

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ltz v2, :cond_15f

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_20

    goto/16 :goto_15f

    .line 64
    :cond_20
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40400000    # 3.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 65
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v4, v2

    const/high16 v5, 0x42080000    # 34.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 66
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v2

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 67
    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_64

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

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

    .line 68
    :cond_64
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->descent()F

    move-result v7

    add-float/2addr v6, v7

    div-float/2addr v6, v5

    sub-float/2addr v3, v6

    .line 69
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x41c00000    # 24.0f

    sub-float/2addr v6, v7

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 70
    neg-int v7, v4

    :goto_89
    if-gt v7, v4, :cond_152

    .line 71
    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    add-int/2addr v8, v7

    .line 72
    if-ltz v8, :cond_14a

    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-lt v8, v9, :cond_9c

    move v13, v5

    move v10, v6

    goto/16 :goto_14c

    .line 73
    :cond_9c
    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 74
    int-to-float v9, v7

    mul-float/2addr v9, v2

    add-float/2addr v9, v3

    .line 75
    if-nez v7, :cond_126

    .line 76
    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v10, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v10

    .line 77
    cmpg-float v11, v10, v6

    if-gtz v11, :cond_c3

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v11, v10

    div-float/2addr v11, v5

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v1, v8, v11, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move v13, v5

    move/from16 v18, v6

    goto :goto_123

    .line 79
    :cond_c3
    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iget-boolean v13, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v14, 0x0

    if-eqz v13, :cond_db

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    move v13, v5

    move/from16 v18, v6

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long v5, v16, v5

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    goto :goto_de

    :cond_db
    move v13, v5

    move/from16 v18, v6

    :goto_de
    add-long/2addr v11, v14

    .line 80
    long-to-float v5, v11

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    long-to-float v6, v11

    div-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 81
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v11

    .line 82
    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v12, v9

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x41400000    # 12.0f

    sub-float/2addr v14, v15

    move/from16 v16, v6

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->descent()F

    move-result v6

    add-float/2addr v6, v9

    add-float/2addr v6, v13

    invoke-virtual {v1, v15, v12, v14, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 83
    sub-float v10, v10, v18

    mul-float/2addr v10, v5

    sub-float/2addr v15, v10

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v1, v8, v15, v9, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 84
    invoke-virtual {v1, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 85
    iget-boolean v6, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v6, :cond_123

    cmpg-float v5, v5, v16

    if-gez v5, :cond_123

    const-wide/16 v5, 0x20

    invoke-virtual {v0, v0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 87
    :cond_123
    :goto_123
    move/from16 v10, v18

    goto :goto_14c

    .line 88
    :cond_126
    move v13, v5

    move/from16 v18, v6

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    move/from16 v10, v18

    invoke-static {v8, v5, v10, v6}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    .line 89
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v8, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v6, v8

    div-float/2addr v6, v13

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v6, v9, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_14c

    .line 72
    :cond_14a
    move v13, v5

    move v10, v6

    .line 70
    :goto_14c
    add-int/lit8 v7, v7, 0x1

    move v6, v10

    move v5, v13

    goto/16 :goto_89

    .line 92
    :cond_152
    const/16 v1, 0x11

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 93
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->frameDrawn(J)V

    .line 94
    return-void

    .line 63
    :cond_15f
    :goto_15f
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 121
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 122
    if-eqz p1, :cond_9

    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_c

    :cond_9
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 123
    :goto_c
    return-void
.end method

.method public run()V
    .registers 2

    .line 124
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    :cond_9
    return-void
.end method

.method setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 2

    .line 24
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

    .line 36
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 37
    invoke-interface/range {p1 .. p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 38
    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v14, v8, v14

    const/16 v16, 0x1

    if-nez v14, :cond_2f

    iget v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne v2, v14, :cond_2f

    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 v14, 0x0

    goto :goto_31

    :cond_2f
    :goto_2f
    move/from16 v14, v16

    .line 39
    :goto_31
    move/from16 v17, v14

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    move-wide/from16 v18, v14

    iget-boolean v14, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    move/from16 v20, v14

    const-wide/16 v14, 0x0

    if-eqz v20, :cond_48

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long v3, v11, v3

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    goto :goto_49

    :cond_48
    move-wide v3, v14

    :goto_49
    add-long v3, v18, v3

    .line 40
    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/16 v18, 0xfa

    cmp-long v3, v3, v18

    if-lez v3, :cond_59

    move/from16 v3, v16

    goto :goto_5a

    :cond_59
    const/4 v3, 0x0

    .line 41
    :goto_5a
    if-nez v17, :cond_62

    if-nez v3, :cond_62

    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eq v7, v4, :cond_6a

    .line 42
    :cond_62
    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iput-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    .line 44
    :cond_6a
    if-nez v17, :cond_83

    if-nez v3, :cond_83

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-ne v7, v3, :cond_83

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    if-ne v10, v3, :cond_83

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    if-ne v3, v1, :cond_83

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    cmp-long v3, p3, v3

    if-eqz v3, :cond_81

    goto :goto_83

    :cond_81
    const/4 v15, 0x0

    goto :goto_85

    :cond_83
    :goto_83
    move/from16 v15, v16

    .line 46
    :goto_85
    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lines:Ljava/util/List;

    iput v2, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iput-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    iput-boolean v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    .line 47
    const-wide/16 v1, 0x7530

    move-wide/from16 v3, p3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x9c4

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    iput-boolean v7, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    .line 48
    iput-object v13, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    .line 49
    if-eqz v15, :cond_a6

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 50
    :cond_a6
    return-void
.end method
