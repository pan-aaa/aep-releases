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

    .line 128
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->half()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    .line 129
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

    .line 130
    :cond_21
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v0, :cond_50

    .line 131
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    neg-int v0, v0

    :goto_28
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    if-gt v0, v1, :cond_97

    .line 132
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    add-int/2addr v1, v0

    .line 133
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

    .line 131
    :cond_4d
    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 136
    :cond_50
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    .line 137
    const/4 v2, 0x1

    move v3, v2

    :goto_56
    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    if-gt v3, v4, :cond_97

    .line 138
    const/4 v4, -0x1

    if-gez v0, :cond_5f

    move v0, v4

    goto :goto_65

    :cond_5f
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5, v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v0

    .line 139
    :goto_65
    if-gez v1, :cond_69

    move v1, v4

    goto :goto_6f

    :cond_69
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v4, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->neighbor(II)I

    move-result v1

    .line 140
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

    .line 141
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

    .line 137
    :cond_94
    add-int/lit8 v3, v3, 0x1

    goto :goto_56

    .line 144
    :cond_97
    return-void

    .line 129
    :cond_98
    :goto_98
    return-void
.end method

.method private cancelTransition()V
    .registers 2

    .line 145
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    return-void
.end method

.method private drawPlain(Landroid/graphics/Canvas;)V
    .registers 16

    .line 239
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    sub-float/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 240
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    const/high16 v5, 0x42000000    # 32.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 241
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    .line 242
    div-float v4, v5, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 243
    const/4 v6, 0x0

    move v7, v6

    .line 244
    :goto_2f
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_50

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_50

    add-int/lit8 v7, v7, 0x1

    goto :goto_2f

    .line 245
    :cond_50
    div-float v8, v5, v1

    float-to-int v8, v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 246
    iget-object v10, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v10}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v7

    if-le v10, v8, :cond_6c

    const/4 v10, 0x1

    goto :goto_6d

    :cond_6c
    move v10, v6

    .line 247
    :goto_6d
    const/high16 v11, 0x41b00000    # 22.0f

    if-eqz v10, :cond_75

    invoke-static {v11, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 248
    :cond_75
    if-eqz v10, :cond_82

    sub-float/2addr v5, v2

    div-float/2addr v5, v1

    float-to-int v4, v5

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v9, v4}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 249
    :cond_82
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v9

    invoke-virtual {p1, v6, v6, v5, v9}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 250
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    const v9, 0x3f3851ec    # 0.72f

    mul-float v12, v3, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-virtual {v5, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 251
    const-string v5, "\u6587\u5b57\u6b4c\u8bcd\u00b7\u6682\u65e0\u6cd5\u540c\u6b65"

    const/high16 v11, 0x40000000    # 2.0f

    div-float v12, v3, v11

    invoke-direct {p0, p1, v5, v12, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawPlainRow(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    .line 252
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    const v12, 0x3f2e147b    # 0.68f

    mul-float/2addr v12, v1

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-static {v13, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-virtual {v5, v12}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 253
    nop

    :goto_b8
    if-ge v6, v8, :cond_e0

    add-int v5, v7, v6

    iget-object v12, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v12}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v5, v12, :cond_e0

    .line 254
    iget-object v12, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v12}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    int-to-float v12, v6

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v12, v13

    mul-float/2addr v12, v1

    add-float/2addr v12, v3

    invoke-direct {p0, p1, v5, v12, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawPlainRow(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    .line 253
    add-int/lit8 v6, v6, 0x1

    goto :goto_b8

    .line 255
    :cond_e0
    if-eqz v10, :cond_fa

    .line 256
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v9, v2

    invoke-static {v3, v9}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 257
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v11

    sub-float/2addr v1, v2

    const-string v2, "\u2026\u2026 \u540e\u7eed\u6b4c\u8bcd\u672a\u5c55\u793a"

    invoke-direct {p0, p1, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawPlainRow(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    .line 259
    :cond_fa
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 260
    const/16 p1, 0x11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 261
    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawn(I)V

    .line 262
    :try_start_108
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    if-nez p1, :cond_10e

    const/4 p1, 0x0

    goto :goto_116

    :cond_10e
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 263
    :goto_116
    if-eqz p1, :cond_121

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawn(J)V
    :try_end_11f
    .catchall {:try_start_108 .. :try_end_11f} :catchall_120

    goto :goto_121

    .line 264
    :catchall_120
    move-exception p1

    :cond_121
    :goto_121
    nop

    .line 265
    return-void
.end method

.method private drawPlainRow(Landroid/graphics/Canvas;Ljava/lang/String;FF)V
    .registers 8

    .line 267
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p2, v0, p4, v1}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 268
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result p4

    int-to-float p4, p4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    sub-float/2addr p4, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p4, v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    .line 269
    invoke-virtual {v1}, Landroid/text/TextPaint;->ascent()F

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v0

    sub-float/2addr p3, v1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    .line 268
    invoke-virtual {p1, p2, p4, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 270
    return-void
.end method

.method private drawRow(Landroid/graphics/Canvas;IFFFZ)V
    .registers 21

    .line 276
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

    .line 277
    const/high16 v5, 0x40000000    # 2.0f

    if-eqz p6, :cond_80

    .line 278
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    .line 279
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

    .line 281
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

    .line 282
    long-to-float v5, v7

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    long-to-float v6, v6

    div-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 283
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

    .line 284
    sub-float v2, p2, v2

    mul-float/2addr v2, v5

    sub-float v2, v3, v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {p1, v4, v2, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 286
    :goto_7f
    goto :goto_9f

    .line 287
    :cond_80
    move v9, v5

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v4, v3, v2, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 288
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

    .line 290
    :goto_9f
    return-void
.end method

.method private drawableNow()Z
    .registers 2

    .line 302
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    .line 303
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 302
    :goto_15
    return v0
.end method

.method private drawn(I)V
    .registers 11

    .line 292
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lastDrawRevision:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->lastDrawRevision:J

    .line 293
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    goto :goto_16

    :cond_14
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    :goto_16
    move-object v1, v0

    .line 294
    if-eqz v1, :cond_36

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 295
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, -0x1

    goto :goto_2b

    :cond_29
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    :goto_2b
    move v7, v0

    iget-boolean v8, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    .line 294
    const/16 v2, 0x38

    const/16 v3, 0xb

    move v4, p1

    invoke-virtual/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 296
    :cond_36
    return-void
.end method

.method private static find([III)I
    .registers 5

    .line 273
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

    .line 124
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 125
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

.method private setPlainFrame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;JZLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V
    .registers 14

    .line 106
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, p5, :cond_1a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v0, p1, :cond_1a

    if-eqz p5, :cond_1a

    iget-boolean v0, p5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v0, :cond_1a

    iget-object v0, p5, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 107
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_1a

    move v0, v1

    goto :goto_1b

    :cond_1a
    move v0, v2

    .line 108
    :goto_1b
    if-eqz v0, :cond_36

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v0, p2, v3

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-nez v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-eqz v0, :cond_34

    goto :goto_36

    :cond_34
    move v0, v2

    goto :goto_37

    :cond_36
    :goto_36
    move v0, v1

    .line 109
    :goto_37
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    if-ne p4, v3, :cond_41

    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    if-eqz v3, :cond_40

    goto :goto_41

    :cond_40
    move v1, v2

    .line 110
    :cond_41
    :goto_41
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    .line 111
    if-eqz p5, :cond_4c

    invoke-virtual {p5}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 112
    :cond_4c
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 113
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    iput-boolean p4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    .line 114
    const-string p1, ""

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    .line 115
    if-nez v0, :cond_75

    if-eqz v1, :cond_8d

    .line 116
    :cond_75
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 117
    if-eqz p5, :cond_8a

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/16 v1, 0x37

    const/16 v2, 0xa

    const/4 v3, 0x3

    move-object v0, p5

    invoke-virtual/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 119
    :cond_8a
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 121
    :cond_8d
    return-void
.end method


# virtual methods
.method cancelMotion()V
    .registers 2

    .line 146
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    return-void
.end method

.method clear()V
    .registers 2

    .line 147
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    return-void
.end method

.method clear(I)V
    .registers 13

    .line 149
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

    .line 150
    :goto_11
    invoke-virtual {p0, p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 151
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

    .line 152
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

    .line 153
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 154
    const-string v2, ""

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    .line 155
    if-eqz v0, :cond_53

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 156
    :cond_53
    if-eqz v3, :cond_65

    .line 157
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 158
    if-eqz v0, :cond_65

    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/16 v4, 0x37

    const/4 v6, 0x0

    move v5, p1

    invoke-virtual/range {v3 .. v10}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 160
    :cond_65
    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 161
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

    .line 313
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 315
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 316
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 183
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 184
    invoke-virtual {v1, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 185
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawableNow()Z

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x5

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    return-void

    .line 186
    :cond_15
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_1c

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    goto :goto_1e

    :cond_1c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 187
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

    .line 188
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 189
    :cond_38
    const/4 v0, 0x7

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    return-void

    .line 191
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

    .line 192
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 193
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

    .line 194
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

    .line 195
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 196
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

    .line 197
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

    .line 198
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e2

    .line 199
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

    .line 200
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 201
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

    .line 204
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

    .line 205
    return-void

    .line 207
    :cond_f1
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_29f

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ltz v0, :cond_29f

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v10}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-lt v0, v10, :cond_109

    goto/16 :goto_29f

    .line 208
    :cond_109
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v0

    if-eqz v0, :cond_115

    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawPlain(Landroid/graphics/Canvas;)V

    return-void

    .line 209
    :cond_115
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 210
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v0

    const/high16 v10, 0x42080000    # 34.0f

    invoke-static {v10, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 211
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    mul-float/2addr v3, v0

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 212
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

    .line 213
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v6

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 214
    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    const-wide/16 v9, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_175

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

    goto :goto_176

    :cond_175
    move v11, v4

    .line 215
    :goto_176
    cmpl-float v3, v11, v4

    if-ltz v3, :cond_17d

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    .line 216
    :cond_17d
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    move-result v12

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->getHeight()I

    move-result v4

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v13, v3, v4}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 217
    move v14, v13

    :goto_18e
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    const/4 v15, 0x1

    if-ge v14, v3, :cond_1e8

    .line 218
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v7, v7, v14

    invoke-static {v3, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->find([III)I

    move-result v3

    .line 219
    if-ltz v3, :cond_1a6

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    aget v3, v4, v3

    goto :goto_1ac

    :cond_1a6
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v3, v3, v14

    add-int/2addr v3, v15

    int-to-float v3, v3

    .line 220
    :goto_1ac
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v4, :cond_1b9

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v4, v4, v14

    int-to-float v4, v4

    sub-float/2addr v4, v3

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    goto :goto_1be

    :cond_1b9
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v3, v3, v14

    int-to-float v3, v3

    .line 221
    :goto_1be
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v4, v4, v14

    mul-float/2addr v3, v0

    add-float/2addr v3, v8

    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v7, :cond_1da

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v7, v7, v14

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne v7, v6, :cond_1da

    iget-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v6, :cond_1d8

    iget-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    if-nez v6, :cond_1da

    :cond_1d8
    move v7, v15

    goto :goto_1db

    :cond_1da
    move v7, v13

    :goto_1db
    move v6, v4

    move v4, v3

    move v3, v6

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawRow(Landroid/graphics/Canvas;IFFFZ)V

    .line 217
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p1

    goto :goto_18e

    .line 224
    :cond_1e8
    const/high16 v6, 0x41400000    # 12.0f

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v2, :cond_218

    :goto_1ee
    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    if-ge v13, v2, :cond_218

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    aget v4, v4, v13

    invoke-static {v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->find([III)I

    move-result v2

    if-gez v2, :cond_213

    .line 225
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

    goto :goto_215

    .line 224
    :cond_213
    move-object/from16 v2, p1

    :goto_215
    add-int/lit8 v13, v13, 0x1

    goto :goto_1ee

    :cond_218
    move-object/from16 v2, p1

    .line 226
    invoke-virtual {v2, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 227
    const/16 v0, 0x11

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 228
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v0, :cond_23f

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23f

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v0, :cond_238

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    if-nez v0, :cond_23f

    :cond_238
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    invoke-static {v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->frameDrawn(JLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    .line 229
    :cond_23f
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-eqz v0, :cond_244

    const/4 v15, 0x2

    :cond_244
    invoke-direct {v1, v15}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->drawn(I)V

    .line 230
    :try_start_247
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_24d

    const/4 v0, 0x0

    goto :goto_255

    :cond_24d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 231
    :goto_255
    if-eqz v0, :cond_260

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    invoke-virtual {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->drawn(J)V
    :try_end_25e
    .catchall {:try_start_247 .. :try_end_25e} :catchall_25f

    goto :goto_260

    .line 232
    :catchall_25f
    move-exception v0

    :cond_260
    :goto_260
    nop

    .line 233
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v0, :cond_272

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long/2addr v6, v11

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    :cond_272
    add-long/2addr v2, v9

    .line 234
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v0, :cond_29e

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-nez v0, :cond_299

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v0, :cond_29e

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_29e

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, v5

    if-lez v0, :cond_29e

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_29e

    .line 235
    :cond_299
    const-wide/16 v2, 0x20

    invoke-virtual {v1, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 236
    :cond_29e
    return-void

    .line 207
    :cond_29f
    :goto_29f
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 325
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 326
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

    .line 327
    :goto_13
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 4

    .line 318
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 319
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

    .line 320
    :goto_11
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->window(Lcom/hozonauto/netahome/dockcard/media/LyricHost;I)V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_19

    goto :goto_1a

    .line 321
    :catchall_19
    move-exception v0

    :cond_1a
    :goto_1a
    nop

    .line 322
    if-eqz p1, :cond_23

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    goto :goto_26

    :cond_23
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 323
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

    .line 328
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
    move/from16 v0, p2

    move/from16 v5, p7

    move/from16 v6, p11

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v7

    if-eqz v7, :cond_1c

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move-wide/from16 p4, p8

    move/from16 p6, p10

    move-object/from16 p7, p12

    invoke-direct/range {p2 .. p7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setPlainFrame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;JZLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V

    move-object/from16 v7, p2

    return-void

    .line 63
    :cond_1c
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v11, p10

    move-object/from16 v12, p12

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 64
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 65
    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/16 v16, 0x1

    if-ne v1, v12, :cond_4d

    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v1, v8, :cond_4d

    if-eqz v12, :cond_4d

    iget-boolean v1, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retired:Z

    if-nez v1, :cond_4d

    iget-object v1, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 66
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_4d

    move/from16 v1, v16

    goto :goto_4e

    :cond_4d
    const/4 v1, 0x0

    .line 67
    :goto_4e
    iget-boolean v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    if-ne v11, v2, :cond_59

    iget-boolean v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    if-eqz v2, :cond_57

    goto :goto_59

    :cond_57
    const/4 v2, 0x0

    goto :goto_5b

    :cond_59
    :goto_59
    move/from16 v2, v16

    .line 68
    :goto_5b
    move/from16 v17, v1

    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_82

    if-eqz v17, :cond_82

    move/from16 v18, v2

    iget-wide v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v1, p8, v1

    if-nez v1, :cond_84

    iget v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    if-ne v0, v1, :cond_84

    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-ne v6, v1, :cond_84

    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    .line 69
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_80

    goto :goto_84

    :cond_80
    const/4 v1, 0x0

    goto :goto_86

    .line 68
    :cond_82
    move/from16 v18, v2

    .line 69
    :cond_84
    :goto_84
    move/from16 v1, v16

    .line 70
    :goto_86
    move/from16 v19, v1

    iget-wide v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    move-wide/from16 v20, v1

    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    move/from16 v22, v1

    const-wide/16 v1, 0x0

    if-eqz v22, :cond_9d

    iget-wide v9, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    sub-long v9, v13, v9

    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    goto :goto_9e

    :cond_9d
    move-wide v9, v1

    :goto_9e
    add-long v9, v20, v9

    .line 71
    sub-long v9, v9, p5

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v9

    const-wide/16 v20, 0xfa

    cmp-long v9, v9, v20

    if-lez v9, :cond_af

    move/from16 v9, v16

    goto :goto_b0

    :cond_af
    const/4 v9, 0x0

    .line 72
    :goto_b0
    if-eqz v19, :cond_e3

    if-eqz v17, :cond_e3

    if-eqz v5, :cond_e3

    iget-boolean v10, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eqz v10, :cond_e3

    iget-boolean v10, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    if-eqz v10, :cond_e3

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v10

    if-eqz v10, :cond_e3

    if-nez v18, :cond_e3

    iget-wide v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    cmp-long v1, p8, v1

    if-nez v1, :cond_e3

    iget v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    add-int/lit8 v1, v1, 0x1

    if-ne v0, v1, :cond_e3

    .line 73
    invoke-virtual/range {p1 .. p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v1

    iget v10, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    invoke-virtual {v8, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timeAt(I)J

    move-result-wide v22

    cmp-long v1, v1, v22

    if-lez v1, :cond_e3

    move/from16 v1, v16

    goto :goto_e4

    :cond_e3
    const/4 v1, 0x0

    .line 74
    :goto_e4
    if-eqz v1, :cond_17e

    .line 75
    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v1, :cond_100

    iget-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitionAt:J

    sub-long v2, v13, v2

    move v4, v9

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-float v2, v2

    const/high16 v3, 0x43340000    # 180.0f

    div-float/2addr v2, v3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    goto :goto_104

    :cond_100
    move v4, v9

    const/high16 v1, 0x3f800000    # 1.0f

    move v2, v1

    .line 76
    :goto_104
    iget-boolean v3, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v3, :cond_113

    cmpg-float v1, v2, v1

    if-gez v1, :cond_113

    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    if-eqz v1, :cond_113

    move/from16 v1, v16

    goto :goto_114

    :cond_113
    const/4 v1, 0x0

    .line 77
    :goto_114
    const/4 v3, 0x0

    :goto_115
    iget v9, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    if-ge v3, v9, :cond_150

    .line 78
    iget-object v9, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    iget v10, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    move/from16 v17, v1

    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    aget v1, v1, v3

    invoke-static {v9, v10, v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->find([III)I

    move-result v1

    .line 79
    if-ltz v1, :cond_12e

    iget-object v9, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    aget v1, v9, v1

    goto :goto_135

    :cond_12e
    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v1, v1, v3

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    .line 80
    :goto_135
    iget-object v9, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->mergedPositions:[F

    iget-boolean v10, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    if-eqz v10, :cond_144

    iget-object v10, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v10, v10, v3

    int-to-float v10, v10

    sub-float/2addr v10, v1

    mul-float/2addr v10, v2

    add-float/2addr v1, v10

    goto :goto_149

    :cond_144
    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->positions:[I

    aget v1, v1, v3

    int-to-float v1, v1

    :goto_149
    aput v1, v9, v3

    .line 77
    add-int/lit8 v3, v3, 0x1

    move/from16 v1, v17

    goto :goto_115

    .line 82
    :cond_150
    move/from16 v17, v1

    iget v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    iput v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldCount:I

    .line 83
    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rows:[I

    iget-object v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldRows:[I

    iget v3, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    const/4 v9, 0x0

    invoke-static {v1, v9, v2, v9, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->mergedPositions:[F

    iget-object v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->oldPositions:[F

    iget v3, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->count:I

    invoke-static {v1, v9, v2, v9, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 84
    move/from16 v9, v16

    iput-boolean v9, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    iput-wide v13, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transitionAt:J

    if-nez v17, :cond_17a

    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-nez v1, :cond_17a

    if-eqz v6, :cond_178

    goto :goto_17a

    :cond_178
    const/4 v1, 0x0

    goto :goto_17b

    :cond_17a
    :goto_17a
    move v1, v9

    :goto_17b
    iput-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normalTransition:Z

    goto :goto_18e

    .line 85
    :cond_17e
    move v4, v9

    move/from16 v9, v16

    if-nez v19, :cond_18f

    if-nez v18, :cond_18f

    if-eqz v5, :cond_18f

    if-eqz v12, :cond_18f

    iget-boolean v1, v12, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->continuous:Z

    if-nez v1, :cond_18e

    goto :goto_18f

    :cond_18e
    :goto_18e
    goto :goto_192

    :cond_18f
    :goto_18f
    invoke-direct {v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->cancelTransition()V

    .line 86
    :goto_192
    if-nez v5, :cond_197

    invoke-virtual {v7, v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 87
    :cond_197
    if-nez v19, :cond_1a2

    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-ne v5, v1, :cond_1a2

    if-eqz v18, :cond_1a0

    goto :goto_1a2

    :cond_1a0
    const/4 v1, 0x0

    goto :goto_1a3

    :cond_1a2
    :goto_1a2
    move v1, v9

    .line 88
    :goto_1a3
    if-eqz v1, :cond_1ab

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide v2

    iput-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 89
    :cond_1ab
    if-nez v19, :cond_1b3

    if-nez v4, :cond_1b3

    iget-boolean v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    if-eq v5, v2, :cond_1bf

    .line 90
    :cond_1b3
    move-wide/from16 v2, p5

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->elapsedMs:J

    iput-wide v13, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->anchorMs:J

    .line 92
    :cond_1bf
    if-nez v1, :cond_1cc

    if-nez v4, :cond_1cc

    iget-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    cmp-long v2, p3, v2

    if-eqz v2, :cond_1ca

    goto :goto_1cc

    :cond_1ca
    const/4 v9, 0x0

    goto :goto_1cd

    :cond_1cc
    :goto_1cc
    const/4 v9, 0x1

    .line 94
    :goto_1cd
    iput-object v8, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object v12, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object v12, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 95
    iput v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    move-wide/from16 v2, p8

    iput-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->epoch:J

    iput-boolean v11, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->big:Z

    iput-boolean v6, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->geometryChanged:Z

    .line 96
    const-wide/16 v2, 0x7530

    move-wide/from16 v10, p3

    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v10, 0x9c4

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->durationMs:J

    iput-boolean v5, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->playing:Z

    .line 97
    iput-object v15, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->currentText:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 98
    if-nez v19, :cond_209

    if-nez v18, :cond_209

    iget v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->visibleHalf:I

    invoke-direct {v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->half()I

    move-result v2

    if-eq v0, v2, :cond_20c

    :cond_209
    invoke-direct {v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->buildWindow()V

    .line 99
    :cond_20c
    if-eqz v1, :cond_232

    if-eqz v12, :cond_232

    .line 100
    iget-boolean v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->rest:Z

    if-eqz v0, :cond_216

    const/4 v2, 0x2

    goto :goto_217

    :cond_216
    const/4 v2, 0x1

    :goto_217
    iget-wide v0, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    iget v3, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->index:I

    iget-boolean v4, v7, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    .line 99
    const/16 v5, 0x37

    const/16 v6, 0xa

    move-wide/from16 p5, v0

    move/from16 p4, v2

    move/from16 p7, v3

    move/from16 p8, v4

    move/from16 p2, v5

    move/from16 p3, v6

    move-object/from16 p1, v12

    invoke-virtual/range {p1 .. p8}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 101
    :cond_232
    if-eqz v9, :cond_237

    invoke-virtual {v7}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 102
    :cond_237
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

    .line 165
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    return-void
.end method

.method setStatus(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 170
    const/16 v0, 0x9

    invoke-virtual {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setStatus(Ljava/lang/String;Ljava/lang/String;I)V

    .line 171
    return-void
.end method

.method setStatus(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 173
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

    .line 174
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 175
    invoke-virtual {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear(I)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusText:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusPreview:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->statusIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 176
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->nextRevision()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision:J

    .line 177
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz p1, :cond_49

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->diagnosticIdentity:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 178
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

    .line 177
    const/16 v1, 0x37

    const/16 v2, 0xa

    const/4 v6, -0x1

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 179
    :cond_49
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 180
    return-void
.end method

.method setTextColors(II)V
    .registers 4

    .line 308
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    if-ne v0, p1, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    if-ne v0, p2, :cond_11

    return-void

    .line 309
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->current:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 310
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->normal:Landroid/text/TextPaint;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 311
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->invalidate()V

    .line 312
    return-void
.end method

.method transitioning()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->transition:Z

    return v0
.end method
