.class public final Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;
.super Landroid/view/View;
.source "SmallLyricView.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final REVISIONS:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field private anchorMs:J

.field private big:Z

.field private count:I

.field private final current:Landroid/text/TextPaint;

.field private currentText:Ljava/lang/String;

.field private diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

.field private diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field private durationMs:J

.field private elapsedMs:J

.field private epoch:J

.field private geometryChanged:Z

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

.field private identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

.field private index:I

.field private lastDrawRevision:J

.field private final mergedPositions:[F

.field private final normal:Landroid/text/TextPaint;

.field private normalTransition:Z

.field private oldCount:I

.field private final oldPositions:[F

.field private final oldRows:[I

.field private playing:Z

.field private final positions:[I

.field private rest:Z

.field private final rows:[I

.field private statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

.field private statusPreview:Ljava/lang/String;

.field private statusText:Ljava/lang/String;

.field private transition:Z

.field private transitionAt:J

.field private visibleHalf:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->REVISIONS:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 54
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance p1, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    .line 21
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    .line 24
    const/4 p1, 0x5

    new-array v1, p1, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    new-array v1, p1, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    new-array v1, p1, [I

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    .line 25
    new-array v1, p1, [F

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->mergedPositions:[F

    .line 27
    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    .line 28
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    const-wide/16 v3, 0x1f40

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    .line 29
    const-string p1, ""

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    .line 30
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    .line 31
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    .line 33
    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lastDrawRevision:J

    .line 55
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setFocusable(Z)V

    .line 56
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setImportantForAccessibility(I)V

    .line 57
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 58
    return-void
.end method

.method private buildWindow()V
    .registers 8

    .line 108
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->half()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    .line 109
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_98

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ltz v0, :cond_98

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_21

    goto/16 :goto_98

    .line 110
    :cond_21
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v0, :cond_50

    .line 111
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    neg-int v0, v0

    :goto_28
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    if-gt v0, v1, :cond_97

    .line 112
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    add-int/2addr v1, v0

    .line 113
    if-ltz v1, :cond_4d

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4d

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    aput v1, v2, v3

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    aput v0, v1, v2

    .line 111
    :cond_4d
    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 116
    :cond_50
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    .line 117
    const/4 v2, 0x1

    move v3, v2

    :goto_56
    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    if-gt v3, v4, :cond_97

    .line 118
    const/4 v4, -0x1

    if-gez v0, :cond_5f

    move v0, v4

    goto :goto_65

    :cond_5f
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5, v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v0

    .line 119
    :goto_65
    if-gez v1, :cond_69

    move v1, v4

    goto :goto_6f

    :cond_69
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v4, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v1

    .line 120
    :goto_6f
    if-ltz v0, :cond_82

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    aput v0, v4, v5

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    neg-int v6, v3

    aput v6, v4, v5

    .line 121
    :cond_82
    if-ltz v1, :cond_94

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    aput v1, v4, v5

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    aput v3, v4, v5

    .line 117
    :cond_94
    add-int/lit8 v3, v3, 0x1

    goto :goto_56

    .line 124
    :cond_97
    return-void

    .line 109
    :cond_98
    :goto_98
    return-void
.end method

.method private cancelTransition()V
    .registers 2

    .line 125
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    return-void
.end method

.method private drawRow(Landroid/graphics/Canvas;IFFFZ)V
    .registers 21

    .line 221
    move-object v0, p1

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v4

    move/from16 v5, p2

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 222
    const/high16 v5, 0x40000000    # 2.0f

    if-eqz p6, :cond_80

    .line 223
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    .line 224
    cmpg-float v7, v6, v2

    if-gtz v7, :cond_30

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v6

    div-float/2addr v2, v5

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {p1, v4, v2, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7f

    .line 226
    :cond_30
    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iget-boolean v9, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v10, 0x0

    if-eqz v9, :cond_47

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    move v9, v5

    move/from16 p2, v6

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long/2addr v12, v5

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    goto :goto_4a

    :cond_47
    move v9, v5

    move/from16 p2, v6

    :goto_4a
    add-long/2addr v7, v10

    .line 227
    long-to-float v5, v7

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    long-to-float v6, v6

    div-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 228
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->ascent()F

    move-result v7

    add-float/2addr v7, v1

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v3

    iget-object v10, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v10}, Landroid/text/TextPaint;->descent()F

    move-result v10

    add-float/2addr v10, v1

    add-float/2addr v10, v9

    invoke-virtual {p1, v3, v7, v8, v10}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 229
    sub-float v2, p2, v2

    mul-float/2addr v2, v5

    sub-float v2, v3, v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {p1, v4, v2, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 231
    :goto_7f
    goto :goto_9f

    .line 232
    :cond_80
    move v9, v5

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v3, v2, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 233
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    sub-float/2addr v3, v4

    div-float/2addr v3, v9

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 235
    :goto_9f
    return-void
.end method

.method private drawableNow()Z
    .registers 2

    .line 246
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    .line 247
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 246
    :goto_15
    return v0
.end method

.method private drawn(I)V
    .registers 11

    .line 237
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lastDrawRevision:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lastDrawRevision:J

    .line 238
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    goto :goto_16

    :cond_14
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    :goto_16
    move-object v1, v0

    .line 239
    if-eqz v1, :cond_27

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-boolean v8, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    const/16 v2, 0x38

    const/16 v3, 0xb

    move v4, p1

    invoke-virtual/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 240
    :cond_27
    return-void
.end method

.method private static find([III)I
    .registers 5

    .line 218
    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_b

    aget v1, p0, v0

    if-ne v1, p2, :cond_8

    return v0

    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    const/4 p0, -0x1

    return p0
.end method

.method private half()I
    .registers 4

    .line 104
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 105
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_2b

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_2b

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    float-to-int v0, v1

    const/4 v1, 0x5

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_2b
    return v2
.end method

.method private static nextRevision()J
    .registers 5

    .line 16
    nop

    :cond_1
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->REVISIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v0, v2

    if-nez v2, :cond_13

    const-wide/16 v0, 0x0

    return-wide v0

    .line 17
    :cond_13
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->REVISIONS:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v3, 0x1

    add-long/2addr v3, v0

    invoke-virtual {v2, v0, v1, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 18
    return-wide v3
.end method


# virtual methods
.method cancelMotion()V
    .registers 2

    .line 126
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    return-void
.end method

.method clear()V
    .registers 2

    .line 127
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    return-void
.end method

.method clear(I)V
    .registers 13

    .line 129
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

    .line 130
    :goto_11
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 131
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v2, :cond_1c

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    :goto_1a
    move-object v3, v2

    goto :goto_26

    :cond_1c
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    goto :goto_1a

    :cond_23
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    goto :goto_1a

    .line 132
    :goto_26
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    const/4 v4, -0x1

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    .line 133
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 134
    const-string v2, ""

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    .line 135
    if-eqz v0, :cond_53

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 136
    :cond_53
    if-eqz v3, :cond_65

    .line 137
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 138
    if-eqz v0, :cond_65

    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/16 v4, 0x37

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v3 .. v10}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 140
    :cond_65
    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 141
    :cond_6a
    return-void
.end method

.method healthRevision()J
    .registers 3

    .line 37
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    return-wide v0
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 257
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 259
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 260
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 163
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 164
    invoke-virtual {v1, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 165
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x5

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    return-void

    .line 166
    :cond_15
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_1c

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    goto :goto_1e

    :cond_1c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 167
    :goto_1e
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v3, :cond_2a

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3d

    :cond_2a
    if-eqz v0, :cond_3d

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v3, :cond_38

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 168
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 169
    :cond_38
    const/4 v0, 0x7

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    return-void

    .line 171
    :cond_3d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v5, 0x42400000    # 48.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/4 v7, 0x0

    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v9, 0x40000000    # 2.0f

    if-nez v0, :cond_f1

    .line 172
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 173
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_68

    goto :goto_6d

    :cond_68
    mul-float/2addr v3, v0

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v8

    :goto_6d
    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 174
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

    .line 175
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 176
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

    .line 177
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v8, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v5, v8

    div-float/2addr v5, v9

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v2, v3, v5, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 178
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e2

    .line 179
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

    .line 180
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 181
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v6, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    sub-float/2addr v5, v6

    div-float/2addr v5, v9

    add-float/2addr v4, v0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v2, v3, v5, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 184
    :cond_e2
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ec

    const/4 v0, 0x3

    goto :goto_ed

    :cond_ec
    const/4 v0, 0x4

    :goto_ed
    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawn(I)V

    .line 185
    return-void

    .line 187
    :cond_f1
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_293

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ltz v0, :cond_293

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v10}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-lt v0, v10, :cond_109

    goto/16 :goto_293

    .line 188
    :cond_109
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 189
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v0

    const/high16 v10, 0x42080000    # 34.0f

    invoke-static {v10, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 190
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    mul-float/2addr v3, v0

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 191
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v9

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v9

    sub-float v8, v3, v4

    .line 192
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v6

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 193
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    const-wide/16 v9, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_169

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitionAt:J

    sub-long/2addr v6, v11

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-float v3, v6

    const/high16 v6, 0x43340000    # 180.0f

    div-float/2addr v3, v6

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    move v11, v3

    goto :goto_16a

    :cond_169
    move v11, v4

    .line 194
    :goto_16a
    cmpl-float v3, v11, v4

    if-ltz v3, :cond_171

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    .line 195
    :cond_171
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v12

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v4

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v13, v3, v4}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 196
    move v14, v13

    :goto_182
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    const/4 v15, 0x1

    if-ge v14, v3, :cond_1dc

    .line 197
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v7, v7, v14

    invoke-static {v3, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->find([III)I

    move-result v3

    .line 198
    if-ltz v3, :cond_19a

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    aget v3, v4, v3

    goto :goto_1a0

    :cond_19a
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v3, v3, v14

    add-int/2addr v3, v15

    int-to-float v3, v3

    .line 199
    :goto_1a0
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v4, :cond_1ad

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v4, v4, v14

    int-to-float v4, v4

    sub-float/2addr v4, v3

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    goto :goto_1b2

    :cond_1ad
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v3, v3, v14

    int-to-float v3, v3

    .line 200
    :goto_1b2
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v4, v4, v14

    mul-float/2addr v3, v0

    add-float/2addr v3, v8

    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v7, :cond_1ce

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v7, v7, v14

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne v7, v6, :cond_1ce

    iget-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v6, :cond_1cc

    iget-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    if-nez v6, :cond_1ce

    :cond_1cc
    move v7, v15

    goto :goto_1cf

    :cond_1ce
    move v7, v13

    :goto_1cf
    move v6, v4

    move v4, v3

    move v3, v6

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawRow(Landroid/graphics/Canvas;IFFFZ)V

    .line 196
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p1

    goto :goto_182

    .line 203
    :cond_1dc
    const/high16 v6, 0x41400000    # 12.0f

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v2, :cond_20c

    :goto_1e2
    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    if-ge v13, v2, :cond_20c

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    aget v4, v4, v13

    invoke-static {v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->find([III)I

    move-result v2

    if-gez v2, :cond_207

    .line 204
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    aget v3, v2, v13

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    aget v2, v2, v13

    sub-float/2addr v2, v11

    mul-float/2addr v2, v0

    add-float v4, v8, v2

    const/4 v7, 0x0

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawRow(Landroid/graphics/Canvas;IFFFZ)V

    goto :goto_209

    .line 203
    :cond_207
    move-object/from16 v2, p1

    :goto_209
    add-int/lit8 v13, v13, 0x1

    goto :goto_1e2

    :cond_20c
    move-object/from16 v2, p1

    .line 205
    invoke-virtual {v2, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 206
    const/16 v0, 0x11

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 207
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v0, :cond_233

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_233

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v0, :cond_22c

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    if-nez v0, :cond_233

    :cond_22c
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    invoke-static {v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->frameDrawn(JLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    .line 208
    :cond_233
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-eqz v0, :cond_238

    const/4 v15, 0x2

    :cond_238
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawn(I)V

    .line 209
    :try_start_23b
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_241

    const/4 v0, 0x0

    goto :goto_249

    :cond_241
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 210
    :goto_249
    if-eqz v0, :cond_254

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    invoke-virtual {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawn(J)V
    :try_end_252
    .catchall {:try_start_23b .. :try_end_252} :catchall_253

    goto :goto_254

    .line 211
    :catchall_253
    move-exception v0

    :cond_254
    :goto_254
    nop

    .line 212
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v0, :cond_266

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long/2addr v6, v11

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    :cond_266
    add-long/2addr v2, v9

    .line 213
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v0, :cond_292

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-nez v0, :cond_28d

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v0, :cond_292

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_292

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, v5

    if-lez v0, :cond_292

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_292

    .line 214
    :cond_28d
    const-wide/16 v2, 0x20

    invoke-virtual {v1, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 215
    :cond_292
    return-void

    .line 187
    :cond_293
    :goto_293
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 269
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 270
    if-lez p1, :cond_f

    if-gtz p2, :cond_8

    goto :goto_f

    :cond_8
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelMotion()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->buildWindow()V

    goto :goto_13

    :cond_f
    :goto_f
    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    .line 271
    :goto_13
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 4

    .line 262
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 263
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

    .line 264
    :goto_11
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->window(Lcom/hozonauto/netahome/dockcard/media/LyricHost;I)V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_19

    goto :goto_1a

    .line 265
    :catchall_19
    move-exception v0

    :cond_1a
    :goto_1a
    nop

    .line 266
    if-eqz p1, :cond_23

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    goto :goto_26

    :cond_23
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 267
    :goto_26
    return-void
.end method

.method retainsRest(Lcom/hozonauto/netahome/dockcard/media/LyricFrame;I)Z
    .registers 4

    .line 47
    if-eqz p1, :cond_5e

    iget-boolean v0, p1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v0, :cond_5e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-ne v0, p1, :cond_5e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v0, p1, :cond_5e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 48
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-eqz p1, :cond_5e

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne p2, p1, :cond_5e

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ltz p1, :cond_5e

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 49
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_5e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result p1

    if-eqz p1, :cond_5e

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result p1

    if-lez p1, :cond_5e

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result p1

    if-lez p1, :cond_5e

    const/4 p1, 0x1

    goto :goto_5f

    :cond_5e
    const/4 p1, 0x0

    .line 47
    :goto_5f
    return p1
.end method

.method public run()V
    .registers 2

    .line 272
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    goto :goto_e

    :cond_a
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    :goto_e
    return-void
.end method

.method setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    return-void
.end method

.method setFrame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZZLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V
    .registers 37

    .line 62
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v12, p12

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 63
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 64
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/16 v16, 0x1

    if-ne v3, v12, :cond_39

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v3, v1, :cond_39

    if-eqz v12, :cond_39

    iget-boolean v3, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v3, :cond_39

    iget-object v3, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 65
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_39

    move/from16 v3, v16

    goto :goto_3a

    :cond_39
    const/4 v3, 0x0

    .line 66
    :goto_3a
    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    if-ne v10, v4, :cond_45

    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    if-eqz v4, :cond_43

    goto :goto_45

    :cond_43
    const/4 v4, 0x0

    goto :goto_47

    :cond_45
    :goto_45
    move/from16 v4, v16

    .line 67
    :goto_47
    move/from16 v17, v3

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6e

    if-eqz v17, :cond_6e

    move/from16 v18, v4

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v3, v8, v3

    if-nez v3, :cond_70

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne v2, v3, :cond_70

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-ne v11, v3, :cond_70

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    .line 68
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6c

    goto :goto_70

    :cond_6c
    const/4 v3, 0x0

    goto :goto_72

    .line 67
    :cond_6e
    move/from16 v18, v4

    .line 68
    :cond_70
    :goto_70
    move/from16 v3, v16

    .line 69
    :goto_72
    move/from16 v19, v3

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    move-wide/from16 v20, v3

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    move/from16 v22, v3

    const-wide/16 v3, 0x0

    if-eqz v22, :cond_89

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long v10, v13, v10

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    goto :goto_8a

    :cond_89
    move-wide v10, v3

    :goto_8a
    add-long v10, v20, v10

    .line 70
    sub-long v10, v10, p5

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(J)J

    move-result-wide v10

    const-wide/16 v20, 0xfa

    cmp-long v10, v10, v20

    if-lez v10, :cond_9b

    move/from16 v10, v16

    goto :goto_9c

    :cond_9b
    const/4 v10, 0x0

    .line 71
    :goto_9c
    if-eqz v19, :cond_cf

    if-eqz v17, :cond_cf

    if-eqz v7, :cond_cf

    iget-boolean v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v11, :cond_cf

    iget-boolean v11, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    if-eqz v11, :cond_cf

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v11

    if-eqz v11, :cond_cf

    if-nez v18, :cond_cf

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v3, v8, v3

    if-nez v3, :cond_cf

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    add-int/lit8 v3, v3, 0x1

    if-ne v2, v3, :cond_cf

    .line 72
    invoke-virtual/range {p1 .. p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v3

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    invoke-virtual {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v22

    cmp-long v3, v3, v22

    if-lez v3, :cond_cf

    move/from16 v3, v16

    goto :goto_d0

    :cond_cf
    const/4 v3, 0x0

    .line 73
    :goto_d0
    if-eqz v3, :cond_16a

    .line 74
    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v3, :cond_ec

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitionAt:J

    sub-long v4, v13, v4

    move v6, v10

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v4, v4

    const/high16 v5, 0x43340000    # 180.0f

    div-float/2addr v4, v5

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_f0

    :cond_ec
    move v6, v10

    const/high16 v3, 0x3f800000    # 1.0f

    move v4, v3

    .line 75
    :goto_f0
    iget-boolean v5, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v5, :cond_ff

    cmpg-float v3, v4, v3

    if-gez v3, :cond_ff

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    if-eqz v3, :cond_ff

    move/from16 v3, v16

    goto :goto_100

    :cond_ff
    const/4 v3, 0x0

    .line 76
    :goto_100
    const/4 v5, 0x0

    :goto_101
    iget v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    if-ge v5, v10, :cond_13c

    .line 77
    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    iget v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    move/from16 v17, v3

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v3, v3, v5

    invoke-static {v10, v11, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->find([III)I

    move-result v3

    .line 78
    if-ltz v3, :cond_11a

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    aget v3, v10, v3

    goto :goto_121

    :cond_11a
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v3, v3, v5

    add-int/lit8 v3, v3, 0x1

    int-to-float v3, v3

    .line 79
    :goto_121
    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->mergedPositions:[F

    iget-boolean v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v11, :cond_130

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v11, v11, v5

    int-to-float v11, v11

    sub-float/2addr v11, v3

    mul-float/2addr v11, v4

    add-float/2addr v3, v11

    goto :goto_135

    :cond_130
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v3, v3, v5

    int-to-float v3, v3

    :goto_135
    aput v3, v10, v5

    .line 76
    add-int/lit8 v5, v5, 0x1

    move/from16 v3, v17

    goto :goto_101

    .line 81
    :cond_13c
    move/from16 v17, v3

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    iput v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    .line 82
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    const/4 v10, 0x0

    invoke-static {v3, v10, v4, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->mergedPositions:[F

    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    invoke-static {v3, v10, v4, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 83
    move/from16 v10, v16

    iput-boolean v10, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    iput-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitionAt:J

    if-nez v17, :cond_166

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v3, :cond_166

    if-eqz p11, :cond_164

    goto :goto_166

    :cond_164
    const/4 v3, 0x0

    goto :goto_167

    :cond_166
    :goto_166
    move v3, v10

    :goto_167
    iput-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    goto :goto_17a

    .line 84
    :cond_16a
    move v6, v10

    move/from16 v10, v16

    if-nez v19, :cond_17b

    if-nez v18, :cond_17b

    if-eqz v7, :cond_17b

    if-eqz v12, :cond_17b

    iget-boolean v3, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    if-nez v3, :cond_17a

    goto :goto_17b

    :cond_17a
    :goto_17a
    goto :goto_17e

    :cond_17b
    :goto_17b
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    .line 85
    :goto_17e
    if-nez v7, :cond_183

    invoke-virtual {v0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 86
    :cond_183
    if-nez v19, :cond_18e

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-ne v7, v3, :cond_18e

    if-eqz v18, :cond_18c

    goto :goto_18e

    :cond_18c
    const/4 v3, 0x0

    goto :goto_18f

    :cond_18e
    :goto_18e
    move v3, v10

    .line 87
    :goto_18f
    if-eqz v3, :cond_197

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide v4

    iput-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 88
    :cond_197
    if-nez v19, :cond_19f

    if-nez v6, :cond_19f

    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eq v7, v4, :cond_1ab

    .line 89
    :cond_19f
    move-wide/from16 v4, p5

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iput-wide v13, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    .line 91
    :cond_1ab
    if-nez v3, :cond_1b8

    if-nez v6, :cond_1b8

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    cmp-long v4, p3, v4

    if-eqz v4, :cond_1b6

    goto :goto_1b8

    :cond_1b6
    const/4 v10, 0x0

    goto :goto_1b9

    :cond_1b8
    :goto_1b8
    const/4 v10, 0x1

    .line 93
    :goto_1b9
    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 94
    iput v2, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iput-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    move/from16 v1, p10

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    move/from16 v11, p11

    iput-boolean v11, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    .line 95
    const-wide/16 v1, 0x7530

    move-wide/from16 v4, p3

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v4, 0x9c4

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    iput-boolean v7, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    .line 96
    iput-object v15, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 97
    if-nez v19, :cond_1f7

    if-nez v18, :cond_1f7

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->half()I

    move-result v2

    if-eq v1, v2, :cond_1fa

    :cond_1f7
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->buildWindow()V

    .line 98
    :cond_1fa
    if-eqz v3, :cond_220

    if-eqz v12, :cond_220

    .line 99
    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-eqz v1, :cond_204

    const/4 v4, 0x2

    goto :goto_205

    :cond_204
    const/4 v4, 0x1

    :goto_205
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-boolean v5, v0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    .line 98
    const/16 v6, 0x37

    const/16 v7, 0xa

    move-wide/from16 p5, v1

    move/from16 p7, v3

    move/from16 p4, v4

    move/from16 p8, v5

    move/from16 p2, v6

    move/from16 p3, v7

    move-object/from16 p1, v12

    invoke-virtual/range {p1 .. p8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 100
    :cond_220
    if-eqz v10, :cond_225

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 101
    :cond_225
    return-void
.end method

.method setFrameIdentity(Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    return-void
.end method

.method setHealthOwner(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 3

    .line 39
    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    :cond_4
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object p1, v0

    :goto_a
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    .line 40
    return-void
.end method

.method setStatus(Ljava/lang/String;)V
    .registers 3

    .line 145
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    return-void
.end method

.method setStatus(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 150
    const/16 v0, 0x9

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;I)V

    .line 151
    return-void
.end method

.method setStatus(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 153
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-gez v0, :cond_1b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-ne v0, v1, :cond_1b

    return-void

    .line 154
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 155
    invoke-virtual {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 156
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 157
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz p1, :cond_49

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 158
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3c

    const/4 p1, 0x3

    goto :goto_3d

    :cond_3c
    const/4 p1, 0x4

    :goto_3d
    move v3, p1

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 157
    const/16 v1, 0x37

    const/16 v2, 0xa

    const/4 v6, -0x1

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 159
    :cond_49
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 160
    return-void
.end method

.method setTextColors(II)V
    .registers 4

    .line 252
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    if-ne v0, p1, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    if-ne v0, p2, :cond_11

    return-void

    .line 253
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 254
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 255
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 256
    return-void
.end method

.method transitioning()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    return v0
.end method
