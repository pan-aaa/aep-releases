.class public Lskin/support/widgetMy/CompassView;
.super Landroid/view/View;
.source "CompassView.java"


# annotations
.annotation runtime Landroid/widget/RemoteViews$RemoteView;
.end annotation


# instance fields
.field private lastDirection:F

.field private mCanvas:Landroid/graphics/Canvas;

.field private mCanvasTranslateX:F

.field private mCanvasTranslateY:F

.field private mCirclePaint:Landroid/graphics/Paint;

.field private mCircleStrokeWidth:F

.field private mDefaultPadding:F

.field private mDefaultTextRectHeight:I

.field private mDirection:F

.field private mDirectionTextSize:F

.field private final mFullCircleValue:I

.field private final mHalfCircleValue:I

.field private mIsChangingTheme:Z

.field private mIsNightMode:Z

.field private mNHandColor:I

.field private mNHandPaint:Landroid/graphics/Paint;

.field private mNHandPath:Landroid/graphics/Path;

.field private mNumColor:I

.field private mNumNightColor:I

.field private mPaddingBottom:F

.field private mPaddingLeft:F

.field private mPaddingRight:F

.field private mPaddingTop:F

.field private mRadius:F

.field private mRotateAnimator:Landroid/animation/ValueAnimator;

.field private mScaleArcPaint:Landroid/graphics/Paint;

.field private mScaleArcRectF:Landroid/graphics/RectF;

.field private mScaleColor:I

.field private mScaleColorNight:I

.field private mScaleLength:F

.field private mScaleLinePaint:Landroid/graphics/Paint;

.field private mSpecialNScaleColor:I

.field private mSpecialNScaleColorNight:I

.field private mSpecialScaleColor:I

.field private mSpecialScaleColorNight:I

.field private mSpecialScaleLinePaint:Landroid/graphics/Paint;

.field private mTextDirectionPaint:Landroid/graphics/Paint;

.field private mTextDirectionRect:Landroid/graphics/Rect;

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextRect:Landroid/graphics/Rect;

.field private mTextSize:F

.field private normalScaleWidth:I

.field private specialScaleWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 99
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string p1, "#666D8C"

    .line 27
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    const-string p1, "#81869F"

    .line 28
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNumNightColor:I

    const-string p1, "#AE2D2D"

    .line 31
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNHandColor:I

    const-string p1, "#1B244E"

    .line 33
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColor:I

    const-string p1, "#A5A9BD"

    .line 34
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColor:I

    const-string p1, "#CCBCBFCE"

    .line 35
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleColor:I

    const-string p1, "#7C7E89"

    .line 37
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColorNight:I

    const-string p1, "#ffffff"

    .line 38
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColorNight:I

    const-string p1, "#323440"

    .line 39
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleColorNight:I

    const p1, 0x3fcccccd    # 1.6f

    .line 40
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->normalScaleWidth:I

    const/high16 p1, 0x40800000    # 4.0f

    .line 41
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->specialScaleWidth:I

    const/4 p1, 0x0

    .line 43
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    .line 45
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41c00000    # 24.0f

    .line 48
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mTextSize:F

    const/high16 v0, 0x42000000    # 32.0f

    .line 50
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mDirectionTextSize:F

    .line 54
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 57
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 59
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mCirclePaint:Landroid/graphics/Paint;

    .line 61
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    .line 65
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleArcPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 71
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDefaultPadding:F

    .line 72
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingLeft:F

    .line 73
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    .line 74
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingRight:F

    .line 75
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingBottom:F

    .line 77
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateX:F

    .line 79
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateY:F

    .line 81
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    .line 83
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    const/high16 v0, 0x40000000    # 2.0f

    .line 85
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mCircleStrokeWidth:F

    .line 88
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    const/16 v1, 0x13

    .line 91
    iput v1, p0, Lskin/support/widgetMy/CompassView;->mDefaultTextRectHeight:I

    const/16 v1, 0x168

    .line 93
    iput v1, p0, Lskin/support/widgetMy/CompassView;->mFullCircleValue:I

    const/16 v1, 0xb4

    .line 94
    iput v1, p0, Lskin/support/widgetMy/CompassView;->mHalfCircleValue:I

    .line 96
    iput-boolean v0, p0, Lskin/support/widgetMy/CompassView;->mIsChangingTheme:Z

    .line 391
    iput p1, p0, Lskin/support/widgetMy/CompassView;->lastDirection:F

    .line 100
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 104
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "#666D8C"

    .line 27
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    const-string p1, "#81869F"

    .line 28
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNumNightColor:I

    const-string p1, "#AE2D2D"

    .line 31
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNHandColor:I

    const-string p1, "#1B244E"

    .line 33
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColor:I

    const-string p1, "#A5A9BD"

    .line 34
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColor:I

    const-string p1, "#CCBCBFCE"

    .line 35
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleColor:I

    const-string p1, "#7C7E89"

    .line 37
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColorNight:I

    const-string p1, "#ffffff"

    .line 38
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColorNight:I

    const-string p1, "#323440"

    .line 39
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleColorNight:I

    const p1, 0x3fcccccd    # 1.6f

    .line 40
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->normalScaleWidth:I

    const/high16 p1, 0x40800000    # 4.0f

    .line 41
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->specialScaleWidth:I

    const/4 p1, 0x0

    .line 43
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    .line 45
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41c00000    # 24.0f

    .line 48
    iput p2, p0, Lskin/support/widgetMy/CompassView;->mTextSize:F

    const/high16 p2, 0x42000000    # 32.0f

    .line 50
    iput p2, p0, Lskin/support/widgetMy/CompassView;->mDirectionTextSize:F

    .line 54
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 57
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 59
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mCirclePaint:Landroid/graphics/Paint;

    .line 61
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    .line 65
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleArcPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 71
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDefaultPadding:F

    .line 72
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingLeft:F

    .line 73
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    .line 74
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingRight:F

    .line 75
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingBottom:F

    .line 77
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateX:F

    .line 79
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateY:F

    .line 81
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    .line 83
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    const/high16 p2, 0x40000000    # 2.0f

    .line 85
    iput p2, p0, Lskin/support/widgetMy/CompassView;->mCircleStrokeWidth:F

    .line 88
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/4 p2, 0x0

    .line 89
    iput-boolean p2, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    const/16 v0, 0x13

    .line 91
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mDefaultTextRectHeight:I

    const/16 v0, 0x168

    .line 93
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mFullCircleValue:I

    const/16 v0, 0xb4

    .line 94
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mHalfCircleValue:I

    .line 96
    iput-boolean p2, p0, Lskin/support/widgetMy/CompassView;->mIsChangingTheme:Z

    .line 391
    iput p1, p0, Lskin/support/widgetMy/CompassView;->lastDirection:F

    .line 105
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 109
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, "#666D8C"

    .line 27
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    const-string p1, "#81869F"

    .line 28
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNumNightColor:I

    const-string p1, "#AE2D2D"

    .line 31
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mNHandColor:I

    const-string p1, "#1B244E"

    .line 33
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColor:I

    const-string p1, "#A5A9BD"

    .line 34
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColor:I

    const-string p1, "#CCBCBFCE"

    .line 35
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleColor:I

    const-string p1, "#7C7E89"

    .line 37
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColorNight:I

    const-string p1, "#ffffff"

    .line 38
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColorNight:I

    const-string p1, "#323440"

    .line 39
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleColorNight:I

    const p1, 0x3fcccccd    # 1.6f

    .line 40
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->normalScaleWidth:I

    const/high16 p1, 0x40800000    # 4.0f

    .line 41
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result p1

    iput p1, p0, Lskin/support/widgetMy/CompassView;->specialScaleWidth:I

    const/4 p1, 0x0

    .line 43
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    .line 45
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41c00000    # 24.0f

    .line 48
    iput p2, p0, Lskin/support/widgetMy/CompassView;->mTextSize:F

    const/high16 p2, 0x42000000    # 32.0f

    .line 50
    iput p2, p0, Lskin/support/widgetMy/CompassView;->mDirectionTextSize:F

    .line 54
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 57
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 59
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mCirclePaint:Landroid/graphics/Paint;

    .line 61
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    .line 65
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleArcPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 71
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDefaultPadding:F

    .line 72
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingLeft:F

    .line 73
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    .line 74
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingRight:F

    .line 75
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingBottom:F

    .line 77
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateX:F

    .line 79
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateY:F

    .line 81
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    .line 83
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    const/high16 p2, 0x40000000    # 2.0f

    .line 85
    iput p2, p0, Lskin/support/widgetMy/CompassView;->mCircleStrokeWidth:F

    .line 88
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/4 p2, 0x0

    .line 89
    iput-boolean p2, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    const/16 p3, 0x13

    .line 91
    iput p3, p0, Lskin/support/widgetMy/CompassView;->mDefaultTextRectHeight:I

    const/16 p3, 0x168

    .line 93
    iput p3, p0, Lskin/support/widgetMy/CompassView;->mFullCircleValue:I

    const/16 p3, 0xb4

    .line 94
    iput p3, p0, Lskin/support/widgetMy/CompassView;->mHalfCircleValue:I

    .line 96
    iput-boolean p2, p0, Lskin/support/widgetMy/CompassView;->mIsChangingTheme:Z

    .line 391
    iput p1, p0, Lskin/support/widgetMy/CompassView;->lastDirection:F

    .line 110
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->initView()V

    return-void
.end method

.method static synthetic access$002(Lskin/support/widgetMy/CompassView;F)F
    .registers 2

    .line 25
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    return p1
.end method

.method private dp2px(F)I
    .registers 3

    .line 459
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 460
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1

    :cond_1a
    float-to-int p1, p1

    return p1
.end method

.method private drawAngleText()V
    .registers 14

    .line 316
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 317
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x2

    .line 318
    div-int/2addr v0, v2

    int-to-float v0, v0

    iget v3, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    sub-float v3, v0, v3

    iget v4, p0, Lskin/support/widgetMy/CompassView;->mCircleStrokeWidth:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 320
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-boolean v5, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    if-eqz v5, :cond_1e

    iget v5, p0, Lskin/support/widgetMy/CompassView;->mNumNightColor:I

    goto :goto_20

    :cond_1e
    iget v5, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    :goto_20
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 321
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    const/4 v5, 0x1

    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    const/4 v7, 0x0

    const-string v8, "0"

    invoke-virtual {v4, v8, v7, v5, v6}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 322
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    .line 323
    iget-object v5, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    .line 324
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v9, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/4 v10, 0x0

    add-float/2addr v9, v10

    float-to-int v9, v9

    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    add-float/2addr v9, v0

    div-int/2addr v4, v2

    int-to-float v4, v4

    sub-float/2addr v9, v4

    div-int/2addr v1, v2

    int-to-float v1, v1

    iget v4, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v4, v10

    float-to-int v4, v4

    .line 325
    invoke-direct {p0, v3, v4}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    sub-float v4, v1, v4

    div-int/2addr v5, v2

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 324
    invoke-virtual {v6, v8, v9, v4, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "30"

    .line 328
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v4, v7, v2, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 329
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    .line 330
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v9, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v10, 0x41f00000    # 30.0f

    add-float/2addr v9, v10

    float-to-int v9, v9

    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    add-float/2addr v9, v0

    div-int/2addr v6, v2

    int-to-float v6, v6

    sub-float/2addr v9, v6

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v10

    float-to-int v10, v11

    .line 331
    invoke-direct {p0, v3, v10}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Double;->floatValue()F

    move-result v10

    sub-float v10, v1, v10

    add-float/2addr v10, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 330
    invoke-virtual {v8, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "60"

    .line 334
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v9, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v4, v7, v2, v9}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 335
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v9, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v10, 0x42700000    # 60.0f

    add-float/2addr v9, v10

    float-to-int v9, v9

    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    add-float/2addr v9, v0

    sub-float/2addr v9, v6

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v10

    float-to-int v10, v11

    .line 336
    invoke-direct {p0, v3, v10}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Double;->floatValue()F

    move-result v10

    sub-float v10, v1, v10

    add-float/2addr v10, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 335
    invoke-virtual {v8, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "90"

    .line 339
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v9, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v4, v7, v2, v9}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 340
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v9, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v10, 0x42b40000    # 90.0f

    add-float/2addr v9, v10

    float-to-int v9, v9

    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    add-float/2addr v9, v0

    sub-float/2addr v9, v6

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v10

    float-to-int v10, v11

    .line 341
    invoke-direct {p0, v3, v10}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Double;->floatValue()F

    move-result v10

    sub-float v10, v1, v10

    add-float/2addr v10, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 340
    invoke-virtual {v8, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "120"

    .line 344
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v9, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    const/4 v10, 0x3

    invoke-virtual {v8, v4, v7, v10, v9}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 345
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v8

    .line 346
    iget-object v9, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v12, 0x42f00000    # 120.0f

    add-float/2addr v11, v12

    float-to-int v11, v11

    invoke-direct {p0, v3, v11}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Double;->floatValue()F

    move-result v11

    add-float/2addr v11, v0

    div-int/2addr v8, v2

    int-to-float v2, v8

    sub-float/2addr v11, v2

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v8, v12

    float-to-int v8, v8

    .line 347
    invoke-direct {p0, v3, v8}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    sub-float v8, v1, v8

    add-float/2addr v8, v5

    iget-object v12, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 346
    invoke-virtual {v9, v4, v11, v8, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "150"

    .line 350
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v9, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v4, v7, v10, v9}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 351
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v9, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v11, 0x43160000    # 150.0f

    add-float/2addr v9, v11

    float-to-int v9, v9

    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    add-float/2addr v9, v0

    sub-float/2addr v9, v2

    iget v12, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v12, v11

    float-to-int v11, v12

    .line 352
    invoke-direct {p0, v3, v11}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Double;->floatValue()F

    move-result v11

    sub-float v11, v1, v11

    add-float/2addr v11, v5

    iget-object v12, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 351
    invoke-virtual {v8, v4, v9, v11, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "180"

    .line 355
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v9, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v8, v4, v7, v10, v9}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 356
    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v9, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v11, 0x43340000    # 180.0f

    add-float/2addr v9, v11

    float-to-int v9, v9

    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    add-float/2addr v9, v0

    sub-float/2addr v9, v6

    iget v6, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v6, v11

    float-to-int v6, v6

    .line 357
    invoke-direct {p0, v3, v6}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Double;->floatValue()F

    move-result v6

    sub-float v6, v1, v6

    add-float/2addr v6, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 356
    invoke-virtual {v8, v4, v9, v6, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "210"

    .line 360
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v4, v7, v10, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 361
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v9, 0x43520000    # 210.0f

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v3, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v0

    sub-float/2addr v8, v2

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v9

    float-to-int v9, v11

    .line 362
    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v1, v9

    add-float/2addr v9, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 361
    invoke-virtual {v6, v4, v8, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "240"

    .line 365
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v4, v7, v10, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 366
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v9, 0x43700000    # 240.0f

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v3, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v0

    sub-float/2addr v8, v2

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v9

    float-to-int v9, v11

    .line 367
    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v1, v9

    add-float/2addr v9, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 366
    invoke-virtual {v6, v4, v8, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "270"

    .line 370
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v4, v7, v10, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 371
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v9, 0x43870000    # 270.0f

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v3, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v0

    sub-float/2addr v8, v2

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v9

    float-to-int v9, v11

    .line 372
    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v1, v9

    add-float/2addr v9, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 371
    invoke-virtual {v6, v4, v8, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "300"

    .line 375
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v4, v7, v10, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 376
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v9, 0x43960000    # 300.0f

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v3, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v0

    sub-float/2addr v8, v2

    iget v11, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v11, v9

    float-to-int v9, v11

    .line 377
    invoke-direct {p0, v3, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v1, v9

    add-float/2addr v9, v5

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 376
    invoke-virtual {v6, v4, v8, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "330"

    .line 380
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v4, v7, v10, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 381
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v7, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v8, 0x43a50000    # 330.0f

    add-float/2addr v7, v8

    float-to-int v7, v7

    invoke-direct {p0, v3, v7}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Double;->floatValue()F

    move-result v7

    add-float/2addr v0, v7

    sub-float/2addr v0, v2

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v2, v8

    float-to-int v2, v2

    .line 382
    invoke-direct {p0, v3, v2}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    sub-float/2addr v1, v2

    add-float/2addr v1, v5

    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 381
    invoke-virtual {v6, v4, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawCarHeadLine()V
    .registers 10

    .line 268
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    .line 269
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateX:F

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 270
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 271
    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    if-eqz v2, :cond_1b

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColorNight:I

    goto :goto_1d

    :cond_1b
    iget v2, p0, Lskin/support/widgetMy/CompassView;->mSpecialNScaleColor:I

    :goto_1d
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 272
    iget-object v3, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v0, v0, 0x2

    int-to-float v6, v0

    iget v0, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    iget v1, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    add-float/2addr v0, v1

    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v0, v1

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget v0, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    const/high16 v1, 0x40000000    # 2.0f

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    .line 273
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v0, v1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lskin/support/widgetMy/CompassView;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    add-float v7, v0, v1

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    move v4, v6

    .line 272
    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 274
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawDirectionText()V
    .registers 12

    .line 211
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    iget v1, p0, Lskin/support/widgetMy/CompassView;->mDirectionTextSize:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " packageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CompassView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "\u5317"

    invoke-virtual {v0, v4, v3, v2, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 216
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 217
    iget v1, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    int-to-float v5, v0

    add-float/2addr v1, v5

    iget v5, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    const v6, 0x3e851eb8    # 0.26f

    mul-float/2addr v5, v6

    add-float/2addr v1, v5

    const/high16 v5, 0x41200000    # 10.0f

    add-float/2addr v1, v5

    .line 218
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 219
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 220
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    const-string v8, "#AE2D2D"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    sub-float v1, v5, v1

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/4 v9, 0x0

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v1, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v5

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float/2addr v8, v0

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    iget v10, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v10, v9

    float-to-int v9, v10

    .line 222
    invoke-direct {p0, v1, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v6, v9

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    int-to-float v10, v10

    add-float/2addr v9, v10

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 221
    invoke-virtual {v7, v4, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 224
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    iget-boolean v7, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    if-eqz v7, :cond_99

    const-string v7, "#FFFFFF"

    goto :goto_9b

    :cond_99
    const-string v7, "#1B244E"

    :goto_9b
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    const-string v4, "\u4e1c"

    .line 227
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v7, v4, v3, v2, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 228
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v9, 0x42b40000    # 90.0f

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v1, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v5

    sub-float/2addr v8, v0

    iget v10, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v10, v9

    float-to-int v9, v10

    .line 229
    invoke-direct {p0, v1, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v6, v9

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    int-to-float v10, v10

    add-float/2addr v9, v10

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 228
    invoke-virtual {v7, v4, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "\u5357"

    .line 233
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v7, v4, v3, v2, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 234
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v9, 0x43340000    # 180.0f

    add-float/2addr v8, v9

    float-to-int v8, v8

    invoke-direct {p0, v1, v8}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Double;->floatValue()F

    move-result v8

    add-float/2addr v8, v5

    sub-float/2addr v8, v0

    iget v10, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v10, v9

    float-to-int v9, v10

    .line 235
    invoke-direct {p0, v1, v9}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Double;->floatValue()F

    move-result v9

    sub-float v9, v6, v9

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    int-to-float v10, v10

    add-float/2addr v9, v10

    iget-object v10, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 234
    invoke-virtual {v7, v4, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v4, "\u897f"

    .line 239
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    iget-object v8, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v7, v4, v3, v2, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 240
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v3, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v7, 0x43870000    # 270.0f

    add-float/2addr v3, v7

    float-to-int v3, v3

    invoke-direct {p0, v1, v3}, Lskin/support/widgetMy/CompassView;->getXx(FI)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Double;->floatValue()F

    move-result v3

    add-float/2addr v5, v3

    sub-float/2addr v5, v0

    iget v0, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    add-float/2addr v0, v7

    float-to-int v0, v0

    .line 241
    invoke-direct {p0, v1, v0}, Lskin/support/widgetMy/CompassView;->getYy(FI)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    sub-float/2addr v6, v0

    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr v6, v0

    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 240
    invoke-virtual {v2, v4, v5, v6, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawNorthArrow()V
    .registers 6

    .line 248
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    .line 249
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 250
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 251
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v3, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    div-int/lit8 v0, v0, 0x2

    int-to-float v4, v0

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {v2, v3, v4, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 252
    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 253
    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 254
    iget v1, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mCircleStrokeWidth:F

    add-float/2addr v1, v2

    const/high16 v2, 0x41000000    # 8.0f

    add-float/2addr v1, v2

    .line 255
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 256
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    add-int/lit8 v3, v0, -0x8

    int-to-float v3, v3

    const/high16 v4, 0x41800000    # 16.0f

    add-float/2addr v1, v4

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 257
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    add-int/lit8 v0, v0, 0x8

    int-to-float v0, v0

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 258
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 259
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    iget v1, p0, Lskin/support/widgetMy/CompassView;->mNHandColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 261
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawScaleLine()V
    .registers 14

    .line 281
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    .line 282
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    iget v1, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateX:F

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mCanvasTranslateY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 283
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 284
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 285
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-nez v2, :cond_21

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mDefaultTextRectHeight:I

    goto :goto_27

    :cond_21
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 287
    :goto_27
    iget-object v3, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    if-eqz v4, :cond_30

    iget v4, p0, Lskin/support/widgetMy/CompassView;->mScaleColorNight:I

    goto :goto_32

    :cond_30
    iget v4, p0, Lskin/support/widgetMy/CompassView;->mScaleColor:I

    :goto_32
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    :goto_36
    const/16 v4, 0x168

    if-ge v3, v4, :cond_c4

    .line 289
    rem-int/lit8 v4, v3, 0x1e

    const/high16 v5, 0x40000000    # 2.0f

    if-nez v4, :cond_9a

    if-nez v3, :cond_73

    .line 291
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    iget v6, p0, Lskin/support/widgetMy/CompassView;->mNHandColor:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v4, v0, 0x2

    int-to-float v10, v4

    iget v4, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    iget v6, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    add-float v8, v4, v6

    div-int/lit8 v9, v2, 0x2

    int-to-float v9, v9

    add-float v11, v8, v9

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    add-float/2addr v4, v9

    iget-object v12, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    move v8, v10

    move v9, v11

    move v11, v4

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 294
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    if-eqz v6, :cond_6d

    iget v6, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColorNight:I

    goto :goto_6f

    :cond_6d
    iget v6, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColor:I

    :goto_6f
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_8e

    .line 296
    :cond_73
    iget-object v7, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v4, v0, 0x2

    int-to-float v10, v4

    iget v4, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    iget v6, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    add-float v8, v4, v6

    div-int/lit8 v9, v2, 0x2

    int-to-float v9, v9

    add-float v11, v8, v9

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    add-float/2addr v4, v9

    iget-object v12, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    move v8, v10

    move v9, v11

    move v11, v4

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 299
    :goto_8e
    iget-object v4, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v6, v0, 0x2

    int-to-float v6, v6

    div-int/lit8 v7, v1, 0x2

    int-to-float v7, v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/graphics/Canvas;->rotate(FFF)V

    goto :goto_c0

    .line 300
    :cond_9a
    rem-int/lit8 v4, v3, 0x2

    if-nez v4, :cond_c0

    .line 302
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v4, v0, 0x2

    int-to-float v4, v4

    iget v7, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    iget v8, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    add-float v9, v7, v8

    div-int/lit8 v10, v2, 0x2

    int-to-float v10, v10

    add-float/2addr v9, v10

    mul-float/2addr v8, v5

    add-float/2addr v7, v8

    add-float/2addr v10, v7

    iget-object v11, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    move v7, v4

    move v8, v9

    move v9, v4

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 304
    iget-object v6, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    div-int/lit8 v7, v1, 0x2

    int-to-float v7, v7

    invoke-virtual {v6, v5, v4, v7}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_c0
    :goto_c0
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_36

    .line 309
    :cond_c4
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private getXx(FI)Ljava/lang/Double;
    .registers 5

    .line 445
    invoke-direct {p0, p2}, Lskin/support/widgetMy/CompassView;->toRadians(I)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 446
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    float-to-double p1, p1

    mul-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method private getYy(FI)Ljava/lang/Double;
    .registers 5

    .line 450
    invoke-direct {p0, p2}, Lskin/support/widgetMy/CompassView;->toRadians(I)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 451
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    float-to-double p1, p1

    mul-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method private initView()V
    .registers 4

    .line 114
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    .line 115
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 116
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 117
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextPaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mTextSize:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 119
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionPaint:Landroid/graphics/Paint;

    .line 121
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    .line 122
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 123
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mScaleColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->normalScaleWidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 126
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    .line 127
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 128
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mSpecialScaleLinePaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->specialScaleWidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 132
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    .line 133
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mNHandPaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mNHandColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 136
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mCirclePaint:Landroid/graphics/Paint;

    .line 137
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 138
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCirclePaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mCircleStrokeWidth:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 139
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mCirclePaint:Landroid/graphics/Paint;

    iget v2, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mScaleArcPaint:Landroid/graphics/Paint;

    .line 142
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 143
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mScaleArcPaint:Landroid/graphics/Paint;

    iget v1, p0, Lskin/support/widgetMy/CompassView;->mNumColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 145
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextRect:Landroid/graphics/Rect;

    .line 146
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mTextDirectionRect:Landroid/graphics/Rect;

    .line 147
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mScaleArcRectF:Landroid/graphics/RectF;

    .line 148
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mNHandPath:Landroid/graphics/Path;

    return-void
.end method

.method private measureDimension(I)I
    .registers 5

    .line 194
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 195
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_d

    goto :goto_19

    :cond_d
    const/16 v1, 0x320

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_18

    .line 201
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_19

    :cond_18
    move p1, v1

    :goto_19
    return p1
.end method

.method private toRadians(I)Ljava/lang/Double;
    .registers 6

    int-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    .line 455
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public changeThemeMode(Z)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 439
    iput-boolean p1, p0, Lskin/support/widgetMy/CompassView;->mIsNightMode:Z

    const/4 p1, 0x1

    .line 440
    iput-boolean p1, p0, Lskin/support/widgetMy/CompassView;->mIsChangingTheme:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 469
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 470
    iget-object v0, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_d

    .line 471
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 472
    iput-object v0, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    :cond_d
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 159
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 160
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 161
    iget v0, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    const/high16 v1, 0x43b40000    # 360.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_12

    sub-float/2addr v0, v1

    :cond_12
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    .line 162
    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mCanvas:Landroid/graphics/Canvas;

    .line 163
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 164
    iget v0, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 165
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->drawScaleLine()V

    .line 166
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 168
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 169
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->drawDirectionText()V

    .line 170
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->drawAngleText()V

    .line 171
    iget v0, p0, Lskin/support/widgetMy/CompassView;->mDirection:F

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 172
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 173
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->drawNorthArrow()V

    .line 174
    invoke-direct {p0}, Lskin/support/widgetMy/CompassView;->drawCarHeadLine()V

    :cond_57
    return-void
.end method

.method public onMeasure(II)V
    .registers 3

    .line 153
    invoke-direct {p0, p1}, Lskin/support/widgetMy/CompassView;->measureDimension(I)I

    move-result p1

    invoke-direct {p0, p2}, Lskin/support/widgetMy/CompassView;->measureDimension(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public onSizeChanged(IIII)V
    .registers 6

    .line 180
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 181
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    sub-int p3, p1, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    sub-int/2addr p3, p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p4

    sub-int p4, p2, p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    sub-int/2addr p4, v0

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    int-to-float p3, p3

    iput p3, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    const p4, 0x3df5c28f    # 0.12f

    mul-float v0, p3, p4

    .line 182
    iput v0, p0, Lskin/support/widgetMy/CompassView;->mDefaultPadding:F

    .line 183
    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    add-float/2addr v0, p1

    sub-float/2addr v0, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v0, p1

    iput v0, p0, Lskin/support/widgetMy/CompassView;->mPaddingLeft:F

    .line 184
    iget p1, p0, Lskin/support/widgetMy/CompassView;->mDefaultPadding:F

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    add-float/2addr p1, p2

    iget p2, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    sub-float/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p1, p2

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingTop:F

    .line 185
    iget p2, p0, Lskin/support/widgetMy/CompassView;->mPaddingLeft:F

    iput p2, p0, Lskin/support/widgetMy/CompassView;->mPaddingRight:F

    .line 186
    iput p1, p0, Lskin/support/widgetMy/CompassView;->mPaddingBottom:F

    .line 187
    iget p1, p0, Lskin/support/widgetMy/CompassView;->mRadius:F

    mul-float/2addr p1, p4

    iput p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLength:F

    .line 188
    iget-object p2, p0, Lskin/support/widgetMy/CompassView;->mScaleArcPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 189
    iget-object p1, p0, Lskin/support/widgetMy/CompassView;->mScaleLinePaint:Landroid/graphics/Paint;

    iget p2, p0, Lskin/support/widgetMy/CompassView;->normalScaleWidth:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public updateDirection(F)V
    .registers 7
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 395
    iget-boolean v0, p0, Lskin/support/widgetMy/CompassView;->mIsChangingTheme:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 396
    iput-boolean v1, p0, Lskin/support/widgetMy/CompassView;->mIsChangingTheme:Z

    const/4 v0, 0x0

    .line 397
    iput v0, p0, Lskin/support/widgetMy/CompassView;->lastDirection:F

    .line 399
    :cond_a
    iget v0, p0, Lskin/support/widgetMy/CompassView;->lastDirection:F

    cmpl-float v2, v0, p1

    if-eqz v2, :cond_6b

    .line 401
    iput p1, p0, Lskin/support/widgetMy/CompassView;->lastDirection:F

    sub-float v2, p1, v0

    .line 403
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x43340000    # 180.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_27

    cmpg-float v2, p1, v0

    const/high16 v3, 0x43b40000    # 360.0f

    if-gez v2, :cond_26

    add-float/2addr p1, v3

    goto :goto_27

    :cond_26
    add-float/2addr v0, v3

    .line 410
    :cond_27
    :goto_27
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-nez v2, :cond_58

    new-array v2, v4, [F

    aput v0, v2, v1

    aput p1, v2, v3

    .line 411
    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x1f4

    .line 412
    invoke-virtual {p1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 413
    iget-object p1, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 414
    iget-object p1, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 415
    iget-object p1, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lskin/support/widgetMy/CompassView$1;

    invoke-direct {v0, p0}, Lskin/support/widgetMy/CompassView$1;-><init>(Lskin/support/widgetMy/CompassView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_66

    .line 425
    :cond_58
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 426
    iget-object v2, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    new-array v4, v4, [F

    aput v0, v4, v1

    aput p1, v4, v3

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 428
    :goto_66
    iget-object p1, p0, Lskin/support/widgetMy/CompassView;->mRotateAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_6b
    return-void
.end method
