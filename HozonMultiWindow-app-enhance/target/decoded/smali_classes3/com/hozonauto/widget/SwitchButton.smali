.class public Lcom/hozonauto/widget/SwitchButton;
.super Landroid/view/View;
.source "SwitchButton.java"

# interfaces
.implements Landroid/widget/Checkable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;,
        Lcom/hozonauto/widget/SwitchButton$ViewState;,
        Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;,
        Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;
    }
.end annotation


# static fields
.field private static final CHECKED_STATE_SET:[I


# instance fields
.field public DEFAULT_HEIGHT:I

.field public DEFAULT_WIDTH:I

.field private animSwitchOffBgDrawable:Landroid/graphics/drawable/Drawable;

.field private animSwitchOffThumbDrawable:Landroid/graphics/drawable/Drawable;

.field private animSwitchOnBgDrawable:Landroid/graphics/drawable/Drawable;

.field private animSwitchOnThumbDrawable:Landroid/graphics/drawable/Drawable;

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

.field private mAnimateState:I

.field private mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

.field private mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private final mArgbEvaluator:Landroid/animation/ArgbEvaluator;

.field public mBackgroundColor:I

.field private mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

.field private mBgDrawable:Landroid/graphics/drawable/Drawable;

.field private mBgPaddingBottom:F

.field private mBgPaddingLeft:F

.field private mBgPaddingRight:F

.field private mBgPaddingTop:F

.field private mBorderWidth:I

.field private mBottom:F

.field private mCenterX:F

.field private mCenterY:F

.field public mCheckedColor:I

.field private mClickInterval:I

.field private mContext:Landroid/content/Context;

.field private mDegrees:F

.field private mEnableEffect:Z

.field private mHeight:F

.field private mIsChecked:Z

.field private mIsEventBroadcast:Z

.field private mIsFromUser:Z

.field private mIsTouchingDown:Z

.field private mIsUiInited:Z

.field private mLeft:F

.field private mLoadingAnimator:Landroid/animation/ValueAnimator;

.field private mLoadingAnimatorListener:Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;

.field private mLoadingDrawable:Landroid/graphics/drawable/Drawable;

.field private mLoadingListener:Landroid/animation/Animator$AnimatorListener;

.field private mLoadingRadius:F

.field private mLoadingStartTime:Ljava/lang/Long;

.field private mLoadingState:I

.field private mLoadingTimeout:I

.field private mLoadingUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private mMode:I

.field private mOnCheckedChangeListener:Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOrientation:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPostPendingDrag:Ljava/lang/Runnable;

.field private mRectF:Landroid/graphics/RectF;

.field private mRight:F

.field private mShadowColor:I

.field private mShadowEffect:Z

.field private mShadowOffset:I

.field private mShadowRadius:I

.field private mShowLoading:Z

.field private mSkinHelper:Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;

.field private mThumbDrawable:Landroid/graphics/drawable/Drawable;

.field private mThumbPaint:Landroid/graphics/Paint;

.field private mThumbRadius:F

.field private mTop:F

.field private mTouchDownTime:J

.field public mUncheckColor:I

.field private mUseBgDrawable:Z

.field private mValueAnimator:Landroid/animation/ValueAnimator;

.field private mViewRadius:F

.field public mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

.field private mWidth:F

.field private thumbMaxX:F

.field private thumbMaxY:F

.field private thumbMinX:F

.field private thumbMinY:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x10100a0

    aput v2, v0, v1

    .line 95
    sput-object v0, Lcom/hozonauto/widget/SwitchButton;->CHECKED_STATE_SET:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 105
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mMode:I

    const/high16 v1, 0x42780000    # 62.0f

    .line 59
    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_WIDTH:I

    const/high16 v1, 0x42f40000    # 122.0f

    .line 60
    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_HEIGHT:I

    const/16 v1, 0x2003

    .line 80
    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingState:I

    .line 81
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    .line 82
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsFromUser:Z

    const/16 v1, 0x1388

    .line 85
    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    const-wide/16 v1, 0x0

    .line 86
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingStartTime:Ljava/lang/Long;

    .line 93
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mClickInterval:I

    .line 1152
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mUseBgDrawable:Z

    .line 1194
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mRectF:Landroid/graphics/RectF;

    .line 1198
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 1206
    new-instance v1, Landroid/animation/ArgbEvaluator;

    invoke-direct {v1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 1224
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    .line 1228
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsUiInited:Z

    .line 1232
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsEventBroadcast:Z

    .line 1244
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$3;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    .line 1253
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$4;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 1308
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$5;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 1373
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$6;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$6;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 1383
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$7;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$7;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingListener:Landroid/animation/Animator$AnimatorListener;

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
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

    .line 110
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mMode:I

    const/high16 v1, 0x42780000    # 62.0f

    .line 59
    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_WIDTH:I

    const/high16 v1, 0x42f40000    # 122.0f

    .line 60
    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_HEIGHT:I

    const/16 v1, 0x2003

    .line 80
    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingState:I

    .line 81
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    .line 82
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsFromUser:Z

    const/16 v1, 0x1388

    .line 85
    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    const-wide/16 v1, 0x0

    .line 86
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingStartTime:Ljava/lang/Long;

    .line 93
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mClickInterval:I

    .line 1152
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mUseBgDrawable:Z

    .line 1194
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mRectF:Landroid/graphics/RectF;

    .line 1198
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 1206
    new-instance v1, Landroid/animation/ArgbEvaluator;

    invoke-direct {v1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 1224
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    .line 1228
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsUiInited:Z

    .line 1232
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsEventBroadcast:Z

    .line 1244
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$3;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    .line 1253
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$4;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 1308
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$5;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 1373
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$6;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$6;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 1383
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$7;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/SwitchButton$7;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingListener:Landroid/animation/Animator$AnimatorListener;

    .line 111
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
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

    .line 115
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 55
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton;->mMode:I

    const/high16 v0, 0x42780000    # 62.0f

    .line 59
    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_WIDTH:I

    const/high16 v0, 0x42f40000    # 122.0f

    .line 60
    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_HEIGHT:I

    const/16 v0, 0x2003

    .line 80
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingState:I

    .line 81
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    .line 82
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mIsFromUser:Z

    const/16 v0, 0x1388

    .line 85
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    const-wide/16 v0, 0x0

    .line 86
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingStartTime:Ljava/lang/Long;

    .line 93
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton;->mClickInterval:I

    .line 1152
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mUseBgDrawable:Z

    .line 1194
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mRectF:Landroid/graphics/RectF;

    .line 1198
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 1206
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 1224
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    .line 1228
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mIsUiInited:Z

    .line 1232
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mIsEventBroadcast:Z

    .line 1244
    new-instance p3, Lcom/hozonauto/widget/SwitchButton$3;

    invoke-direct {p3, p0}, Lcom/hozonauto/widget/SwitchButton$3;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    .line 1253
    new-instance p3, Lcom/hozonauto/widget/SwitchButton$4;

    invoke-direct {p3, p0}, Lcom/hozonauto/widget/SwitchButton$4;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 1308
    new-instance p3, Lcom/hozonauto/widget/SwitchButton$5;

    invoke-direct {p3, p0}, Lcom/hozonauto/widget/SwitchButton$5;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 1373
    new-instance p3, Lcom/hozonauto/widget/SwitchButton$6;

    invoke-direct {p3, p0}, Lcom/hozonauto/widget/SwitchButton$6;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 1383
    new-instance p3, Lcom/hozonauto/widget/SwitchButton$7;

    invoke-direct {p3, p0}, Lcom/hozonauto/widget/SwitchButton$7;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingListener:Landroid/animation/Animator$AnimatorListener;

    .line 116
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/SwitchButton;)Z
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isInAnimating()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/widget/SwitchButton;)F
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinY:F

    return p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/widget/SwitchButton;)F
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxY:F

    return p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/widget/SwitchButton;)F
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    return p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnBgDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffBgDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnThumbDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffThumbDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/hozonauto/widget/SwitchButton;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    return p0
.end method

.method static synthetic access$1800(Lcom/hozonauto/widget/SwitchButton;Z)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->broadcastEvent(Z)V

    return-void
.end method

.method static synthetic access$1900(Lcom/hozonauto/widget/SwitchButton;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    return p0
.end method

.method static synthetic access$1902(Lcom/hozonauto/widget/SwitchButton;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    return p1
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/SwitchButton;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->pendingDragState()V

    return-void
.end method

.method static synthetic access$2000(Lcom/hozonauto/widget/SwitchButton;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsFromUser:Z

    return p0
.end method

.method static synthetic access$2102(Lcom/hozonauto/widget/SwitchButton;F)F
    .locals 0

    .line 50
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mDegrees:F

    return p1
.end method

.method static synthetic access$2200(Lcom/hozonauto/widget/SwitchButton;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    return p0
.end method

.method static synthetic access$2302(Lcom/hozonauto/widget/SwitchButton;I)I
    .locals 0

    .line 50
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingState:I

    return p1
.end method

.method static synthetic access$2400(Lcom/hozonauto/widget/SwitchButton;)Ljava/lang/Long;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingStartTime:Ljava/lang/Long;

    return-object p0
.end method

.method static synthetic access$2402(Lcom/hozonauto/widget/SwitchButton;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingStartTime:Ljava/lang/Long;

    return-object p1
.end method

.method static synthetic access$2500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimatorListener:Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/SwitchButton;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/widget/SwitchButton;I)I
    .locals 0

    .line 50
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/widget/SwitchButton;)I
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    return p0
.end method

.method static synthetic access$800(Lcom/hozonauto/widget/SwitchButton;)F
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinX:F

    return p0
.end method

.method static synthetic access$900(Lcom/hozonauto/widget/SwitchButton;)F
    .locals 0

    .line 50
    iget p0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxX:F

    return p0
.end method

.method private attemptClaimDrag()V
    .locals 2

    .line 853
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 855
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private broadcastEvent(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fromUser"
        }
    .end annotation

    .line 713
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mOnCheckedChangeListener:Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 714
    iput-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsEventBroadcast:Z

    .line 716
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setProperties(Z)V

    .line 717
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mOnCheckedChangeListener:Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;

    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v1

    invoke-interface {v0, p0, v1, p1}, Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;->onCheckedChanged(Lcom/hozonauto/widget/SwitchButton;ZZ)V

    :cond_0
    const/4 p1, 0x0

    .line 719
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsEventBroadcast:Z

    return-void
.end method

.method private cancelDragState()V
    .locals 2

    .line 950
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isDragState()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isPendingDragState()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 951
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 952
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    const/4 v0, 0x3

    .line 955
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 956
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0, v1}, Lcom/hozonauto/widget/SwitchButton$ViewState;->access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 958
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 959
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_0

    .line 961
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 963
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_3
    return-void
.end method

.method private doLoadingAnimation()V
    .locals 1

    .line 522
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-nez v0, :cond_0

    return-void

    .line 526
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 527
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 529
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private doSwitchAnimatorConditional(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "checked"
        }
    .end annotation

    .line 599
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0, v1}, Lcom/hozonauto/widget/SwitchButton$ViewState;->access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 601
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    const/4 v1, 0x0

    if-eq v0, p1, :cond_1

    if-eqz p1, :cond_0

    .line 604
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_0

    .line 606
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    .line 610
    :cond_1
    iput v1, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 612
    :goto_1
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    .line 613
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    if-eqz v1, :cond_2

    const/4 p1, 0x5

    .line 616
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 617
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_2
    return-void
.end method

.method private static dp2px(F)F
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dp"
        }
    .end annotation

    .line 1036
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 1037
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p0, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method private static dp2pxInt(F)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dp"
        }
    .end annotation

    .line 1041
    invoke-static {p0}, Lcom/hozonauto/widget/SwitchButton;->dp2px(F)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private drawRoundRect(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "canvas",
            "left",
            "top",
            "right",
            "bottom",
            "backgroundRadius",
            "paint"
        }
    .end annotation

    .line 424
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move v6, p6

    move-object v7, p7

    .line 425
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 427
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 428
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {p1, p2, p6, p6, p7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method private drawThumb(Landroid/graphics/Canvas;FF)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "canvas",
            "x",
            "y"
        }
    .end annotation

    .line 441
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbRadius:F

    .line 442
    iget-boolean v1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    if-eqz v1, :cond_0

    const v1, 0x3f7ae148    # 0.98f

    mul-float/2addr v0, v1

    .line 446
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_1

    .line 447
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 448
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 449
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 450
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 451
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    const v1, -0x222223

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 454
    :cond_1
    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-nez v1, :cond_2

    .line 455
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffThumbDrawable:Landroid/graphics/drawable/Drawable;

    sub-float v2, p2, v0

    float-to-int v2, v2

    sub-float v3, p3, v0

    float-to-int v3, v3

    add-float v4, p2, v0

    float-to-int v4, v4

    add-float/2addr v0, p3

    float-to-int v0, v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 456
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 457
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 458
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 460
    :cond_2
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    sub-float v2, p2, v0

    float-to-int v2, v2

    sub-float v3, p3, v0

    float-to-int v3, v3

    add-float v4, p2, v0

    float-to-int v4, v4

    add-float/2addr v0, p3

    float-to-int v0, v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 461
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 472
    :goto_0
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingState:I

    const/16 v1, 0x2002

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3

    .line 473
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 474
    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingRadius:F

    sub-float v2, p2, v1

    sub-float v3, p3, v1

    add-float v4, p2, v1

    add-float/2addr v1, p3

    .line 478
    iget v5, p0, Lcom/hozonauto/widget/SwitchButton;->mDegrees:F

    invoke-virtual {p1, v5, p2, p3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 480
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    float-to-int p3, v2

    float-to-int v2, v3

    float-to-int v3, v4

    float-to-int v1, v1

    invoke-virtual {p2, p3, v2, v3, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 481
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 482
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_3
    return-void
.end method

.method private getDrawableAttrRes(Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    .locals 2
    .param p2    # I
        .annotation build Landroidx/annotation/StyleableRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "typedArray",
            "index"
        }
    .end annotation

    .line 1500
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_1

    const/4 v0, -0x1

    .line 1501
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    if-eq p1, v0, :cond_0

    .line 1503
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 1506
    :cond_1
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 1507
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    .line 1508
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    invoke-static {p2, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_2
    const-string v0, "SwitchButton"

    const-string v1, "getDrawableAttrRes()---"

    .line 1510
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1511
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 17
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

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    .line 134
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 135
    iput-object v8, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    if-eqz v9, :cond_0

    .line 138
    sget-object v0, Lcom/hozon/R$styleable;->SwitchButton:[I

    invoke-virtual {v8, v9, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    move-object v11, v0

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    .line 141
    :goto_0
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_custom_orientation:I

    const/4 v12, 0x0

    invoke-static {v11, v0, v12}, Lcom/hozonauto/widget/SwitchButton;->optInt(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    .line 142
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    const/4 v13, 0x1

    if-ne v1, v13, :cond_1

    sget v1, Lcom/hozon/R$dimen;->px_12:I

    goto :goto_1

    :cond_1
    sget v1, Lcom/hozon/R$dimen;->px_22:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_WIDTH:I

    .line 143
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    if-ne v1, v13, :cond_2

    sget v1, Lcom/hozon/R$dimen;->px_22:I

    goto :goto_2

    :cond_2
    sget v1, Lcom/hozon/R$dimen;->px_12:I

    :goto_2
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_HEIGHT:I

    .line 145
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_shadow_effect:I

    invoke-static {v11, v0, v13}, Lcom/hozonauto/widget/SwitchButton;->optBoolean(Landroid/content/res/TypedArray;IZ)Z

    move-result v0

    iput-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowEffect:Z

    .line 146
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_shadow_radius:I

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowRadius:I

    .line 147
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_shadow_offset:I

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowOffset:I

    .line 148
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_shadow_color:I

    const v1, 0x33050607

    invoke-direct {v7, v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowColor:I

    .line 150
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_uncheck_color:I

    const v1, -0x312920

    invoke-direct {v7, v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mUncheckColor:I

    .line 151
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_checked_color:I

    const v2, 0x382a99f9

    invoke-direct {v7, v11, v0, v2}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mCheckedColor:I

    .line 152
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_border_width:I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v2

    invoke-static {v11, v0, v2}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBorderWidth:I

    .line 154
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_thumb_color:I

    const/4 v2, -0x1

    invoke-direct {v7, v11, v0, v2}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v14

    .line 156
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v2, Lcom/hozon/R$drawable;->switch_button_thumb_selector:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 157
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v2, Lcom/hozon/R$drawable;->switch_button_thumb_on_normal_svg:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 158
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v2, Lcom/hozon/R$drawable;->switch_button_thumb_off_normal_svg:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 160
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->px_6:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mThumbRadius:F

    .line 163
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_effect_duration:I

    const/16 v2, 0x1e0

    invoke-static {v11, v0, v2}, Lcom/hozonauto/widget/SwitchButton;->optInt(Landroid/content/res/TypedArray;II)I

    move-result v15

    .line 165
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_checked:I

    invoke-static {v11, v0, v12}, Lcom/hozonauto/widget/SwitchButton;->optBoolean(Landroid/content/res/TypedArray;IZ)Z

    move-result v0

    iput-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    .line 166
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_background_color:I

    invoke-direct {v7, v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBackgroundColor:I

    .line 169
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->switch_button_bg_selector:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBgDrawable:Landroid/graphics/drawable/Drawable;

    .line 170
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->switch_button_bg_on_normal_svg:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnBgDrawable:Landroid/graphics/drawable/Drawable;

    .line 171
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->switch_button_bg_off_normal_svg:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffBgDrawable:Landroid/graphics/drawable/Drawable;

    .line 173
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBgDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3

    move v0, v13

    goto :goto_3

    :cond_3
    move v0, v12

    :goto_3
    iput-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mUseBgDrawable:Z

    .line 174
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_bg_padding_left:I

    const/4 v6, 0x0

    invoke-static {v6}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingLeft:F

    .line 175
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_bg_padding_top:I

    invoke-static {v6}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingTop:F

    .line 176
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_bg_padding_right:I

    invoke-static {v6}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingRight:F

    .line 177
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_bg_padding_bottom:I

    invoke-static {v6}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingBottom:F

    .line 179
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_enable_effect:I

    invoke-static {v11, v0, v13}, Lcom/hozonauto/widget/SwitchButton;->optBoolean(Landroid/content/res/TypedArray;IZ)Z

    move-result v0

    iput-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mEnableEffect:Z

    .line 181
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_show_loading:I

    invoke-static {v11, v0, v12}, Lcom/hozonauto/widget/SwitchButton;->optBoolean(Landroid/content/res/TypedArray;IZ)Z

    move-result v0

    iput-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    .line 182
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_timeout:I

    const/16 v1, 0x1388

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optInt(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    .line 183
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_radius:I

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingRadius:F

    .line 185
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_click_interval:I

    invoke-static {v11, v0, v12}, Lcom/hozonauto/widget/SwitchButton;->optInt(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mClickInterval:I

    .line 186
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_drawable:I

    invoke-direct {v7, v11, v0}, Lcom/hozonauto/widget/SwitchButton;->getDrawableAttrRes(Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    .line 188
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingRadius:F

    .line 189
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->switch_button_loading_icon:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_4

    .line 195
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_stroke_width:I

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->dp2pxInt(F)I

    move-result v1

    invoke-static {v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optPixelSize(Landroid/content/res/TypedArray;II)I

    move-result v2

    .line 196
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_bg_color:I

    const v1, 0x28a9b0bc

    invoke-direct {v7, v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v3

    .line 197
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_gradient_start_colors:I

    invoke-direct {v7, v11, v0, v12}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v4

    .line 198
    sget v0, Lcom/hozon/R$styleable;->SwitchButton_hz_loading_gradient_end_colors:I

    const v1, -0xd86901

    invoke-direct {v7, v11, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->optColor(Landroid/content/res/TypedArray;II)I

    move-result v5

    .line 199
    new-instance v1, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;

    iget v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingRadius:F

    move/from16 v16, v0

    move-object v0, v1

    move-object v10, v1

    move-object/from16 v1, p0

    move v12, v6

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;-><init>(Lcom/hozonauto/widget/SwitchButton;IIIIF)V

    iput-object v10, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_4

    :cond_4
    move v12, v6

    .line 201
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "------ init() ---- mOrientation == "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  DEFAULT_WIDTH:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_WIDTH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  DEFAULT_HEIGHT:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_HEIGHT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  mThumbRadius:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mThumbRadius:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "  mLoadingRadius:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingRadius:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SwitchButton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 208
    iget-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    invoke-direct {v7, v0}, Lcom/hozonauto/widget/SwitchButton;->setProperties(Z)V

    if-eqz v11, :cond_5

    .line 210
    invoke-virtual {v11}, Landroid/content/res/TypedArray;->recycle()V

    .line 213
    :cond_5
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v13}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    .line 214
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v13}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mThumbPaint:Landroid/graphics/Paint;

    .line 215
    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 217
    iget-boolean v0, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowEffect:Z

    if-eqz v0, :cond_6

    .line 218
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mThumbPaint:Landroid/graphics/Paint;

    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowRadius:I

    int-to-float v1, v1

    iget v2, v7, Lcom/hozonauto/widget/SwitchButton;->mShadowColor:I

    invoke-virtual {v0, v1, v12, v12, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 221
    :cond_6
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-direct {v0}, Lcom/hozonauto/widget/SwitchButton$ViewState;-><init>()V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    .line 222
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-direct {v0}, Lcom/hozonauto/widget/SwitchButton$ViewState;-><init>()V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    .line 223
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-direct {v0}, Lcom/hozonauto/widget/SwitchButton$ViewState;-><init>()V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    const/4 v0, 0x2

    new-array v1, v0, [F

    .line 225
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, v7, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    int-to-long v2, v15

    .line 226
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 227
    iget-object v1, v7, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 228
    iget-object v1, v7, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, v7, Lcom/hozonauto/widget/SwitchButton;->mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 229
    iget-object v1, v7, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, v7, Lcom/hozonauto/widget/SwitchButton;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 230
    iget-object v1, v7, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/hozonauto/widget/animation/SpringInterpolator;

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-direct {v2, v3}, Lcom/hozonauto/widget/animation/SpringInterpolator;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-array v0, v0, [F

    .line 232
    fill-array-data v0, :array_1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    .line 233
    iget v1, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 234
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 235
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 236
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, v7, Lcom/hozonauto/widget/SwitchButton;->mLoadingListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 238
    invoke-super {v7, v13}, Landroid/view/View;->setClickable(Z)V

    .line 239
    invoke-virtual {v7, v1, v1, v1, v1}, Lcom/hozonauto/widget/SwitchButton;->setPadding(IIII)V

    .line 240
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v0, v2, :cond_7

    const/4 v0, 0x0

    .line 241
    invoke-virtual {v7, v13, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 244
    :cond_7
    new-instance v0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;

    invoke-direct {v0, v7}, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    iput-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mSkinHelper:Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;

    .line 245
    invoke-virtual {v0, v9, v1}, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 246
    iget-object v0, v7, Lcom/hozonauto/widget/SwitchButton;->mOnClickListener:Landroid/view/View$OnClickListener;

    if-nez v0, :cond_8

    .line 247
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$1;

    invoke-direct {v0, v7}, Lcom/hozonauto/widget/SwitchButton$1;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    invoke-virtual {v7, v0}, Lcom/hozonauto/widget/SwitchButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    :cond_8
    new-instance v0, Lcom/hozonauto/widget/SwitchButton$2;

    invoke-direct {v0, v7}, Lcom/hozonauto/widget/SwitchButton$2;-><init>(Lcom/hozonauto/widget/SwitchButton;)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 260
    sget v0, Lcom/hozon/R$animator;->anim_switchbutton_state_list:I

    invoke-static {v8, v0}, Landroid/animation/AnimatorInflater;->loadStateListAnimator(Landroid/content/Context;I)Landroid/animation/StateListAnimator;

    move-result-object v0

    .line 261
    invoke-virtual {v7, v0}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    return-void

    .line 206
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "need configuate contentdescription property in Switchbutton,check your files which used Switchbutton"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private isDragState()Z
    .locals 2

    .line 884
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isInAnimating()Z
    .locals 1

    .line 865
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isPendingDragState()Z
    .locals 3

    .line 874
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private static optBoolean(Landroid/content/res/TypedArray;IZ)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "typedArray",
            "index",
            "def"
        }
    .end annotation

    if-nez p0, :cond_0

    return p2

    .line 1083
    :cond_0
    invoke-virtual {p0, p1, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p0

    return p0
.end method

.method private optColor(Landroid/content/res/TypedArray;II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "typedArray",
            "index",
            "def"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 1067
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1071
    :cond_0
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p3, 0x0

    .line 1072
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    .line 1073
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    invoke-static {p2, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1

    .line 1076
    :cond_1
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    return p1

    :cond_2
    :goto_0
    return p3
.end method

.method private static optInt(Landroid/content/res/TypedArray;II)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "typedArray",
            "index",
            "def"
        }
    .end annotation

    if-nez p0, :cond_0

    return p2

    .line 1048
    :cond_0
    invoke-virtual {p0, p1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    return p0
.end method

.method private static optPixelSize(Landroid/content/res/TypedArray;II)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "typedArray",
            "index",
            "def"
        }
    .end annotation

    if-nez p0, :cond_0

    return p2

    .line 1063
    :cond_0
    invoke-virtual {p0, p1, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p0

    return p0
.end method

.method private pendingDragState()V
    .locals 3

    .line 914
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isInAnimating()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 917
    :cond_0
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    if-nez v0, :cond_1

    return-void

    .line 921
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 922
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_2
    const/4 v0, 0x1

    .line 925
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 927
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0, v1}, Lcom/hozonauto/widget/SwitchButton$ViewState;->access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 928
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0, v1}, Lcom/hozonauto/widget/SwitchButton$ViewState;->access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 930
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 931
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mCheckedColor:I

    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 932
    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxX:F

    iput v2, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 933
    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxY:F

    iput v2, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    .line 934
    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    goto :goto_0

    .line 936
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mUncheckColor:I

    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 937
    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinX:F

    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 938
    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinY:F

    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    .line 939
    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    .line 942
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private pendingSettleState()V
    .locals 2

    .line 972
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 973
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x4

    .line 976
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 977
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0, v1}, Lcom/hozonauto/widget/SwitchButton$ViewState;->access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 979
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 980
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_0

    .line 982
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 985
    :goto_0
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-eqz v0, :cond_2

    .line 986
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->doLoadingAnimation()V

    goto :goto_1

    .line 988
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :goto_1
    return-void
.end method

.method private setDrawableState(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 749
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 751
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_0
    return-void
.end method

.method private setProperties(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isChecked"
        }
    .end annotation

    .line 1427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTooltipText "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    sget v2, Lcom/hozon/R$string;->close:I

    goto :goto_0

    :cond_0
    sget v2, Lcom/hozon/R$string;->open:I

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SwitchButton"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1428
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_1

    sget v1, Lcom/hozon/R$string;->close:I

    goto :goto_1

    :cond_1
    sget v1, Lcom/hozon/R$string;->open:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 1429
    invoke-virtual {p0, p1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method private toggle(ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "doAnimate",
            "broadcast"
        }
    .end annotation

    const/4 v0, 0x1

    .line 642
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/SwitchButton;->toggle(ZZZ)V

    return-void
.end method

.method private toggle(ZZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "doAnimate",
            "broadcast",
            "fromUser"
        }
    .end annotation

    .line 651
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsEventBroadcast:Z

    if-nez v0, :cond_a

    .line 654
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsUiInited:Z

    if-nez v0, :cond_1

    .line 655
    iget-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    .line 656
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    if-eqz p2, :cond_0

    .line 658
    invoke-direct {p0, p3}, Lcom/hozonauto/widget/SwitchButton;->broadcastEvent(Z)V

    :cond_0
    return-void

    .line 663
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 664
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 667
    :cond_2
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->cancelLoadingAnimation()V

    .line 669
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mEnableEffect:Z

    if-eqz v0, :cond_7

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 p1, 0x5

    .line 684
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    .line 685
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mBeforeState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {p1, p2}, Lcom/hozonauto/widget/SwitchButton$ViewState;->access$000(Lcom/hozonauto/widget/SwitchButton$ViewState;Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 686
    iget-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-nez p1, :cond_5

    .line 687
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 689
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_0

    .line 691
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mAfterState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 695
    :cond_5
    :goto_0
    iput-boolean p3, p0, Lcom/hozonauto/widget/SwitchButton;->mIsFromUser:Z

    .line 697
    iget-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-eqz p1, :cond_6

    .line 698
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->doLoadingAnimation()V

    goto :goto_1

    .line 700
    :cond_6
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :goto_1
    return-void

    .line 670
    :cond_7
    :goto_2
    iget-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    .line 671
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    .line 672
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 673
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_3

    .line 675
    :cond_8
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 677
    :goto_3
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    if-eqz p2, :cond_9

    .line 679
    invoke-direct {p0, p3}, Lcom/hozonauto/widget/SwitchButton;->broadcastEvent(Z)V

    :cond_9
    return-void

    .line 652
    :cond_a
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "should NOT switch the state in method: [onCheckedChanged]!"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public cancelLoadingAnimation()V
    .locals 1

    .line 533
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-nez v0, :cond_0

    return-void

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 538
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    return-void
.end method

.method protected drawableStateChanged()V
    .locals 1

    .line 735
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 737
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBgDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 738
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setDrawableState(Landroid/graphics/drawable/Drawable;)V

    .line 740
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 741
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setDrawableState(Landroid/graphics/drawable/Drawable;)V

    .line 743
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 744
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->setDrawableState(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method public getLoadingTimeout()I
    .locals 1

    .line 517
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    return v0
.end method

.method public getMode()I
    .locals 1

    .line 495
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mMode:I

    return v0
.end method

.method public getShowLoading()Z
    .locals 1

    .line 509
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    return v0
.end method

.method public isChecked()Z
    .locals 1

    .line 624
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 1434
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1435
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 1440
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged uiMode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " this: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SwitchButton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1442
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mSkinHelper:Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;

    if-eqz v0, :cond_0

    .line 1444
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1445
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mSkinHelper:Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;

    invoke-virtual {p1}, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->applySkin()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1448
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method protected onCreateDrawableState(I)[I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "extraSpace"
        }
    .end annotation

    add-int/lit8 p1, p1, 0x1

    .line 725
    invoke-super {p0, p1}, Landroid/view/View;->onCreateDrawableState(I)[I

    move-result-object p1

    .line 726
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 727
    sget-object v0, Lcom/hozonauto/widget/SwitchButton;->CHECKED_STATE_SET:[I

    invoke-static {p1, v0}, Landroid/view/View;->mergeDrawableStates([I[I)[I

    :cond_0
    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 356
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 357
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mUseBgDrawable:Z

    if-eqz v0, :cond_1

    .line 359
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 360
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffBgDrawable:Landroid/graphics/drawable/Drawable;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLeft:F

    float-to-int v1, v1

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mTop:F

    float-to-int v2, v2

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton;->mRight:F

    float-to-int v3, v3

    iget v4, p0, Lcom/hozonauto/widget/SwitchButton;->mBottom:F

    float-to-int v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 361
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffBgDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 362
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnBgDrawable:Landroid/graphics/drawable/Drawable;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLeft:F

    float-to-int v1, v1

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mTop:F

    float-to-int v2, v2

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton;->mRight:F

    float-to-int v3, v3

    iget v4, p0, Lcom/hozonauto/widget/SwitchButton;->mBottom:F

    float-to-int v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 363
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnBgDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 365
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBgDrawable:Landroid/graphics/drawable/Drawable;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mLeft:F

    float-to-int v1, v1

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mTop:F

    float-to-int v2, v2

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton;->mRight:F

    float-to-int v3, v3

    iget v4, p0, Lcom/hozonauto/widget/SwitchButton;->mBottom:F

    float-to-int v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 366
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBgDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 371
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 372
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mBackgroundColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 373
    iget v4, p0, Lcom/hozonauto/widget/SwitchButton;->mLeft:F

    iget v5, p0, Lcom/hozonauto/widget/SwitchButton;->mTop:F

    iget v6, p0, Lcom/hozonauto/widget/SwitchButton;->mRight:F

    iget v7, p0, Lcom/hozonauto/widget/SwitchButton;->mBottom:F

    iget v8, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    iget-object v9, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/hozonauto/widget/SwitchButton;->drawRoundRect(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V

    .line 376
    :goto_0
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mUseBgDrawable:Z

    if-nez v0, :cond_2

    .line 378
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 379
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v1, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 380
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLeft:F

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingLeft:F

    add-float v4, v0, v1

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mTop:F

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingTop:F

    add-float v5, v0, v1

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mRight:F

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingRight:F

    sub-float v6, v0, v2

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBottom:F

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mBgPaddingBottom:F

    sub-float v7, v0, v2

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    sub-float v8, v0, v1

    iget-object v9, p0, Lcom/hozonauto/widget/SwitchButton;->mPaint:Landroid/graphics/Paint;

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/hozonauto/widget/SwitchButton;->drawRoundRect(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V

    .line 385
    :cond_2
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    if-nez v0, :cond_3

    .line 386
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mCenterY:F

    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->drawThumb(Landroid/graphics/Canvas;FF)V

    goto :goto_1

    .line 388
    :cond_3
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mCenterX:F

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v1, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->drawThumb(Landroid/graphics/Canvas;FF)V

    :goto_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4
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

    .line 279
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 280
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, -0x80000000

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v0, :cond_0

    if-ne v0, v2, :cond_1

    .line 283
    :cond_0
    iget p1, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_WIDTH:I

    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :cond_1
    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_3

    .line 286
    :cond_2
    iget p2, p0, Lcom/hozonauto/widget/SwitchButton;->DEFAULT_HEIGHT:I

    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 288
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "w",
            "h",
            "oldw",
            "oldh"
        }
    .end annotation

    .line 294
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    int-to-float p2, p2

    const/4 p3, 0x0

    sub-float/2addr p2, p3

    sub-float p4, p2, p3

    .line 297
    iput p4, p0, Lcom/hozonauto/widget/SwitchButton;->mHeight:F

    int-to-float p1, p1

    sub-float/2addr p1, p3

    sub-float v0, p1, p3

    .line 298
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mWidth:F

    .line 299
    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    const/4 v2, 0x1

    const/high16 v3, 0x3f000000    # 0.5f

    if-ne v1, v2, :cond_0

    mul-float/2addr v0, v3

    .line 300
    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    goto :goto_0

    :cond_0
    mul-float/2addr p4, v3

    .line 302
    iput p4, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    .line 304
    :goto_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-----onSizeChanged()---- mViewRadius == "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, "   mShadowRadius == "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShadowRadius:I

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "   mShadowOffset == "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShadowOffset:I

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "    mBorderWidth == "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mBorderWidth:I

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "SwitchButton"

    invoke-static {v0, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton;->mLeft:F

    .line 308
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton;->mTop:F

    .line 309
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mRight:F

    .line 310
    iput p2, p0, Lcom/hozonauto/widget/SwitchButton;->mBottom:F

    add-float p4, p3, p1

    mul-float/2addr p4, v3

    .line 312
    iput p4, p0, Lcom/hozonauto/widget/SwitchButton;->mCenterX:F

    add-float p4, p3, p2

    mul-float/2addr p4, v3

    .line 313
    iput p4, p0, Lcom/hozonauto/widget/SwitchButton;->mCenterY:F

    .line 314
    iget p4, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    add-float v0, p3, p4

    iput v0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinX:F

    sub-float/2addr p1, p4

    .line 315
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxX:F

    add-float/2addr p3, p4

    .line 317
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinY:F

    sub-float/2addr p2, p4

    .line 318
    iput p2, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxY:F

    .line 320
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 321
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_1

    .line 323
    :cond_1
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 326
    :goto_1
    iput-boolean v2, p0, Lcom/hozonauto/widget/SwitchButton;->mIsUiInited:Z

    .line 327
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 758
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const-string v1, "SwitchButton"

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_12

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    const/4 v3, 0x5

    if-ne v0, v3, :cond_0

    goto/16 :goto_3

    .line 762
    :cond_0
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mMode:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 763
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 766
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-eq v0, v3, :cond_7

    const/4 v3, 0x2

    if-eq v0, v3, :cond_4

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    goto/16 :goto_2

    :cond_2
    const-string v0, "onTouchEvent ACTION_CANCEL."

    .line 838
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    iput-boolean v2, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    .line 840
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 841
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isPendingDragState()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isDragState()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 843
    :cond_3
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->cancelDragState()V

    goto/16 :goto_2

    .line 784
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 785
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 786
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->attemptClaimDrag()V

    .line 787
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isPendingDragState()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isDragState()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 790
    :cond_5
    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    if-nez v2, :cond_6

    .line 791
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 792
    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 793
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinX:F

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxX:F

    sub-float/2addr v3, v2

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    goto :goto_0

    .line 795
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 796
    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 797
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinY:F

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxY:F

    sub-float/2addr v3, v2

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    .line 799
    :goto_0
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton;->mUncheckColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lcom/hozonauto/widget/SwitchButton;->mCheckedColor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v0, v3, v4}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 800
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    goto/16 :goto_2

    .line 805
    :cond_7
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    if-nez v0, :cond_8

    return v3

    .line 808
    :cond_8
    iput-boolean v2, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    .line 810
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 812
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Lcom/hozonauto/widget/SwitchButton;->mTouchDownTime:J

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x12c

    cmp-long v0, v0, v6

    if-gtz v0, :cond_9

    .line 814
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->toggle()V

    goto/16 :goto_2

    .line 815
    :cond_9
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isDragState()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->isPendingDragState()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 817
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 818
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 819
    iget v6, p0, Lcom/hozonauto/widget/SwitchButton;->mOrientation:I

    if-nez v6, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_1

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v1, v0

    .line 820
    :goto_1
    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_c

    move v2, v3

    .line 822
    :cond_c
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-ne v2, v0, :cond_d

    .line 823
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->cancelDragState()V

    goto :goto_2

    .line 825
    :cond_d
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    if-nez v0, :cond_e

    .line 826
    iput-boolean v2, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    .line 828
    :cond_e
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    .line 829
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->pendingSettleState()V

    goto :goto_2

    .line 769
    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/hozonauto/widget/SwitchButton;->mTouchDownTime:J

    sub-long/2addr v4, v6

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mClickInterval:I

    int-to-long v6, v0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_10

    .line 770
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/hozonauto/widget/SwitchButton;->mTouchDownTime:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_10

    const-string p1, "quick click return!"

    .line 771
    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 774
    :cond_10
    iput-boolean v3, p0, Lcom/hozonauto/widget/SwitchButton;->mIsTouchingDown:Z

    .line 775
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton;->attemptClaimDrag()V

    .line 776
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/widget/SwitchButton;->mTouchDownTime:J

    .line 778
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 780
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mPostPendingDrag:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 848
    :cond_11
    :goto_2
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 759
    :cond_12
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onTouchEvent return isEnabled: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " mLoadingAnimator.isRunning(): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " mAnimateState: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mAnimateState:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public setAnimBgDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bgOn",
            "bgOff"
        }
    .end annotation

    .line 1531
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnBgDrawable:Landroid/graphics/drawable/Drawable;

    .line 1532
    iput-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffBgDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setAnimThumbDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "thumbOn",
            "thumbOff"
        }
    .end annotation

    .line 1522
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOnThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 1523
    iput-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->animSwitchOffThumbDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setBgDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 1527
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mBgDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setChecked(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "checked"
        }
    .end annotation

    const/4 v0, 0x0

    .line 544
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/SwitchButton;->setChecked(ZZ)V

    return-void
.end method

.method public setChecked(ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "checked",
            "doAnimate"
        }
    .end annotation

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setChecked checked "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SwitchButton"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->setProperties(Z)V

    .line 553
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 555
    iget-boolean p2, p0, Lcom/hozonauto/widget/SwitchButton;->mIsUiInited:Z

    if-nez p2, :cond_1

    .line 556
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result p2

    if-ne p1, p2, :cond_0

    .line 557
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    goto :goto_0

    .line 559
    :cond_0
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mIsChecked:Z

    .line 560
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    .line 561
    invoke-direct {p0, v1}, Lcom/hozonauto/widget/SwitchButton;->broadcastEvent(Z)V

    :goto_0
    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 568
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/SwitchButton;->setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    goto :goto_1

    .line 570
    :cond_2
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/SwitchButton;->setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V

    .line 573
    :goto_1
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 574
    iget-object p2, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 577
    :cond_3
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->cancelLoadingAnimation()V

    .line 578
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/SwitchButton;->doSwitchAnimatorConditional(Z)V

    goto :goto_2

    .line 581
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 582
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton;->mValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 584
    :cond_5
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-ne p1, v0, :cond_6

    .line 585
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void

    :cond_6
    const/4 p1, 0x1

    .line 588
    invoke-direct {p0, p2, p1, v1}, Lcom/hozonauto/widget/SwitchButton;->toggle(ZZZ)V

    :goto_2
    return-void
.end method

.method public setCheckedViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "viewState"
        }
    .end annotation

    .line 346
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mViewRadius:F

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    .line 347
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mCheckedColor:I

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 348
    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    .line 349
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxX:F

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 350
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMaxY:F

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    return-void
.end method

.method public setContentDescription(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDescription"
        }
    .end annotation

    .line 269
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 270
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 273
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "$HozonWidget_SwitchButton"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setEnableEffect(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 907
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mEnableEffect:Z

    return-void
.end method

.method public setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 1536
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setLoadingTimeout(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "timeout"
        }
    .end annotation

    .line 513
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mLoadingTimeout:I

    return-void
.end method

.method public setMode(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 490
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 488
    :cond_1
    :goto_0
    iput p1, p0, Lcom/hozonauto/widget/SwitchButton;->mMode:I

    return-void
.end method

.method public setOnCheckedChangeListener(Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "l"
        }
    .end annotation

    .line 1004
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mOnCheckedChangeListener:Lcom/hozonauto/widget/SwitchButton$OnCheckedChangeListener;

    return-void
.end method

.method public final setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "l"
        }
    .end annotation

    .line 995
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 996
    invoke-super {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final setPadding(IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    const/4 p1, 0x0

    .line 127
    invoke-super {p0, p1, p1, p1, p1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public setShadowEffect(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mShadowEffect"
        }
    .end annotation

    .line 893
    iget-boolean v0, p0, Lcom/hozonauto/widget/SwitchButton;->mShadowEffect:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 896
    :cond_0
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mShadowEffect:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 899
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/widget/SwitchButton;->mShadowRadius:I

    int-to-float v1, v1

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton;->mShadowColor:I

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    goto :goto_0

    .line 901
    :cond_1
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v0, v0, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :goto_0
    return-void
.end method

.method public setShowLoading(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showLoading"
        }
    .end annotation

    .line 505
    iput-boolean p1, p0, Lcom/hozonauto/widget/SwitchButton;->mShowLoading:Z

    return-void
.end method

.method public setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 1518
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setUncheckViewState(Lcom/hozonauto/widget/SwitchButton$ViewState;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "viewState"
        }
    .end annotation

    const/4 v0, 0x0

    .line 335
    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    .line 336
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->mUncheckColor:I

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    const/4 v0, 0x0

    .line 337
    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    .line 338
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinX:F

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 339
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton;->thumbMinY:F

    iput v0, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    return-void
.end method

.method public toggle()V
    .locals 1

    const/4 v0, 0x1

    .line 629
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/SwitchButton;->toggle(Z)V

    return-void
.end method

.method public toggle(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animate"
        }
    .end annotation

    const/4 v0, 0x1

    .line 638
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/SwitchButton;->toggle(ZZ)V

    return-void
.end method
