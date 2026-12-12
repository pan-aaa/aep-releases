.class public final Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;
.super Landroid/widget/TextView;
.source "SrNaming.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/SrNaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NamingButton"
.end annotation


# instance fields
.field private final circle:Landroid/graphics/Paint;

.field private drawnBranch:I

.field private drawnSlot:I

.field private lastVisible:Z

.field private outlineColor:I

.field private visibilityKnown:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 220
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 214
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    .line 217
    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 221
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->applyThemeColors(Landroid/content/res/Configuration;)V

    .line 222
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setGravity(I)V

    .line 223
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setFocusable(Z)V

    .line 225
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPadding(IIII)V

    .line 227
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setSingleLine(Z)V

    .line 228
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getId()I

    move-result p2

    if-ne p2, p1, :cond_0

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setId(I)V

    .line 229
    :cond_0
    return-void
.end method

.method private applyThemeColors(Landroid/content/res/Configuration;)V
    .locals 3

    .line 231
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 233
    :goto_0
    if-eqz p1, :cond_1

    const-string p1, "neutral_color_text_primary_comfort_night"

    goto :goto_1

    .line 234
    :cond_1
    const-string p1, "neutral_color_text_primary"

    .line 235
    :goto_1
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 236
    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getCurrentTextColor()I

    move-result p1

    goto :goto_2

    .line 237
    :cond_2
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    :goto_2
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->outlineColor:I

    .line 238
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->outlineColor:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setTextColor(I)V

    .line 239
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->outlineColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 240
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 241
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 242
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->invalidate()V

    .line 243
    return-void
.end method

.method private recordVisibility()V
    .locals 6

    .line 302
    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 303
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 304
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isShown()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 305
    :goto_0
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->lastVisible:Z

    if-ne v1, v3, :cond_2

    monitor-exit v0

    return-void

    .line 306
    :cond_2
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    .line 307
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->lastVisible:Z

    .line 308
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v1, :cond_3

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 309
    :goto_1
    if-eqz v1, :cond_4

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_2

    :cond_4
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_2
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v4

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v5

    aget v4, v4, v5

    .line 308
    const/4 v5, -0x1

    invoke-static {v2, v3, v1, v5, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 310
    monitor-exit v0

    .line 311
    return-void

    .line 310
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 5

    .line 249
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 250
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$600(Landroid/content/Context;)V

    .line 251
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$700(Landroid/widget/TextView;)V

    .line 252
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_attach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v3

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, -0x1

    invoke-static {v0, v1, v2, v4, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 253
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 254
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 13

    .line 313
    const-class p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter p1

    .line 314
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v8

    .line 319
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    aget v6, v0, v8

    .line 320
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    add-int/lit8 v1, v6, 0x1

    rem-int/lit8 v1, v1, 0x4

    aput v1, v0, v8

    .line 321
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    .line 322
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$200()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v5, v0, -0x1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    aget v7, v0, v8

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500()[J

    move-result-object v0

    aget-wide v9, v0, v8

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    .line 321
    invoke-static/range {v1 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 323
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$1000()V

    .line 324
    invoke-static {v8, v6}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$1100(II)V

    .line 325
    monitor-exit p1

    .line 326
    return-void

    .line 315
    :cond_1
    :goto_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v3, -0x1

    invoke-static {v0, v1, v2, v3, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 316
    monitor-exit p1

    return-void

    .line 325
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 245
    invoke-super {p0, p1}, Landroid/widget/TextView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 246
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->applyThemeColors(Landroid/content/res/Configuration;)V

    .line 247
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 6

    .line 256
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    .line 257
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    .line 258
    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPressed(Z)V

    .line 259
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$900(Landroid/widget/TextView;)V

    .line 260
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v4

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v5

    aget v4, v4, v5

    invoke-static {v1, v2, v3, v4, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 261
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 262
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 264
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    .line 265
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    div-float/2addr v0, v2

    sub-float/2addr v1, v0

    const/4 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 266
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isPressed()Z

    move-result v3

    const/16 v4, 0xff

    if-eqz v3, :cond_0

    const/16 v3, 0xc0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 267
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 268
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 269
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 270
    const-class p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter p1

    .line 271
    :try_start_0
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v1

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v2

    aget v1, v1, v2

    if-eq v0, v1, :cond_2

    .line 272
    :cond_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v1

    aget v0, v0, v1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 273
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    .line 274
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$200()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v5, v0, -0x1

    iget v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    iget v8, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500()[J

    move-result-object v0

    iget v6, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    aget-wide v9, v0, v6

    .line 273
    const/4 v6, -0x1

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 276
    :cond_2
    monitor-exit p1

    .line 277
    return-void

    .line 276
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected onSizeChanged(IIII)V
    .locals 6

    .line 279
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->onSizeChanged(IIII)V

    .line 280
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float p3, p3

    const p4, 0x3e75c28f    # 0.24f

    mul-float/2addr p3, p4

    const/4 p4, 0x0

    invoke-virtual {p0, p4, p3}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setTextSize(IF)V

    .line 281
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->layout_commit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_0

    :cond_0
    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_0
    move-object v1, p3

    .line 282
    if-lez p1, :cond_1

    if-lez p2, :cond_1

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_1
    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->zero_size:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1
    move-object v2, p3

    .line 283
    const-string p3, "fault_naming"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getTag()Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    filled-new-array {p3, p1, p2}, [I

    move-result-object v5

    .line 281
    const-wide/16 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 284
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 286
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 287
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 288
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    .line 289
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-nez v2, :cond_0

    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    mul-float/2addr v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    .line 290
    const/4 p1, 0x0

    return p1

    .line 291
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 298
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 299
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 300
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 294
    invoke-super {p0, p1}, Landroid/widget/TextView;->onWindowVisibilityChanged(I)V

    .line 295
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 296
    return-void
.end method
