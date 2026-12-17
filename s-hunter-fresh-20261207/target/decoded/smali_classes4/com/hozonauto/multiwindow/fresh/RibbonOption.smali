.class public final Lcom/hozonauto/multiwindow/fresh/RibbonOption;
.super Landroid/widget/TextView;
.source "RibbonOption.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;
    }
.end annotation


# instance fields
.field private drawn:Z

.field private final label:Ljava/lang/String;

.field private final option:I

.field private final ring:Landroid/graphics/drawable/GradientDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->ring:Landroid/graphics/drawable/GradientDrawable;

    .line 28
    const-string p1, "nnp"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getTag()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 p2, 0x8

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    const-string p1, "hold"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_0

    .line 29
    :cond_1
    const-string p1, "lcc"

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    move p1, p2

    :goto_0
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    .line 30
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    if-ne p1, v2, :cond_3

    const-string p1, "NNP \u8f68\u8ff9\u589e\u5f3a"

    goto :goto_1

    :cond_3
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    if-ne p1, v1, :cond_4

    const-string p1, "\u6682\u505c\u4fdd\u6301"

    goto :goto_1

    .line 31
    :cond_4
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    if-ne p1, v0, :cond_5

    const-string p1, "LCC \u8272\u5e26"

    goto :goto_1

    :cond_5
    const-string p1, "SR \u73af\u5883\u91c7\u96c6"

    :goto_1
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->label:Ljava/lang/String;

    .line 32
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->ring:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 33
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->ring:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 34
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setGravity(I)V

    .line 35
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setTypeface(Landroid/graphics/Typeface;)V

    .line 36
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    if-eq p1, v2, :cond_7

    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    if-ne p1, v0, :cond_6

    goto :goto_2

    :cond_6
    move v1, v2

    :cond_7
    :goto_2
    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setMaxLines(I)V

    .line 37
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setIncludeFontPadding(Z)V

    .line 38
    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setPadding(IIII)V

    .line 39
    invoke-virtual {p0, v2}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setFocusable(Z)V

    .line 40
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    if-ne p1, p2, :cond_8

    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 42
    :cond_8
    return-void
.end method

.method private refresh()V
    .locals 5

    .line 57
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v0

    .line 58
    if-eqz v0, :cond_0

    const v1, -0xcb6401

    goto :goto_0

    :cond_0
    const v1, -0x4e4337

    .line 59
    :goto_0
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->ring:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x20

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 60
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->ring:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_1

    const v3, -0xefd7bc

    goto :goto_1

    :cond_1
    const v3, -0xe3d8cd

    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 61
    invoke-virtual {p0, v1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setTextColor(I)V

    .line 62
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setSelected(Z)V

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_2

    const-string v0, "\u5df2\u5f00\u542f"

    goto :goto_2

    :cond_2
    const-string v0, "\u5df2\u5173\u95ed"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 64
    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3

    const-string v1, "\uff0c\u957f\u6309\u67e5\u770b\u8be6\u60c5\u548c\u5bfc\u51fa\u8bca\u65ad"

    goto :goto_3

    :cond_3
    const-string v1, ""

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 65
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->drawn:Z

    .line 66
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->invalidate()V

    .line 67
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 45
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 46
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 47
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->refresh()V

    .line 48
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->isShown()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->isAttachedToWindow()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 81
    :cond_0
    :try_start_0
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->options()I

    move-result v0

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->option(IILcom/hozonauto/multiwindow/fresh/Diagnostic$Result;)V

    .line 82
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->toggle(Landroid/content/Context;I)I

    move-result p1

    .line 83
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->refresh()V

    .line 84
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static {v0, p1, v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->option(IILcom/hozonauto/multiwindow/fresh/Diagnostic$Result;)V

    .line 85
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->label:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_1
    const-string v0, "\u5df2\u5173\u95ed"

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff0c\u957f\u6309\u53ef\u9884\u89c8\u548c\u5bfc\u51fa\u8bca\u65ad"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 87
    :cond_2
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff0c\u4ec5\u9002\u7528\u4e8e\u5df2\u5f00\u542f\u7684\u8f68\u8ff9"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    :cond_3
    goto :goto_1

    .line 88
    :catch_0
    move-exception p1

    .line 89
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    const/4 v0, -0x1

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->option(IILcom/hozonauto/multiwindow/fresh/Diagnostic$Result;)V

    .line 90
    const-string p1, "\u8bbe\u7f6e\u4fdd\u5b58\u5931\u8d25"

    .line 92
    :goto_1
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 93
    return-void

    .line 78
    :cond_4
    :goto_2
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 70
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 71
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->drawn:Z

    if-nez p1, :cond_0

    .line 72
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->drawn:Z

    .line 73
    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->isSelected()Z

    move-result v3

    const-wide/16 v4, -0x1

    const/4 v1, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->buttonDraw(Landroid/widget/TextView;ZIIJ)V

    .line 75
    :cond_0
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 96
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->isShown()Z

    move-result p1

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    goto :goto_2

    .line 97
    :cond_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->recentLane()[F

    move-result-object p1

    .line 98
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u91c7\u96c6\u5df2\u5173\u95ed"

    goto :goto_0

    :cond_1
    if-nez p1, :cond_2

    const-string v0, "\u6700\u8fd1 5 \u79d2\u6ca1\u6709\u6709\u6548\u8f66\u9053"

    goto :goto_0

    :cond_2
    const-string v0, "\u6700\u8fd1\u4e00\u6b21\u8f66\u9053\u91c7\u6837"

    .line 99
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "SR \u73af\u5883\u91c7\u96c6"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u3002\u5f00\u542f\u540e\u6bcf\u79d2\u6700\u591a\u8bb0\u5f55\u4e00\u6b21\u8f66\u9053\u6458\u8981\u3002\u5f69\u8679\u4ec5\u4f5c\u9884\u89c8\uff0c\u8bf7\u9a7b\u8f66\u64cd\u4f5c\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 101
    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/RibbonOption$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$1;-><init>(Lcom/hozonauto/multiwindow/fresh/RibbonOption;)V

    .line 102
    const-string v2, "\u5bfc\u51fa\u8bca\u65ad"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 105
    if-eqz p1, :cond_3

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;-><init>(Landroid/content/Context;[F)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 106
    :cond_3
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    goto :goto_1

    .line 107
    :catch_0
    move-exception p1

    .line 108
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->option:I

    const/4 v0, -0x1

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->option(IILcom/hozonauto/multiwindow/fresh/Diagnostic$Result;)V

    .line 110
    :goto_1
    const/4 p1, 0x1

    return p1

    .line 96
    :cond_4
    :goto_2
    const/4 p1, 0x0

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 51
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->onSizeChanged(IIII)V

    .line 52
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->getMaxLines()I

    move-result p2

    const/4 p3, 0x2

    if-ne p2, p3, :cond_0

    const p2, 0x3e6b851f    # 0.23f

    goto :goto_0

    :cond_0
    const p2, 0x3e8a3d71    # 0.27f

    :goto_0
    mul-float/2addr p1, p2

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->setTextSize(IF)V

    .line 53
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption;->refresh()V

    .line 54
    return-void
.end method
