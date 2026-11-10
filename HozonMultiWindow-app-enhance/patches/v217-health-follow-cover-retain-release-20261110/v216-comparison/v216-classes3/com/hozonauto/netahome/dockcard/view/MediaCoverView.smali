.class public Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
.super Landroid/widget/RelativeLayout;
.source "MediaCoverView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$MyInterpolator;
    }
.end annotation


# instance fields
.field private coverAnim:Landroid/animation/ObjectAnimator;

.field private ivCover:Landroid/widget/ImageView;

.field private ivStylus:Landroid/widget/ImageView;

.field private mPlaying:Z

.field private stylusAnim:Landroid/animation/ObjectAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    sget p2, Lcom/hozonauto/netahome/dockcard/R$layout;->dock_card_media_cover:I

    invoke-static {p1, p2, p0}, Landroid/widget/RelativeLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 45
    sget p2, Lcom/hozonauto/netahome/dockcard/R$id;->iv_stylus:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivStylus:Landroid/widget/ImageView;

    .line 46
    sget p2, Lcom/hozonauto/netahome/dockcard/R$id;->iv_cover:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivCover:Landroid/widget/ImageView;

    .line 47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivStylus:Landroid/widget/ImageView;

    if-eqz p1, :cond_2d

    const/high16 p2, 0x41900000    # 18.0f

    .line 48
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setPivotX(F)V

    .line 49
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivStylus:Landroid/widget/ImageView;

    const/high16 p2, 0x43020000    # 130.0f

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setPivotY(F)V

    :cond_2d
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 54
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private startPlay()V
    .registers 9

    .line 84
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x320

    const-string v3, "rotation"

    const/4 v4, 0x2

    if-nez v0, :cond_1a

    .line 85
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivStylus:Landroid/widget/ImageView;

    new-array v5, v4, [F

    fill-array-data v5, :array_a6

    invoke-static {v0, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    .line 89
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    const/4 v5, 0x1

    if-nez v0, :cond_46

    .line 90
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivCover:Landroid/widget/ImageView;

    new-array v6, v4, [F

    fill-array-data v6, :array_ae

    invoke-static {v0, v3, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v6, 0x2ee0

    .line 91
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    const/4 v3, -0x1

    .line 92
    invoke-virtual {v0, v3}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 93
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v5}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 94
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    new-instance v3, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$MyInterpolator;

    const/4 v6, 0x0

    invoke-direct {v3, v6}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$MyInterpolator;-><init>(Lcom/hozonauto/netahome/dockcard/view/MediaCoverView$1;)V

    invoke-virtual {v0, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 97
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 98
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->resume()V

    goto :goto_59

    .line 100
    :cond_54
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 103
    :goto_59
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_90

    .line 104
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->pause()V

    const/4 v0, 0x0

    .line 106
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_75

    .line 108
    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 111
    :cond_75
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    new-array v2, v4, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/high16 v3, 0x41900000    # 18.0f

    aput v3, v2, v5

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 112
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    sub-float v0, v3, v0

    div-float/2addr v0, v3

    const/high16 v2, 0x44480000    # 800.0f

    mul-float/2addr v0, v2

    float-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    goto :goto_9f

    .line 114
    :cond_90
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    new-array v3, v4, [F

    fill-array-data v3, :array_b6

    invoke-virtual {v0, v3}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 115
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 117
    :goto_9f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_a6
    .array-data 4
        0x0
        0x41900000    # 18.0f
    .end array-data

    :array_ae
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data

    :array_b6
    .array-data 4
        0x0
        0x41900000    # 18.0f
    .end array-data
.end method

.method private stopPlay()V
    .registers 6

    .line 121
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    if-nez v0, :cond_9

    goto :goto_63

    .line 125
    :cond_9
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 126
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->pause()V

    .line 129
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_4d

    .line 130
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->pause()V

    .line 132
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_32

    .line 134
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_33

    :cond_32
    move v0, v2

    .line 137
    :goto_33
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    new-array v1, v1, [F

    const/4 v4, 0x0

    aput v0, v1, v4

    const/4 v4, 0x1

    aput v2, v1, v4

    invoke-virtual {v3, v1}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 138
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    const/high16 v2, 0x41900000    # 18.0f

    div-float/2addr v0, v2

    const/high16 v2, 0x44480000    # 800.0f

    mul-float/2addr v0, v2

    float-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    goto :goto_5e

    .line 140
    :cond_4d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    new-array v1, v1, [F

    fill-array-data v1, :array_64

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 141
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x320

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 143
    :goto_5e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stylusAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    :cond_63
    :goto_63
    return-void

    :array_64
    .array-data 4
        0x41900000    # 18.0f
        0x0
    .end array-data
.end method


# virtual methods
.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 16
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 16
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public resetCoverAnim()V
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_7

    .line 149
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 151
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivCover:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    return-void
.end method

.method public setCover(Landroid/graphics/Bitmap;)V
    .registers 3

    if-nez p1, :cond_a

    .line 59
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivCover:Landroid/widget/ImageView;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_default_cover_ep32:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_f

    .line 61
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->ivCover:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_f
    return-void
.end method

.method public setPlaying(Z)V
    .registers 4

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPlaying isPlaying="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mPlaying="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->mPlaying:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaCoverView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->mPlaying:Z

    if-ne v0, p1, :cond_36

    if-eqz v0, :cond_35

    .line 69
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    if-eqz p1, :cond_35

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result p1

    if-nez p1, :cond_35

    .line 70
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->coverAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :cond_35
    return-void

    .line 74
    :cond_36
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->mPlaying:Z

    if-eqz p1, :cond_3e

    .line 77
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->startPlay()V

    goto :goto_41

    .line 79
    :cond_3e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->stopPlay()V

    :goto_41
    return-void
.end method
