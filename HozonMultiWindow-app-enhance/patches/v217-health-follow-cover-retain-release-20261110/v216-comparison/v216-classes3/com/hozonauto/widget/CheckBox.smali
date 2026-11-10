.class public Lcom/hozonauto/widget/CheckBox;
.super Landroid/widget/RelativeLayout;
.source "CheckBox.java"

# interfaces
.implements Landroid/widget/Checkable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private final interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

.field private ivChecked:Landroid/widget/ImageView;

.field private ivUnChecked:Landroid/widget/ImageView;

.field private mBroadcasting:Z

.field private mChecked:Z

.field private mMaxWidth:I

.field private mOnCheckedChangeListener:Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;

.field private textLeftMargin:I

.field private textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/CheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/CheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    .line 30
    iput p2, p0, Lcom/hozonauto/widget/CheckBox;->mMaxWidth:I

    const/4 p2, 0x0

    .line 33
    iput-boolean p2, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    .line 43
    new-instance p2, Lcom/hozonauto/widget/animation/BezierInterpolator;

    const/high16 p3, 0x3f800000    # 1.0f

    const v0, 0x3ea8f5c3    # 0.33f

    const v1, 0x3f2e147b    # 0.68f

    invoke-direct {p2, v0, p3, v1, p3}, Lcom/hozonauto/widget/animation/BezierInterpolator;-><init>(FFFF)V

    iput-object p2, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 57
    new-instance p2, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p2, p0, Lcom/hozonauto/widget/CheckBox;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 58
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->checkbox:I

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 59
    sget p2, Lcom/hozon/R$id;->iv_checked:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    .line 60
    sget p3, Lcom/hozon/R$drawable;->checkbox_selected_normal:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 61
    sget p2, Lcom/hozon/R$id;->iv_unchecked:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    .line 62
    sget p2, Lcom/hozon/R$drawable;->checkbox_unselect_normal:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 63
    sget p1, Lcom/hozon/R$id;->text:I

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/CheckBox;->textView:Landroid/widget/TextView;

    .line 65
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 66
    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput p1, p0, Lcom/hozonauto/widget/CheckBox;->textLeftMargin:I

    .line 68
    iget-object p1, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->isEnabled()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/CheckBox;->setEnabled(Z)V

    .line 72
    sget-object p1, Lcom/hozonauto/widget/-$$Lambda$CheckBox$7silyxuOuA2YOrmvOQErUdULoOA;->INSTANCE:Lcom/hozonauto/widget/-$$Lambda$CheckBox$7silyxuOuA2YOrmvOQErUdULoOA;

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private animActionCancel()V
    .registers 4

    .line 179
    invoke-virtual {p0}, Lcom/hozonauto/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    goto :goto_b

    :cond_9
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    .line 180
    :goto_b
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 181
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 182
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/-$$Lambda$CheckBox$kjwjCAdz1vZo5ZD4OLpkq2rc8no;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/-$$Lambda$CheckBox$kjwjCAdz1vZo5ZD4OLpkq2rc8no;-><init>(Lcom/hozonauto/widget/CheckBox;)V

    .line 183
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 184
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private animActionDown()V
    .registers 6

    .line 163
    invoke-virtual {p0}, Lcom/hozonauto/widget/CheckBox;->isChecked()Z

    move-result v0

    const-wide/16 v1, 0xc8

    const v3, 0x3f733333    # 0.95f

    if-nez v0, :cond_27

    .line 164
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 165
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 166
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 171
    :cond_27
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 172
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 173
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 174
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 175
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private animActionUp()V
    .registers 8

    .line 188
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 189
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 190
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 191
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0xc8

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v5, 0x3f800000    # 1.0f

    .line 192
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v6, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 193
    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 194
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 196
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    const/4 v6, 0x0

    if-eqz v0, :cond_58

    .line 197
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 198
    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 199
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/-$$Lambda$CheckBox$olkC_fFpDRsbgXhmrohHUMSR2Vs;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/-$$Lambda$CheckBox$olkC_fFpDRsbgXhmrohHUMSR2Vs;-><init>(Lcom/hozonauto/widget/CheckBox;)V

    .line 200
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 206
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_8b

    .line 208
    :cond_58
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 209
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 210
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 211
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 213
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 214
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 215
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 216
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 221
    :goto_8b
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    .line 222
    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->mOnCheckedChangeListener:Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;

    if-eqz v1, :cond_98

    .line 223
    invoke-interface {v1, p0, v0}, Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;->onCheckedChanged(Lcom/hozonauto/widget/CheckBox;Z)V

    :cond_98
    return-void
.end method

.method private animChecked()V
    .registers 4

    .line 231
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 232
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 233
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 234
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 237
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 238
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 239
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private animUnChecked()V
    .registers 4

    .line 248
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 249
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 250
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->interpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 251
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/-$$Lambda$CheckBox$vM5iuQSlpvaxQHPkt2M2T9tPuRk;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/-$$Lambda$CheckBox$vM5iuQSlpvaxQHPkt2M2T9tPuRk;-><init>(Lcom/hozonauto/widget/CheckBox;)V

    .line 252
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 258
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method static synthetic lambda$new$0(Landroid/view/View;)V
    .registers 1

    return-void
.end method


# virtual methods
.method public isChecked()Z
    .registers 2

    .line 298
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    return v0
.end method

.method public synthetic lambda$animActionCancel$1$CheckBox()V
    .registers 3

    .line 183
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public synthetic lambda$animActionUp$2$CheckBox()V
    .registers 3

    .line 201
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 202
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 203
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 204
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void
.end method

.method public synthetic lambda$animUnChecked$3$CheckBox()V
    .registers 3

    .line 253
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 254
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 255
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 256
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 79
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 80
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/CheckBox;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 85
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 86
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 87
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->checkbox_selected_normal:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 88
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->ivUnChecked:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->checkbox_unselect_normal:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->textView:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    :cond_28
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 92
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/hozonauto/widget/CheckBox;->textView:Landroid/widget/TextView;

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_3d
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ev"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method protected onMeasure(II)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 119
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 123
    iget-object v1, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v1, p1, p2}, Landroid/widget/ImageView;->measure(II)V

    .line 124
    iget v1, p0, Lcom/hozonauto/widget/CheckBox;->mMaxWidth:I

    if-lez v1, :cond_1e

    if-ge v1, v0, :cond_1e

    .line 125
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->textView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/CheckBox;->ivChecked:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/hozonauto/widget/CheckBox;->textLeftMargin:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 128
    :cond_1e
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 138
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_b

    .line 139
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 142
    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_20

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_18

    goto :goto_23

    .line 155
    :cond_18
    invoke-direct {p0}, Lcom/hozonauto/widget/CheckBox;->animActionCancel()V

    goto :goto_23

    .line 150
    :cond_1c
    invoke-direct {p0}, Lcom/hozonauto/widget/CheckBox;->animActionUp()V

    goto :goto_23

    .line 145
    :cond_20
    invoke-direct {p0}, Lcom/hozonauto/widget/CheckBox;->animActionDown()V

    .line 159
    :goto_23
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setChecked(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "checked"
        }
    .end annotation

    .line 273
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    if-eq v0, p1, :cond_23

    .line 274
    iput-boolean p1, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    .line 277
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mBroadcasting:Z

    if-eqz v0, :cond_b

    return-void

    :cond_b
    const/4 v0, 0x1

    .line 280
    iput-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mBroadcasting:Z

    if-eqz p1, :cond_14

    .line 283
    invoke-direct {p0}, Lcom/hozonauto/widget/CheckBox;->animChecked()V

    goto :goto_17

    .line 285
    :cond_14
    invoke-direct {p0}, Lcom/hozonauto/widget/CheckBox;->animUnChecked()V

    .line 288
    :goto_17
    iget-object p1, p0, Lcom/hozonauto/widget/CheckBox;->mOnCheckedChangeListener:Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;

    if-eqz p1, :cond_20

    .line 289
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    invoke-interface {p1, p0, v0}, Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;->onCheckedChanged(Lcom/hozonauto/widget/CheckBox;Z)V

    :cond_20
    const/4 p1, 0x0

    .line 291
    iput-boolean p1, p0, Lcom/hozonauto/widget/CheckBox;->mBroadcasting:Z

    :cond_23
    return-void
.end method

.method public setEnabled(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 263
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    if-eqz p1, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_8
    const p1, 0x3e99999a    # 0.3f

    .line 265
    :goto_b
    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setAlpha(F)V

    return-void
.end method

.method public setMaxWidth(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxPixels"
        }
    .end annotation

    .line 102
    iput p1, p0, Lcom/hozonauto/widget/CheckBox;->mMaxWidth:I

    return-void
.end method

.method public setOnCheckedChangeListener(Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/hozonauto/widget/CheckBox;->mOnCheckedChangeListener:Lcom/hozonauto/widget/CheckBox$OnCheckedChangeListener;

    return-void
.end method

.method public setText(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "strId"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->textView:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/hozonauto/widget/CheckBox;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public toggle()V
    .registers 2

    .line 303
    iget-boolean v0, p0, Lcom/hozonauto/widget/CheckBox;->mChecked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
