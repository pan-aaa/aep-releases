.class public Lcom/hozonauto/netahome/dockcard/view/LyricView;
.super Landroid/view/View;
.source "LyricView.java"


# instance fields
.field private curIndex:I

.field private final curPaint:Landroid/text/TextPaint;

.field private final lindSpace:I

.field private final mLineMaxWidth:I

.field private final mLyricList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/text/StaticLayout;",
            ">;"
        }
    .end annotation
.end field

.field private mWidth:I

.field private final norPaint:Landroid/text/TextPaint;

.field private textList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    const/4 p2, -0x1

    .line 33
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curIndex:I

    .line 34
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->textList:Ljava/util/List;

    .line 55
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/hozonauto/netahome/dockcard/R$color;->lyric_normal_text_color:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->font_size_10:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p3

    .line 57
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    const/4 v1, 0x1

    .line 58
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 59
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 60
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 62
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/hozonauto/netahome/dockcard/R$color;->lyric_current_text_color:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    .line 63
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->font_size_12:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p3

    .line 64
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curPaint:Landroid/text/TextPaint;

    .line 65
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 66
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 67
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curPaint:Landroid/text/TextPaint;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_178:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLineMaxWidth:I

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_2:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->lindSpace:I

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V
    .registers 6

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "drawText="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/text/StaticLayout;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LyricView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v0, 0x0

    .line 191
    invoke-virtual {p1, v0, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 192
    invoke-virtual {p2, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 193
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .line 283
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 284
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$color;->lyric_normal_text_color:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    .line 285
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/netahome/dockcard/R$color;->lyric_current_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 286
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 287
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 288
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 198
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mWidth:I

    if-lez v0, :cond_a0

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curIndex:I

    if-gez v0, :cond_a

    goto/16 :goto_a0

    .line 202
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 206
    :cond_13
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 207
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/StaticLayout;

    .line 210
    invoke-virtual {v1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    const/4 v4, 0x3

    const/16 v5, 0x15

    if-ne v3, v4, :cond_30

    int-to-float v0, v5

    .line 217
    invoke-direct {p0, p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    return-void

    :cond_30
    const/16 v6, 0x8a

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/16 v9, 0x4e

    if-ne v3, v7, :cond_58

    .line 223
    iget v3, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curIndex:I

    if-nez v3, :cond_3f

    move v2, v5

    move v5, v6

    goto :goto_44

    :cond_3f
    if-ne v3, v8, :cond_43

    move v2, v9

    goto :goto_44

    :cond_43
    move v5, v2

    :goto_44
    int-to-float v2, v2

    .line 231
    invoke-direct {p0, p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    if-ge v0, v7, :cond_4b

    return-void

    .line 235
    :cond_4b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/StaticLayout;

    int-to-float v1, v5

    .line 236
    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    return-void

    :cond_58
    if-ge v0, v7, :cond_5f

    int-to-float v0, v9

    .line 243
    invoke-direct {p0, p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    return-void

    .line 246
    :cond_5f
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/StaticLayout;

    .line 247
    invoke-virtual {v3}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v10

    if-le v10, v8, :cond_76

    int-to-float v0, v5

    .line 252
    invoke-direct {p0, p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    int-to-float v0, v9

    .line 253
    invoke-direct {p0, p1, v3, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    return-void

    :cond_76
    if-ge v0, v4, :cond_8c

    .line 258
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curIndex:I

    if-nez v0, :cond_7f

    move v5, v6

    :goto_7d
    move v2, v9

    goto :goto_83

    :cond_7f
    if-ne v0, v8, :cond_82

    goto :goto_7d

    :cond_82
    move v5, v2

    :goto_83
    int-to-float v0, v2

    .line 266
    invoke-direct {p0, p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    int-to-float v0, v5

    .line 267
    invoke-direct {p0, p1, v3, v0}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    return-void

    .line 271
    :cond_8c
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/StaticLayout;

    int-to-float v2, v9

    .line 276
    invoke-direct {p0, p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    int-to-float v1, v6

    .line 277
    invoke-direct {p0, p1, v3, v1}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    int-to-float v1, v5

    .line 278
    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->drawText(Landroid/graphics/Canvas;Landroid/text/StaticLayout;F)V

    :cond_a0
    :goto_a0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 75
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-nez p1, :cond_6

    return-void

    .line 80
    :cond_6
    iget p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mWidth:I

    if-eq p1, p2, :cond_f

    .line 81
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mWidth:I

    .line 82
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_f
    return-void
.end method

.method public setTextList(ILjava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTextList "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LyricView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 90
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curIndex:I

    .line 91
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->textList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p2, :cond_158

    .line 93
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_34

    goto/16 :goto_158

    .line 96
    :cond_34
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ltz p1, :cond_158

    if-lt p1, v0, :cond_3e

    goto/16 :goto_158

    .line 101
    :cond_3e
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->textList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 106
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_64

    const-string v2, ""

    .line 107
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    .line 110
    :cond_64
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    .line 114
    :cond_68
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 116
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curPaint:Landroid/text/TextPaint;

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLineMaxWidth:I

    const/4 v5, 0x0

    invoke-static {p2, v5, v2, v3, v4}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v3, 0x3

    .line 117
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->lindSpace:I

    int-to-float v4, v4

    const/high16 v6, 0x3f800000    # 1.0f

    .line 118
    invoke-virtual {v2, v4, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 119
    invoke-virtual {v2, v4}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 120
    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    .line 121
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    invoke-virtual {v2}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v2

    if-lt v2, v3, :cond_a2

    .line 125
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void

    :cond_a2
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v3, :cond_de

    if-nez p1, :cond_b2

    if-le v0, v4, :cond_b2

    .line 131
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    goto :goto_bb

    :cond_b2
    if-ne p1, v4, :cond_bb

    .line 133
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    .line 136
    :cond_bb
    :goto_bb
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLineMaxWidth:I

    invoke-static {p2, v5, p1, v0, v1}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    .line 137
    invoke-virtual {p1, v4}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 138
    invoke-virtual {p1, p2}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    .line 139
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-virtual {p1}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void

    :cond_de
    if-nez p1, :cond_e9

    if-le v0, v4, :cond_e9

    .line 148
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_fc

    :cond_e9
    if-ne p1, v4, :cond_f4

    if-le v0, v3, :cond_f4

    .line 151
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_fc

    :cond_f4
    if-ne p1, v4, :cond_fc

    .line 154
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 158
    :cond_fc
    :goto_fc
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    iget v8, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLineMaxWidth:I

    invoke-static {p2, v5, v2, v7, v8}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    .line 159
    invoke-virtual {p2, v3}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->lindSpace:I

    int-to-float v2, v2

    .line 160
    invoke-virtual {p2, v2, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 161
    invoke-virtual {p2, v2}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p2

    .line 162
    invoke-virtual {p2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p2

    .line 163
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-ne p1, v4, :cond_155

    if-le v0, v3, :cond_155

    .line 166
    invoke-virtual {p2}, Landroid/text/StaticLayout;->getLineCount()I

    move-result p1

    if-le p1, v4, :cond_130

    .line 168
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void

    .line 172
    :cond_130
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 174
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLineMaxWidth:I

    invoke-static {p1, v5, p2, v0, v1}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    .line 175
    invoke-virtual {p1, v4}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 176
    invoke-virtual {p1, p2}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p1

    .line 177
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->mLyricList:Ljava/util/List;

    invoke-virtual {p1}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    :cond_155
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_158
    :goto_158
    return-void
.end method

.method public updateFontSize()V
    .registers 4

    .line 293
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/netahome/dockcard/R$dimen;->font_size_10:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 294
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->norPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 296
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/netahome/dockcard/R$dimen;->font_size_12:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 297
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 299
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->curIndex:I

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/view/LyricView;->textList:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->setTextList(ILjava/util/List;)V

    return-void
.end method
