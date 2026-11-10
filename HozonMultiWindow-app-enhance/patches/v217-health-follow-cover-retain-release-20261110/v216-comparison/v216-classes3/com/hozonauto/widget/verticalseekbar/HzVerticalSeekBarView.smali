.class public final Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "HzVerticalSeekBarView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private groupName:Landroidx/appcompat/widget/AppCompatTextView;

.field private ivMute:Landroidx/appcompat/widget/AppCompatImageView;

.field private final mUiThreadId:J

.field private onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

.field private tvVolume:Landroidx/appcompat/widget/AppCompatTextView;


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

    .line 27
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 14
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

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->mUiThreadId:J

    .line 37
    sget-object p3, Lcom/hozon/R$styleable;->HzVerticalSeekBarView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 38
    sget p3, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_max:I

    const/16 v0, 0x1e

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    .line 39
    sget v0, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_min:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    .line 40
    sget v2, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_progress:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    .line 41
    sget v3, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_verticalDrawable:I

    const/4 v4, -0x1

    invoke-virtual {p2, v3, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    .line 42
    sget v5, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_name:I

    invoke-virtual {p2, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 43
    sget v6, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_icon:I

    invoke-virtual {p2, v6, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    .line 44
    sget v7, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_enable:I

    invoke-virtual {p2, v7, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v7

    .line 45
    sget v8, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_limit:I

    invoke-virtual {p2, v8, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    .line 46
    sget v8, Lcom/hozon/R$styleable;->HzVerticalSeekBarView_hz_vertical_minchangecolor:I

    const/4 v9, 0x1

    invoke-virtual {p2, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 47
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 49
    sget p2, Lcom/hozon/R$layout;->vertical_view_seekbar:I

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 50
    sget v8, Lcom/hozon/R$id;->vertical_seekbar:I

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    iput-object v8, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    .line 51
    sget v8, Lcom/hozon/R$id;->tv_value:I

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object v8, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->tvVolume:Landroidx/appcompat/widget/AppCompatTextView;

    .line 52
    sget v8, Lcom/hozon/R$id;->iv_mute:I

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object v8, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->ivMute:Landroidx/appcompat/widget/AppCompatImageView;

    .line 53
    sget v8, Lcom/hozon/R$id;->tv_group_name:I

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object p2, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->groupName:Landroidx/appcompat/widget/AppCompatTextView;

    .line 56
    iget-object p2, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 57
    iget-object p2, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p2, v0}, Landroid/widget/SeekBar;->setMin(I)V

    .line 59
    invoke-virtual {p0, v2}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->setProgress(I)V

    if-eq v3, v4, :cond_96

    .line 61
    iget-object p2, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-static {p1, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_96
    if-eq v6, v4, :cond_9d

    .line 64
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->ivMute:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {p1, v6}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 66
    :cond_9d
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->groupName:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p1, v7}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 68
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p1, v1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->setLimit(Z)V

    .line 69
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p1, p0}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private upgradeUI(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    if-gt p1, v0, :cond_29

    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMin()I

    move-result v0

    if-ge p1, v0, :cond_11

    goto :goto_29

    .line 88
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->setProgress(I)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->tvVolume:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_29

    .line 90
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->tvVolume:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_29
    :goto_29
    return-void
.end method


# virtual methods
.method public getProgress()I
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    return v0
.end method

.method public synthetic lambda$setProgress$0$HzVerticalSeekBarView(I)V
    .registers 2

    .line 76
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->upgradeUI(I)V

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "seekBar",
            "progress",
            "fromUser"
        }
    .end annotation

    if-eqz p3, :cond_5

    .line 107
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->setProgress(I)V

    .line 109
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v0, :cond_c

    .line 110
    invoke-interface {v0, p1, p2, p3}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    :cond_c
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "seekBar"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v0, :cond_7

    .line 117
    invoke-interface {v0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_7
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "seekBar"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v0, :cond_7

    .line 124
    invoke-interface {v0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_7
    return-void
.end method

.method public setIconSelected(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "select"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->ivMute:Landroidx/appcompat/widget/AppCompatImageView;

    if-nez v0, :cond_5

    return-void

    .line 143
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    return-void
.end method

.method public setLimit(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limit"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->setLimit(Z)V

    return-void
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onSeekBarChangeListener"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->onSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-void
.end method

.method public setProgress(I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 73
    iget-wide v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->mUiThreadId:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_12

    .line 74
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->upgradeUI(I)V

    goto :goto_1a

    .line 76
    :cond_12
    new-instance v0, Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/widget/verticalseekbar/-$$Lambda$HzVerticalSeekBarView$utJHbNaXqc-e_lBFK1CzAcJ7UvE;-><init>(Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;I)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    :goto_1a
    return-void
.end method

.method public setRotateValue(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->seekBar:Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->setRotateValue(I)V

    return-void
.end method

.method public setVolumeVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/HzVerticalSeekBarView;->tvVolume:Landroidx/appcompat/widget/AppCompatTextView;

    if-nez v0, :cond_5

    return-void

    .line 136
    :cond_5
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
