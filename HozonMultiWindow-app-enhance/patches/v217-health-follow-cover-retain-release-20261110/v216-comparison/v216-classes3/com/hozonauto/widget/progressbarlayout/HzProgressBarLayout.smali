.class public Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "HzProgressBarLayout.java"

# interfaces
.implements Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

.field private isEnable:Z

.field private ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

.field private mCurProgress:I

.field private mHasPop:Z

.field private mMaxProgress:I

.field private mMinControlProgress:I

.field private mMinProgress:I

.field private mStartIconRes:I

.field private mStartTextStr:Ljava/lang/String;

.field private progress:Landroidx/appcompat/widget/AppCompatTextView;

.field private final relPop:Landroid/widget/RelativeLayout;

.field private startText:Landroidx/appcompat/widget/AppCompatTextView;

.field private tvpopprogress:Landroidx/appcompat/widget/AppCompatTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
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
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    const/4 v0, -0x1

    .line 52
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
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
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 41
    iput-boolean p3, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->isEnable:Z

    .line 44
    iput-boolean p3, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mHasPop:Z

    .line 58
    sget-object v0, Lcom/hozon/R$styleable;->HzProgressBarLayout:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 59
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_android_max:I

    const/16 v1, 0x64

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mMaxProgress:I

    .line 60
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_android_min:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mMinProgress:I

    .line 61
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_android_progress:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mCurProgress:I

    .line 62
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_hz_progress_minControl:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mMinControlProgress:I

    .line 63
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_hz_progress_isEnable:I

    invoke-virtual {p2, v0, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->isEnable:Z

    .line 64
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_hz_progress_startIcon:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mStartIconRes:I

    .line 65
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_hz_progress_startText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mStartTextStr:Ljava/lang/String;

    .line 66
    sget v0, Lcom/hozon/R$styleable;->HzProgressBarLayout_hz_progress_hasPop:I

    invoke-virtual {p2, v0, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mHasPop:Z

    .line 68
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 70
    sget p2, Lcom/hozon/R$layout;->progressbar_layout:I

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 71
    sget p2, Lcom/hozon/R$id;->tv_start_text:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->startText:Landroidx/appcompat/widget/AppCompatTextView;

    .line 72
    sget p2, Lcom/hozon/R$id;->tv_progress:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    .line 73
    sget p2, Lcom/hozon/R$id;->hzSeekBar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    .line 74
    sget p2, Lcom/hozon/R$id;->rel_pop:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    .line 75
    sget p2, Lcom/hozon/R$id;->tv_popprogress:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->tvpopprogress:Landroidx/appcompat/widget/AppCompatTextView;

    .line 76
    sget p2, Lcom/hozon/R$id;->iv_starticon:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

    .line 78
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {p1, p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setOnPopChangeListener(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;)V

    .line 82
    iget-boolean p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->isEnable:Z

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setEnable(Z)V

    .line 83
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->startText:Landroidx/appcompat/widget/AppCompatTextView;

    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mStartTextStr:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mStartIconRes:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setStartIconRes(I)V

    .line 85
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mMinControlProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setMinControlProgress(I)V

    .line 86
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mCurProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setCurProgress(I)V

    .line 87
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mMaxProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setMax(I)V

    .line 88
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mMinProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setMin(I)V

    .line 90
    invoke-virtual {p0}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->setTextTypeFace()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;)Landroid/widget/RelativeLayout;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    return-object p0
.end method


# virtual methods
.method public getEnable()Z
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable()Z

    move-result v0

    return v0
.end method

.method public getHasPop()Z
    .registers 2

    .line 137
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public setCurProgress(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setCurProgress(I)V

    .line 159
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->tvpopprogress:Landroidx/appcompat/widget/AppCompatTextView;

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mCurProgress:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setDragable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canDrag"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setDragable(Z)V

    return-void
.end method

.method public setEnable(Z)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isEnable"
        }
    .end annotation

    .line 107
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x3

    new-array v2, v1, [F

    .line 108
    fill-array-data v2, :array_78

    const-string v3, "scaleX"

    invoke-static {p0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    new-array v4, v1, [F

    .line 109
    fill-array-data v4, :array_82

    const-string v5, "scaleY"

    invoke-static {p0, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 114
    iget-object v6, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v7, v1, [F

    fill-array-data v7, :array_8c

    invoke-static {v6, v3, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 115
    iget-object v7, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v8, v1, [F

    fill-array-data v8, :array_96

    invoke-static {v7, v5, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    .line 117
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

    new-array v9, v1, [F

    fill-array-data v9, :array_a0

    invoke-static {v8, v3, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 118
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

    new-array v9, v1, [F

    fill-array-data v9, :array_aa

    invoke-static {v8, v5, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    const-wide/16 v8, 0x226

    .line 120
    invoke-virtual {v0, v8, v9}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 121
    new-instance v8, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v8}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v8}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v8, 0x7

    new-array v8, v8, [Landroid/animation/Animator;

    const/4 v9, 0x0

    aput-object v2, v8, v9

    const/4 v2, 0x1

    aput-object v4, v8, v2

    const/4 v2, 0x2

    aput-object v6, v8, v2

    aput-object v6, v8, v1

    const/4 v1, 0x4

    aput-object v7, v8, v1

    const/4 v1, 0x5

    aput-object v3, v8, v1

    const/4 v1, 0x6

    aput-object v5, v8, v1

    .line 122
    invoke-virtual {v0, v8}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 124
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 125
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setEnable(Z)V

    return-void

    :array_78
    .array-data 4
        0x3f800000    # 1.0f
        0x3f83d70a    # 1.03f
        0x3f800000    # 1.0f
    .end array-data

    :array_82
    .array-data 4
        0x3f800000    # 1.0f
        0x3f83d70a    # 1.03f
        0x3f800000    # 1.0f
    .end array-data

    :array_8c
    .array-data 4
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
    .end array-data

    :array_96
    .array-data 4
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
    .end array-data

    :array_a0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
    .end array-data

    :array_aa
    .array-data 4
        0x3f800000    # 1.0f
        0x3f866666    # 1.05f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setHasPop(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hasPop"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    goto :goto_7

    :cond_6
    const/4 p1, 0x4

    :goto_7
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public setMax(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxProgress"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setMax(I)V

    return-void
.end method

.method public setMin(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minProgress"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setMin(I)V

    return-void
.end method

.method public setMinControlProgress(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minControlProgress"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setMinControlProgress(I)V

    return-void
.end method

.method public setOnSeekBarChangeListener(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->hzSeekBarfirst:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setOnSeekBarChangeListener(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public setStartIconRes(I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconRes"
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->startText:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    if-eqz p1, :cond_2b

    .line 147
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 148
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 149
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/hozon/R$dimen;->px_5:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_3f

    .line 153
    :cond_2b
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/hozon/R$dimen;->px_18:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 154
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->ivStaratIconView:Landroidx/appcompat/widget/AppCompatImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_3f
    return-void
.end method

.method public setTextTypeFace()V
    .registers 3

    .line 94
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 98
    :cond_7
    sget v1, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 99
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->startText:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 100
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 101
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->tvpopprogress:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public showEndTextView(Ljava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "str"
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 239
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    shr-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setPivotX(F)V

    .line 240
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setPivotY(F)V

    .line 242
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    const/4 v1, 0x3

    new-array v3, v1, [F

    fill-array-data v3, :array_98

    const-string v4, "scaleX"

    invoke-static {v0, v4, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 243
    iget-object v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    new-array v5, v1, [F

    fill-array-data v5, :array_a2

    const-string v6, "scaleY"

    invoke-static {v3, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 244
    iget-object v5, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    const/4 v7, 0x2

    new-array v8, v7, [F

    fill-array-data v8, :array_ac

    const-string v9, "alpha"

    invoke-static {v5, v9, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 247
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v10, v1, [F

    fill-array-data v10, :array_b4

    invoke-static {v8, v4, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 248
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v10, v1, [F

    fill-array-data v10, :array_be

    invoke-static {v8, v6, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 249
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v10, v7, [F

    fill-array-data v10, :array_c8

    invoke-static {v8, v9, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    const-wide/16 v9, 0xfa

    .line 251
    invoke-virtual {p1, v9, v10}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 252
    new-instance v9, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v9}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v9}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v9, 0x6

    new-array v9, v9, [Landroid/animation/Animator;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    aput-object v3, v9, v2

    aput-object v5, v9, v7

    aput-object v4, v9, v1

    const/4 v0, 0x4

    aput-object v6, v9, v0

    const/4 v0, 0x5

    aput-object v8, v9, v0

    .line 253
    invoke-virtual {p1, v9}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 254
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    .line 256
    new-instance v0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout$1;-><init>(Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;)V

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_98
    .array-data 4
        0x3f800000    # 1.0f
        0x3f828f5c    # 1.02f
        0x3f000000    # 0.5f
    .end array-data

    :array_a2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f828f5c    # 1.02f
        0x3f000000    # 0.5f
    .end array-data

    :array_ac
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_b4
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8ccccd    # 1.1f
        0x3f800000    # 1.0f
    .end array-data

    :array_be
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8ccccd    # 1.1f
        0x3f800000    # 1.0f
    .end array-data

    :array_c8
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public showPopWindow(Ljava/lang/String;I)V
    .registers 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "str",
            "x"
        }
    .end annotation

    .line 195
    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->mHasPop:Z

    if-nez v0, :cond_5

    return-void

    .line 198
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    int-to-float p2, p2

    .line 199
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_14:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr p2, v1

    float-to-int p2, p2

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 201
    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->tvpopprogress:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getAlpha()F

    move-result p1

    float-to-double p1, p1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double p1, p1, v0

    if-nez p1, :cond_bd

    .line 205
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 206
    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 208
    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    shr-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/widget/RelativeLayout;->setPivotX(F)V

    .line 209
    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/widget/RelativeLayout;->setPivotY(F)V

    .line 211
    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    const/4 v1, 0x4

    new-array v3, v1, [F

    fill-array-data v3, :array_be

    const-string v4, "scaleX"

    invoke-static {p2, v4, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    .line 212
    iget-object v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    new-array v5, v1, [F

    fill-array-data v5, :array_ca

    const-string v6, "scaleY"

    invoke-static {v3, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 213
    iget-object v5, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->relPop:Landroid/widget/RelativeLayout;

    const/4 v7, 0x2

    new-array v8, v7, [F

    fill-array-data v8, :array_d6

    const-string v9, "alpha"

    invoke-static {v5, v9, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 216
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v10, 0x3

    new-array v11, v10, [F

    fill-array-data v11, :array_de

    invoke-static {v8, v4, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 217
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v11, v10, [F

    fill-array-data v11, :array_e8

    invoke-static {v8, v6, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 218
    iget-object v8, p0, Lcom/hozonauto/widget/progressbarlayout/HzProgressBarLayout;->progress:Landroidx/appcompat/widget/AppCompatTextView;

    new-array v11, v7, [F

    fill-array-data v11, :array_f2

    invoke-static {v8, v9, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    const-wide/16 v11, 0x1ae

    .line 220
    invoke-virtual {p1, v11, v12}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 221
    new-instance v9, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v9}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v9}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v9, 0x6

    new-array v9, v9, [Landroid/animation/Animator;

    aput-object p2, v9, v0

    aput-object v3, v9, v2

    aput-object v5, v9, v7

    aput-object v4, v9, v10

    aput-object v6, v9, v1

    const/4 p2, 0x5

    aput-object v8, v9, p2

    .line 222
    invoke-virtual {p1, v9}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 223
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    :cond_bd
    return-void

    :array_be
    .array-data 4
        0x0
        0x3f91eb85    # 1.14f
        0x3f7d70a4    # 0.99f
        0x3f800000    # 1.0f
    .end array-data

    :array_ca
    .array-data 4
        0x0
        0x3f91eb85    # 1.14f
        0x3f7d70a4    # 0.99f
        0x3f800000    # 1.0f
    .end array-data

    :array_d6
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_de
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8ccccd    # 1.1f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_e8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8ccccd    # 1.1f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_f2
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
