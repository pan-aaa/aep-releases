.class public final Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;
.super Landroid/widget/TextView;
.source "SrNaming.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/SrNaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NamingButton"
.end annotation


# static fields
.field private static final BLUE:I = -0xcb6401


# instance fields
.field private final caption:Landroid/graphics/Paint;

.field private final circle:Landroid/graphics/Paint;

.field private drawnBranch:I

.field private drawnSlot:I

.field private lastVisible:Z

.field private reminder:Landroid/view/View;

.field private visibilityKnown:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 223
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 216
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    .line 217
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    .line 220
    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 224
    const v0, -0xcb6401

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setTextColor(I)V

    .line 225
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 226
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 227
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 228
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setGravity(I)V

    .line 229
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setFocusable(Z)V

    .line 231
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 232
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPadding(IIII)V

    .line 233
    invoke-virtual {p0, p2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setSingleLine(Z)V

    .line 234
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getId()I

    move-result p2

    if-ne p2, p1, :cond_0

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setId(I)V

    .line 235
    :cond_0
    return-void
.end method

.method private recordVisibility()V
    .locals 6

    .line 348
    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 349
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 350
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

    .line 351
    :goto_0
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->lastVisible:Z

    if-ne v1, v3, :cond_2

    monitor-exit v0

    return-void

    .line 352
    :cond_2
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    .line 353
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->lastVisible:Z

    .line 354
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v1, :cond_3

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 355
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

    .line 354
    const/4 v5, -0x1

    invoke-static {v2, v3, v1, v5, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 356
    monitor-exit v0

    .line 357
    return-void

    .line 356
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

    .line 237
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 238
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ignore_btn"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 239
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    .line 240
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 241
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->onPreDraw()Z

    .line 242
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$600(Landroid/content/Context;)V

    .line 243
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$700(Landroid/widget/TextView;)V

    .line 244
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

    .line 245
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 246
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 13

    .line 359
    const-class p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter p1

    .line 360
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 364
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v8

    .line 365
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    aget v6, v0, v8

    .line 366
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    add-int/lit8 v1, v6, 0x1

    rem-int/lit8 v1, v1, 0x4

    aput v1, v0, v8

    .line 367
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    .line 368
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

    .line 367
    invoke-static/range {v1 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 369
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$1000()V

    .line 370
    invoke-static {v8, v6}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$1100(II)V

    .line 371
    monitor-exit p1

    .line 372
    return-void

    .line 361
    :cond_1
    :goto_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->click:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v3, -0x1

    invoke-static {v0, v1, v2, v3, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 362
    monitor-exit p1

    return-void

    .line 371
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected onDetachedFromWindow()V
    .locals 6

    .line 248
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 249
    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    .line 250
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    .line 251
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->visibilityKnown:Z

    .line 252
    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setPressed(Z)V

    .line 253
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$900(Landroid/widget/TextView;)V

    .line 254
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->card_detach:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v4

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v5

    aget v4, v4, v5

    invoke-static {v1, v2, v3, v4, v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 255
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 256
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 300
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    .line 301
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

    .line 302
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v7, v1, v2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    .line 303
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 304
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->isPressed()Z

    move-result v4

    if-eqz v4, :cond_0

    const v4, -0xdfc0a0

    goto :goto_0

    :cond_0
    const v4, -0xefe2d0

    :goto_0
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 305
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 306
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 307
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    const v4, -0xcb6401

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 308
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 309
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    .line 310
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    .line 311
    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    add-float/2addr v0, v3

    div-float/2addr v0, v2

    sub-float v8, v1, v0

    iget-object v9, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    .line 310
    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 312
    const-class p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter p1

    .line 313
    :try_start_0
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v1

    if-ne v0, v1, :cond_2

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v2

    aget v1, v1, v2

    if-eq v0, v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, p0

    goto :goto_2

    .line 314
    :cond_2
    :goto_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v1

    aget v0, v0, v1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 315
    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    iget v4, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500()[J

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    aget-wide v5, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    move-object v1, p0

    :try_start_1
    invoke-static/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->buttonDraw(Landroid/widget/TextView;ZIIJ)V

    .line 316
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v5, v0, -0x1

    .line 317
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$200()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v6, v0, -0x1

    iget v8, v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    iget v9, v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500()[J

    move-result-object v0

    iget v7, v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnBranch:I

    aget-wide v10, v0, v7

    .line 316
    const/4 v7, -0x1

    invoke-static/range {v2 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 319
    :goto_2
    monitor-exit p1

    .line 320
    return-void

    .line 319
    :catchall_0
    move-exception v0

    move-object v1, p0

    :goto_3
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_3
.end method

.method public onPreDraw()Z
    .locals 14

    .line 258
    const-string v0, "fault_naming"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 259
    :cond_0
    nop

    .line 260
    nop

    .line 261
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fault_root_layout"

    const-string v4, "id"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 262
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v5, "right_fault_frame"

    invoke-virtual {v2, v5, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 263
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    const/4 v4, 0x0

    move-object v5, v4

    :goto_0
    instance-of v6, v3, Landroid/view/View;

    if-eqz v6, :cond_3

    .line 264
    move-object v6, v3

    check-cast v6, Landroid/view/View;

    .line 265
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v7

    if-ne v7, v0, :cond_1

    move-object v4, v6

    .line 266
    :cond_1
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v7

    if-ne v7, v2, :cond_2

    move-object v5, v6

    .line 263
    :cond_2
    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    goto :goto_0

    .line 268
    :cond_3
    const/4 v0, 0x0

    if-eqz v4, :cond_4

    if-eqz v5, :cond_4

    const-string v2, "show"

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 269
    invoke-virtual {v4}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v2

    const v3, 0x3f7d70a4    # 0.99f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_4

    .line 270
    invoke-virtual {v5}, Landroid/view/View;->getTranslationX()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4

    move v2, v1

    goto :goto_1

    :cond_4
    move v2, v0

    .line 271
    :goto_1
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-nez v3, :cond_5

    return v1

    .line 272
    :cond_5
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 273
    const/4 v6, -0x1

    if-eqz v2, :cond_9

    .line 274
    nop

    .line 275
    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    const/4 v8, 0x0

    if-eqz v7, :cond_8

    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    if-ne v7, v5, :cond_8

    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->isShown()Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getAlpha()F

    move-result v7

    cmpl-float v7, v7, v8

    if-lez v7, :cond_8

    .line 276
    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getY()F

    move-result v7

    iget-object v9, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v7, v9

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v7, v9

    .line 277
    cmpl-float v9, v7, v8

    if-lez v9, :cond_8

    iget-object v9, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getY()F

    move-result v9

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v10

    int-to-float v10, v10

    cmpg-float v9, v9, v10

    if-gez v9, :cond_8

    .line 278
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v9

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v10

    sub-int/2addr v9, v10

    int-to-float v9, v9

    cmpg-float v9, v7, v9

    if-gtz v9, :cond_6

    goto :goto_2

    :cond_6
    iget-object v7, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->reminder:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getY()F

    move-result v7

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v7, v9

    .line 279
    :goto_2
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v7

    cmpg-float v8, v9, v8

    if-gez v8, :cond_7

    move v2, v0

    :cond_7
    move v8, v7

    .line 282
    :cond_8
    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v7

    cmpl-float v7, v7, v8

    if-eqz v7, :cond_9

    .line 283
    invoke-virtual {v3, v8}, Landroid/view/View;->setTranslationY(F)V

    .line 284
    iput v6, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 287
    :cond_9
    if-eqz v2, :cond_a

    move v7, v0

    goto :goto_3

    :cond_a
    const/4 v7, 0x4

    .line 288
    :goto_3
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eq v8, v7, :cond_b

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 289
    :cond_b
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getVisibility()I

    move-result v3

    if-eq v3, v7, :cond_10

    .line 290
    iput v6, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 291
    invoke-virtual {p0, v7}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->setVisibility(I)V

    .line 292
    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->layout_visibility:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v2, :cond_c

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_4

    :cond_c
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_4
    move-object v9, v3

    .line 293
    if-eqz v2, :cond_d

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_5

    :cond_d
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_visible:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_5
    move-object v10, v3

    .line 294
    if-nez v4, :cond_e

    move v3, v0

    goto :goto_6

    :cond_e
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 295
    :goto_6
    if-nez v5, :cond_f

    goto :goto_7

    :cond_f
    invoke-virtual {v5}, Landroid/view/View;->getTranslationX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_7
    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v13

    .line 292
    const-wide/16 v11, 0x0

    invoke-static/range {v8 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 297
    :cond_10
    return v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 6

    .line 322
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->onSizeChanged(IIII)V

    .line 323
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 324
    iget-object p4, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->circle:Landroid/graphics/Paint;

    int-to-float p3, p3

    const/high16 v0, 0x42000000    # 32.0f

    div-float v0, p3, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 325
    iget-object p4, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->caption:Landroid/graphics/Paint;

    const v0, 0x3e8a3d71    # 0.27f

    mul-float/2addr p3, v0

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 326
    const/4 p3, -0x1

    iput p3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->drawnSlot:I

    .line 327
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->layout_commit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_0

    :cond_0
    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_0
    move-object v1, p3

    .line 328
    if-lez p1, :cond_1

    if-lez p2, :cond_1

    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_1
    sget-object p3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->zero_size:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1
    move-object v2, p3

    .line 329
    const-string p3, "fault_naming"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getTag()Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    filled-new-array {p3, p1, p2}, [I

    move-result-object v5

    .line 327
    const-wide/16 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 330
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 332
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 333
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 334
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    .line 335
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-nez v2, :cond_0

    mul-float/2addr v0, v0

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    mul-float/2addr v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    .line 336
    const/4 p1, 0x0

    return p1

    .line 337
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 344
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onVisibilityChanged(Landroid/view/View;I)V

    .line 345
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 346
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 340
    invoke-super {p0, p1}, Landroid/widget/TextView;->onWindowVisibilityChanged(I)V

    .line 341
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;->recordVisibility()V

    .line 342
    return-void
.end method
