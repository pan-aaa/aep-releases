.class public Lcom/hozon/widget/PopupWindow;
.super Ljava/lang/Object;
.source "PopupWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/PopupWindow$PopupBackgroundView;,
        Lcom/hozon/widget/PopupWindow$PopupDecorView;,
        Lcom/hozon/widget/PopupWindow$OnDismissListener;
    }
.end annotation


# static fields
.field private static final ABOVE_ANCHOR_STATE_SET:[I

.field private static final ANIMATION_STYLE_DEFAULT:I = -0x1

.field private static final DEFAULT_ANCHORED_GRAVITY:I = 0x800033

.field public static final INPUT_METHOD_FROM_FOCUSABLE:I = 0x0

.field public static final INPUT_METHOD_NEEDED:I = 0x1

.field public static final INPUT_METHOD_NOT_NEEDED:I = 0x2


# instance fields
.field private mAboveAnchor:Z

.field private mAboveAnchorBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private mAffectSystemUI:Z

.field private mAllowScrollingAnchorParent:Z

.field private mAnchor:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mAnchorRoot:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mAnchorXoff:I

.field private mAnchorYoff:I

.field private mAnchoredGravity:I

.field private mAnimationStyle:I

.field private mAttachedInDecor:Z

.field private mAttachedInDecorSet:Z

.field private mBackground:Landroid/graphics/drawable/Drawable;

.field private mBackgroundView:Landroid/view/View;

.field private mBelowAnchorBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private mClipToScreen:Z

.field private mClippingEnabled:Z

.field private mContentView:Landroid/view/View;

.field private mContext:Landroid/content/Context;

.field private mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

.field private mElevation:F

.field private mEnterTransition:Landroid/transition/Transition;

.field private mEpicenterBounds:Landroid/graphics/Rect;

.field private mExitTransition:Landroid/transition/Transition;

.field private mFocusable:Z

.field private mGravity:I

.field private mHeight:I

.field private mHeightMode:I

.field private mIgnoreCheekPress:Z

.field private mInputMethodMode:I

.field private mIsAnchorRootAttached:Z

.field private mIsDropdown:Z

.field private mIsShowing:Z

.field private mIsTransitioningToDismiss:Z

.field private mLastHeight:I

.field private mLastWidth:I

.field private mLayoutInScreen:Z

.field private mLayoutInsetDecor:Z

.field private mNotTouchModal:Z

.field private final mOnAnchorDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

.field private final mOnAnchorRootDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

.field private mOnDismissListener:Lcom/hozon/widget/PopupWindow$OnDismissListener;

.field private final mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

.field private final mOnScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

.field private mOutsideTouchable:Z

.field private mOverlapAnchor:Z

.field private mParentRootView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mPopupViewInitialLayoutDirectionInherited:Z

.field private mSoftInputMode:I

.field private mSplitTouchEnabled:I

.field private final mTempRect:Landroid/graphics/Rect;

.field private final mTmpAppLocation:[I

.field private final mTmpDrawingLocation:[I

.field private final mTmpScreenLocation:[I

.field private mTouchInterceptor:Landroid/view/View$OnTouchListener;

.field private mTouchable:Z

.field private mTransitioner:Landroid/animation/LayoutTransition;

.field private mViewEnterAnimator:I

.field private mWidth:I

.field private mWidthMode:I

.field private mWindowLayoutType:I

.field private mWindowManager:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 179
    sget v1, Lcom/hozon/R$attr;->state_above_anchor:I

    const/4 v2, 0x0

    aput v1, v0, v2

    sput-object v0, Lcom/hozon/widget/PopupWindow;->ABOVE_ANCHOR_STATE_SET:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 312
    invoke-direct {p0, v1, v0, v0}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    const/4 v0, 0x0

    .line 339
    invoke-direct {p0, v0, p1, p2}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 242
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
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

    .line 251
    sget v0, Lcom/hozon/R$attr;->popupWindowStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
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

    const/4 v0, 0x0

    .line 260
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAffectSystemUI:Z

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 103
    iput-object v2, p0, Lcom/hozon/widget/PopupWindow;->mTmpDrawingLocation:[I

    new-array v2, v1, [I

    .line 104
    iput-object v2, p0, Lcom/hozon/widget/PopupWindow;->mTmpScreenLocation:[I

    new-array v1, v1, [I

    .line 105
    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mTmpAppLocation:[I

    .line 106
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mTempRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    .line 136
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mInputMethodMode:I

    .line 137
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mSoftInputMode:I

    .line 138
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mTouchable:Z

    .line 139
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mOutsideTouchable:Z

    .line 140
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mClippingEnabled:Z

    const/4 v2, -0x1

    .line 141
    iput v2, p0, Lcom/hozon/widget/PopupWindow;->mSplitTouchEnabled:I

    .line 144
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAllowScrollingAnchorParent:Z

    .line 145
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInsetDecor:Z

    .line 147
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecor:Z

    .line 148
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecorSet:Z

    const/4 v0, -0x2

    .line 153
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mWidth:I

    .line 156
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mHeight:I

    const/16 v0, 0x3e8

    .line 170
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    .line 173
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mIgnoreCheekPress:Z

    .line 175
    iput v2, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    .line 177
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mGravity:I

    .line 181
    new-instance v0, Lcom/hozon/widget/PopupWindow$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$1;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 197
    new-instance v0, Lcom/hozon/widget/PopupWindow$2;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$2;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorRootDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 214
    new-instance v0, Lcom/hozon/widget/PopupWindow$3;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$3;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 221
    new-instance v0, Lcom/hozon/widget/PopupWindow$4;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$4;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 1418
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mViewEnterAnimator:I

    .line 269
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    const-string v0, "window"

    .line 270
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    .line 271
    sget-object v0, Lcom/hozon/R$styleable;->PopupWindow:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 272
    sget p2, Lcom/hozon/R$styleable;->PopupWindow_popupBackground:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 273
    sget p3, Lcom/hozon/R$styleable;->PopupWindow_popupElevation:I

    const/4 p4, 0x0

    invoke-virtual {p1, p3, p4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    iput p3, p0, Lcom/hozon/widget/PopupWindow;->mElevation:F

    .line 274
    sget p3, Lcom/hozon/R$styleable;->PopupWindow_overlapAnchor:I

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/hozon/widget/PopupWindow;->mOverlapAnchor:Z

    .line 279
    sget p3, Lcom/hozon/R$styleable;->PopupWindow_popupAnimationStyle:I

    invoke-virtual {p1, p3}, Landroid/content/res/TypedArray;->hasValueOrEmpty(I)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 280
    sget p3, Lcom/hozon/R$styleable;->PopupWindow_popupAnimationStyle:I

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    .line 281
    sget p4, Lcom/hozon/R$style;->Animation_PopupWindow:I

    if-ne p3, p4, :cond_0

    .line 282
    iput v2, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    goto :goto_0

    .line 284
    :cond_0
    iput p3, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    goto :goto_0

    .line 287
    :cond_1
    iput v2, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    .line 290
    :goto_0
    sget p3, Lcom/hozon/R$styleable;->PopupWindow_popupEnterTransition:I

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    invoke-direct {p0, p3}, Lcom/hozon/widget/PopupWindow;->getTransition(I)Landroid/transition/Transition;

    move-result-object p3

    .line 292
    sget p4, Lcom/hozon/R$styleable;->PopupWindow_popupExitTransition:I

    invoke-virtual {p1, p4}, Landroid/content/res/TypedArray;->hasValueOrEmpty(I)Z

    move-result p4

    if-eqz p4, :cond_2

    .line 293
    sget p3, Lcom/hozon/R$styleable;->PopupWindow_popupExitTransition:I

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    invoke-direct {p0, p3}, Lcom/hozon/widget/PopupWindow;->getTransition(I)Landroid/transition/Transition;

    goto :goto_1

    :cond_2
    if-nez p3, :cond_3

    goto :goto_1

    .line 295
    :cond_3
    invoke-virtual {p3}, Landroid/transition/Transition;->clone()Landroid/transition/Transition;

    .line 298
    :goto_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 302
    invoke-virtual {p0, p2}, Lcom/hozon/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    const/4 v0, 0x0

    .line 325
    invoke-direct {p0, p1, v0, v0}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "contentView",
            "width",
            "height"
        }
    .end annotation

    const/4 v0, 0x0

    .line 355
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;IIZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "contentView",
            "width",
            "height",
            "focusable"
        }
    .end annotation

    .line 370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAffectSystemUI:Z

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 103
    iput-object v2, p0, Lcom/hozon/widget/PopupWindow;->mTmpDrawingLocation:[I

    new-array v2, v1, [I

    .line 104
    iput-object v2, p0, Lcom/hozon/widget/PopupWindow;->mTmpScreenLocation:[I

    new-array v1, v1, [I

    .line 105
    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mTmpAppLocation:[I

    .line 106
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mTempRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    .line 136
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mInputMethodMode:I

    .line 137
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mSoftInputMode:I

    .line 138
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mTouchable:Z

    .line 139
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mOutsideTouchable:Z

    .line 140
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mClippingEnabled:Z

    const/4 v2, -0x1

    .line 141
    iput v2, p0, Lcom/hozon/widget/PopupWindow;->mSplitTouchEnabled:I

    .line 144
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAllowScrollingAnchorParent:Z

    .line 145
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInsetDecor:Z

    .line 147
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecor:Z

    .line 148
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecorSet:Z

    const/4 v0, -0x2

    .line 153
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mWidth:I

    .line 156
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mHeight:I

    const/16 v0, 0x3e8

    .line 170
    iput v0, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    .line 173
    iput-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mIgnoreCheekPress:Z

    .line 175
    iput v2, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    .line 177
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mGravity:I

    .line 181
    new-instance v0, Lcom/hozon/widget/PopupWindow$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$1;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 197
    new-instance v0, Lcom/hozon/widget/PopupWindow$2;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$2;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorRootDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 214
    new-instance v0, Lcom/hozon/widget/PopupWindow$3;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$3;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 221
    new-instance v0, Lcom/hozon/widget/PopupWindow$4;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$4;-><init>(Lcom/hozon/widget/PopupWindow;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 1418
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mViewEnterAnimator:I

    if-eqz p1, :cond_0

    .line 372
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    const-string v1, "window"

    .line 373
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    .line 375
    :cond_0
    invoke-virtual {p0, p1}, Lcom/hozon/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 376
    invoke-virtual {p0, p2}, Lcom/hozon/widget/PopupWindow;->setWidth(I)V

    .line 377
    invoke-virtual {p0, p3}, Lcom/hozon/widget/PopupWindow;->setHeight(I)V

    .line 378
    invoke-virtual {p0, p4}, Lcom/hozon/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/PopupWindow;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->alignToAnchor()V

    return-void
.end method

.method static synthetic access$102(Lcom/hozon/widget/PopupWindow;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mIsAnchorRootAttached:Z

    return p1
.end method

.method static synthetic access$200(Lcom/hozon/widget/PopupWindow;Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3}, Lcom/hozon/widget/PopupWindow;->dismissImmediate(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozon/widget/PopupWindow;)Landroid/view/View$OnTouchListener;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/hozon/widget/PopupWindow;->mTouchInterceptor:Landroid/view/View$OnTouchListener;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozon/widget/PopupWindow;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/hozon/widget/PopupWindow;->mAboveAnchor:Z

    return p0
.end method

.method static synthetic access$800()[I
    .locals 1

    .line 70
    sget-object v0, Lcom/hozon/widget/PopupWindow;->ABOVE_ANCHOR_STATE_SET:[I

    return-object v0
.end method

.method private alignToAnchor()V
    .locals 10

    .line 2330
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v2, v0

    if-eqz v2, :cond_1

    .line 2331
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->hasDecorView()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2332
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getDecorViewLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 2334
    iget v4, p0, Lcom/hozon/widget/PopupWindow;->mAnchorXoff:I

    iget v5, p0, Lcom/hozon/widget/PopupWindow;->mAnchorYoff:I

    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v7, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget v8, p0, Lcom/hozon/widget/PopupWindow;->mAnchoredGravity:I

    const/4 v9, 0x0

    move-object v1, p0

    move-object v3, v0

    invoke-virtual/range {v1 .. v9}, Lcom/hozon/widget/PopupWindow;->findDropDownPosition(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/hozon/widget/PopupWindow;->updateAboveAnchor(Z)V

    .line 2335
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/hozon/widget/PopupWindow;->update(IIIIZ)V

    :cond_1
    return-void
.end method

.method private computeAnimationResource()I
    .locals 2

    .line 1548
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    .line 1549
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    if-eqz v0, :cond_1

    .line 1550
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAboveAnchor:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/hozon/R$style;->Animation_DropDownUp:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/hozon/R$style;->Animation_DropDownDown:I

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    return v0
.end method

.method private computeFlags(I)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "curFlags"
        }
    .end annotation

    const v0, -0x868219

    and-int/2addr p1, v0

    .line 1509
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIgnoreCheekPress:Z

    if-eqz v0, :cond_0

    const v0, 0x8000

    or-int/2addr p1, v0

    .line 1512
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mFocusable:Z

    const/high16 v1, 0x20000

    if-nez v0, :cond_1

    or-int/lit8 p1, p1, 0x8

    .line 1514
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mInputMethodMode:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    goto :goto_0

    .line 1517
    :cond_1
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mInputMethodMode:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    :goto_0
    or-int/2addr p1, v1

    .line 1520
    :cond_2
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mTouchable:Z

    if-nez v0, :cond_3

    or-int/lit8 p1, p1, 0x10

    .line 1523
    :cond_3
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mOutsideTouchable:Z

    if-eqz v0, :cond_4

    const/high16 v0, 0x40000

    or-int/2addr p1, v0

    .line 1526
    :cond_4
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mClippingEnabled:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mClipToScreen:Z

    if-eqz v0, :cond_6

    :cond_5
    or-int/lit16 p1, p1, 0x200

    .line 1529
    :cond_6
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isSplitTouchEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    const/high16 v0, 0x800000

    or-int/2addr p1, v0

    .line 1532
    :cond_7
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInScreen:Z

    if-eqz v0, :cond_8

    or-int/lit16 p1, p1, 0x100

    .line 1535
    :cond_8
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInsetDecor:Z

    if-eqz v0, :cond_9

    const/high16 v0, 0x10000

    or-int/2addr p1, v0

    .line 1538
    :cond_9
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mNotTouchModal:Z

    if-eqz v0, :cond_a

    or-int/lit8 p1, p1, 0x20

    .line 1541
    :cond_a
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecor:Z

    if-eqz v0, :cond_b

    const/high16 v0, 0x40000000    # 2.0f

    or-int/2addr p1, v0

    :cond_b
    return p1
.end method

.method private computeGravity()I
    .locals 2

    .line 1438
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mGravity:I

    if-nez v0, :cond_0

    const v0, 0x800033

    .line 1439
    :cond_0
    iget-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mClipToScreen:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mClippingEnabled:Z

    if-eqz v1, :cond_2

    :cond_1
    const/high16 v1, 0x10000000

    or-int/2addr v0, v1

    :cond_2
    return v0
.end method

.method private createBackgroundView(Landroid/view/View;)Lcom/hozon/widget/PopupWindow$PopupBackgroundView;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    .line 1325
    new-instance v0, Lcom/hozon/widget/PopupWindow$PopupBackgroundView;

    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/hozon/widget/PopupWindow$PopupBackgroundView;-><init>(Lcom/hozon/widget/PopupWindow;Landroid/content/Context;)V

    .line 1326
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, -0x2

    const/4 v3, -0x1

    if-eqz v1, :cond_0

    .line 1328
    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    .line 1333
    :goto_0
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1334
    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x4

    .line 1335
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-object v0
.end method

.method private createDecorView(Landroid/view/View;)Lcom/hozon/widget/PopupWindow$PopupDecorView;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    .line 1346
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, -0x2

    const/4 v2, -0x1

    if-eqz v0, :cond_0

    .line 1348
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    .line 1354
    :goto_0
    new-instance v0, Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iget-object v3, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v3}, Lcom/hozon/widget/PopupWindow$PopupDecorView;-><init>(Lcom/hozon/widget/PopupWindow;Landroid/content/Context;)V

    .line 1355
    invoke-virtual {v0, p1, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    const/4 p1, 0x0

    .line 1356
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1357
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    return-object v0
.end method

.method private dismissImmediate(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "decorView",
            "contentHolder",
            "contentView"
        }
    .end annotation

    .line 1953
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1954
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 1958
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    const/4 p1, 0x0

    .line 1963
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    .line 1964
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackgroundView:Landroid/view/View;

    const/4 p1, 0x0

    .line 1965
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mIsTransitioningToDismiss:Z

    return-void
.end method

.method private getAppRootView(Landroid/view/View;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anchor"
        }
    .end annotation

    .line 2341
    :try_start_0
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getInstance()Landroid/view/WindowManagerGlobal;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowManagerGlobal;->getWindowView(Landroid/os/IBinder;)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    return-object v0

    :catch_0
    move-exception v0

    .line 2346
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodError;->printStackTrace()V

    .line 2348
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private getTransition(I)Landroid/transition/Transition;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    if-eqz p1, :cond_1

    const/high16 v0, 0x10f0000

    if-eq p1, v0, :cond_1

    .line 449
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/transition/TransitionInflater;->from(Landroid/content/Context;)Landroid/transition/TransitionInflater;

    move-result-object v0

    .line 450
    invoke-virtual {v0, p1}, Landroid/transition/TransitionInflater;->inflateTransition(I)Landroid/transition/Transition;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 452
    instance-of v0, p1, Landroid/transition/TransitionSet;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/transition/TransitionSet;

    invoke-virtual {v0}, Landroid/transition/TransitionSet;->getTransitionCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private initAnimation(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    if-eqz p1, :cond_0

    const/16 p1, 0x30

    .line 1395
    invoke-direct {p0, p1}, Lcom/hozon/widget/PopupWindow;->setTransition(I)V

    .line 1396
    sget p1, Lcom/hozon/R$animator;->anim_pop_enter_bottom:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/PopupWindow;->setViewEnterAnimator(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x50

    .line 1398
    invoke-direct {p0, p1}, Lcom/hozon/widget/PopupWindow;->setTransition(I)V

    .line 1399
    sget p1, Lcom/hozon/R$animator;->anim_pop_enter_top:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/PopupWindow;->setViewEnterAnimator(I)V

    :goto_0
    return-void
.end method

.method private invokePopup(Landroid/view/WindowManager$LayoutParams;F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "p",
            "anchorY"
        }
    .end annotation

    .line 1371
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 1372
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    .line 1374
    :cond_0
    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    int-to-float v0, v0

    cmpl-float p2, v0, p2

    const/4 v0, 0x0

    if-ltz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    move p2, v0

    :goto_0
    invoke-direct {p0, p2}, Lcom/hozon/widget/PopupWindow;->initAnimation(Z)V

    .line 1375
    iget-object p2, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    .line 1376
    iget-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInsetDecor:Z

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V

    .line 1377
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->setLayoutDirectionFromAnchor()V

    .line 1378
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1, p2, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1379
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mEnterTransition:Landroid/transition/Transition;

    if-eqz p1, :cond_2

    .line 1380
    new-instance v0, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v0}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/transition/Transition;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 1381
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mEnterTransition:Landroid/transition/Transition;

    new-instance v0, Lcom/hozon/widget/PopupWindow$5;

    invoke-direct {v0, p0}, Lcom/hozon/widget/PopupWindow$5;-><init>(Lcom/hozon/widget/PopupWindow;)V

    invoke-virtual {p1, v0}, Landroid/transition/Transition;->addListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    .line 1387
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mEnterTransition:Landroid/transition/Transition;

    invoke-virtual {p2, p1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->requestEnterTransition(Landroid/transition/Transition;)V

    goto :goto_1

    .line 1389
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private positionInDisplayHorizontal(Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z
    .locals 1
    .param p1    # Landroid/view/WindowManager$LayoutParams;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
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
            "outParams",
            "width",
            "drawingLocationX",
            "screenLocationX",
            "displayFrameLeft",
            "displayFrameRight",
            "canResize"
        }
    .end annotation

    sub-int/2addr p4, p3

    .line 1728
    iget p3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr p3, p4

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int v0, p3, p2

    if-le v0, p6, :cond_0

    sub-int/2addr v0, p6

    sub-int/2addr p3, v0

    .line 1733
    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1736
    :cond_0
    iget p3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ge p3, p5, :cond_2

    .line 1739
    iput p5, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr p6, p5

    if-eqz p7, :cond_1

    if-le p2, p6, :cond_1

    .line 1743
    iput p6, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p2, 0x1

    .line 1749
    :goto_1
    iget p3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr p3, p4

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    return p2
.end method

.method private positionInDisplayVertical(Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z
    .locals 1
    .param p1    # Landroid/view/WindowManager$LayoutParams;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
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
            "outParams",
            "height",
            "drawingLocationY",
            "screenLocationY",
            "displayFrameTop",
            "displayFrameBottom",
            "canResize"
        }
    .end annotation

    sub-int/2addr p4, p3

    .line 1681
    iget p3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr p3, p4

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1682
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    add-int v0, p3, p2

    if-le v0, p6, :cond_0

    sub-int/2addr v0, p6

    sub-int/2addr p3, v0

    .line 1687
    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1690
    :cond_0
    iget p3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ge p3, p5, :cond_2

    .line 1693
    iput p5, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr p6, p5

    if-eqz p7, :cond_1

    if-le p2, p6, :cond_1

    .line 1697
    iput p6, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p2, 0x1

    .line 1703
    :goto_1
    iget p3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr p3, p4

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    return p2
.end method

.method private preparePopup(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "p"
        }
    .end annotation

    .line 1287
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    if-eqz p1, :cond_2

    .line 1293
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    if-eqz p1, :cond_0

    .line 1294
    invoke-virtual {p1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->cancelTransitions()V

    .line 1299
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_1

    .line 1300
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/hozon/widget/PopupWindow;->createBackgroundView(Landroid/view/View;)Lcom/hozon/widget/PopupWindow$PopupBackgroundView;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackgroundView:Landroid/view/View;

    .line 1301
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1303
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackgroundView:Landroid/view/View;

    .line 1306
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackgroundView:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/hozon/widget/PopupWindow;->createDecorView(Landroid/view/View;)Lcom/hozon/widget/PopupWindow$PopupDecorView;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    .line 1309
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackgroundView:Landroid/view/View;

    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mElevation:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    const/4 p1, 0x0

    .line 1315
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mPopupViewInitialLayoutDirectionInherited:Z

    return-void

    .line 1288
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "You must specify a valid content view by calling setContentView() before attempting to show the popup."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setLayoutDirectionFromAnchor()V
    .locals 2

    .line 1429
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 1430
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 1431
    iget-boolean v1, p0, Lcom/hozon/widget/PopupWindow;->mPopupViewInitialLayoutDirectionInherited:Z

    if-eqz v1, :cond_0

    .line 1432
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    :cond_0
    return-void
.end method

.method private setTransition(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 1404
    new-instance v0, Landroid/transition/Slide;

    invoke-direct {v0}, Landroid/transition/Slide;-><init>()V

    const-wide/16 v1, 0x64

    .line 1405
    invoke-virtual {v0, v1, v2}, Landroid/transition/Slide;->setDuration(J)Landroid/transition/Transition;

    .line 1406
    sget-object v3, Lcom/hozon/utils/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v3}, Landroid/transition/Slide;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 1407
    invoke-virtual {v0, p1}, Landroid/transition/Slide;->setSlideEdge(I)V

    const/4 v3, 0x1

    .line 1408
    invoke-virtual {v0, v3}, Landroid/transition/Slide;->setMode(I)V

    .line 1409
    new-instance v0, Landroid/transition/Slide;

    invoke-direct {v0}, Landroid/transition/Slide;-><init>()V

    .line 1410
    invoke-virtual {v0, v1, v2}, Landroid/transition/Slide;->setDuration(J)Landroid/transition/Transition;

    .line 1411
    invoke-virtual {v0, p1}, Landroid/transition/Slide;->setSlideEdge(I)V

    .line 1412
    sget-object p1, Lcom/hozon/utils/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, p1}, Landroid/transition/Slide;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    const/4 p1, 0x2

    .line 1413
    invoke-virtual {v0, p1}, Landroid/transition/Slide;->setMode(I)V

    return-void
.end method

.method private tryFitHorizontal(Landroid/view/WindowManager$LayoutParams;IIIIIIIZ)Z
    .locals 9
    .param p1    # Landroid/view/WindowManager$LayoutParams;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outParams",
            "xOffset",
            "width",
            "anchorWidth",
            "drawingLocationX",
            "screenLocationX",
            "displayFrameLeft",
            "displayFrameRight",
            "allowResize"
        }
    .end annotation

    sub-int v0, p6, p5

    move-object v1, p1

    .line 1710
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr v2, v0

    sub-int v0, p8, v2

    const/4 v8, 0x1

    if-ltz v2, :cond_0

    move v2, p3

    if-gt v2, v0, :cond_1

    return v8

    :cond_0
    move v2, p3

    :cond_1
    move-object v0, p0

    move-object v1, p1

    move v2, p3

    move v3, p5

    move v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    .line 1716
    invoke-direct/range {v0 .. v7}, Lcom/hozon/widget/PopupWindow;->positionInDisplayHorizontal(Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z

    move-result v0

    if-eqz v0, :cond_2

    return v8

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private tryFitVertical(Landroid/view/WindowManager$LayoutParams;IIIIIIIZ)Z
    .locals 10
    .param p1    # Landroid/view/WindowManager$LayoutParams;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outParams",
            "yOffset",
            "height",
            "anchorHeight",
            "drawingLocationY",
            "screenLocationY",
            "displayFrameTop",
            "displayFrameBottom",
            "allowResize"
        }
    .end annotation

    move-object v1, p1

    move v2, p3

    sub-int v0, p6, p5

    .line 1653
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v3, v0

    sub-int v0, p8, v3

    const/4 v8, 0x1

    if-ltz v3, :cond_0

    if-gt v2, v0, :cond_0

    return v8

    :cond_0
    sub-int/2addr v3, p4

    sub-int v3, v3, p7

    if-gt v2, v3, :cond_2

    move-object v9, p0

    .line 1662
    iget-boolean v0, v9, Lcom/hozon/widget/PopupWindow;->mOverlapAnchor:Z

    if-eqz v0, :cond_1

    add-int v0, p2, p4

    goto :goto_0

    :cond_1
    move v0, p2

    :goto_0
    sub-int v2, p5, v2

    add-int/2addr v2, v0

    .line 1665
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    return v8

    :cond_2
    move-object v9, p0

    move-object v0, p0

    move-object v1, p1

    move v2, p3

    move v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    .line 1670
    invoke-direct/range {v0 .. v7}, Lcom/hozon/widget/PopupWindow;->positionInDisplayVertical(Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z

    move-result v0

    if-eqz v0, :cond_3

    return v8

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method private update(Landroid/view/View;ZIIII)V
    .locals 20
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "updateLocation",
            "xoff",
            "yoff",
            "width",
            "height"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v1, p1

    move/from16 v0, p3

    move/from16 v2, p4

    .line 2217
    invoke-virtual/range {p0 .. p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/hozon/widget/PopupWindow;->hasContentView()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_9

    .line 2221
    :cond_0
    iget-object v3, v9, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    .line 2222
    iget v7, v9, Lcom/hozon/widget/PopupWindow;->mAnchoredGravity:I

    if-eqz p2, :cond_2

    .line 2224
    iget v4, v9, Lcom/hozon/widget/PopupWindow;->mAnchorXoff:I

    if-ne v4, v0, :cond_1

    iget v4, v9, Lcom/hozon/widget/PopupWindow;->mAnchorYoff:I

    if-eq v4, v2, :cond_2

    :cond_1
    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    if-eqz v3, :cond_4

    .line 2225
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_4

    if-eqz v4, :cond_3

    iget-boolean v3, v9, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    if-eqz v4, :cond_5

    .line 2229
    iput v0, v9, Lcom/hozon/widget/PopupWindow;->mAnchorXoff:I

    .line 2230
    iput v2, v9, Lcom/hozon/widget/PopupWindow;->mAnchorYoff:I

    goto :goto_2

    .line 2226
    :cond_4
    :goto_1
    invoke-virtual {v9, v1, v0, v2, v7}, Lcom/hozon/widget/PopupWindow;->attachToAnchor(Landroid/view/View;III)V

    .line 2233
    :cond_5
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/hozon/widget/PopupWindow;->getDecorViewLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v12

    .line 2234
    iget v13, v12, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2235
    iget v14, v12, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 2236
    iget v15, v12, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 2237
    iget v8, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 2238
    iget v6, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez p5, :cond_6

    .line 2243
    iget v0, v9, Lcom/hozon/widget/PopupWindow;->mWidth:I

    move/from16 v16, v0

    goto :goto_3

    :cond_6
    move/from16 v16, p5

    :goto_3
    if-gez p6, :cond_7

    .line 2246
    iget v0, v9, Lcom/hozon/widget/PopupWindow;->mHeight:I

    move/from16 v17, v0

    goto :goto_4

    :cond_7
    move/from16 v17, p6

    .line 2249
    :goto_4
    iget v3, v9, Lcom/hozon/widget/PopupWindow;->mAnchorXoff:I

    iget v4, v9, Lcom/hozon/widget/PopupWindow;->mAnchorYoff:I

    iget-boolean v5, v9, Lcom/hozon/widget/PopupWindow;->mAllowScrollingAnchorParent:Z

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move/from16 v18, v5

    move/from16 v5, v16

    move v10, v6

    move/from16 v6, v17

    move v11, v8

    move/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/hozon/widget/PopupWindow;->findDropDownPosition(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z

    move-result v0

    .line 2250
    invoke-virtual {v9, v0}, Lcom/hozon/widget/PopupWindow;->updateAboveAnchor(Z)V

    .line 2252
    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-ne v13, v0, :cond_9

    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v11, v0, :cond_9

    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne v10, v0, :cond_9

    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne v14, v0, :cond_9

    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq v15, v0, :cond_8

    goto :goto_5

    :cond_8
    const/16 v19, 0x0

    goto :goto_6

    :cond_9
    :goto_5
    const/16 v19, 0x1

    :goto_6
    if-gez v16, :cond_a

    move/from16 v0, v16

    goto :goto_7

    .line 2258
    :cond_a
    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->width:I

    :goto_7
    if-gez v17, :cond_b

    move/from16 v1, v17

    goto :goto_8

    .line 2259
    :cond_b
    iget v1, v12, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 2260
    :goto_8
    iget v2, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v3, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    move-object/from16 p1, p0

    move/from16 p2, v2

    move/from16 p3, v3

    move/from16 p4, v0

    move/from16 p5, v1

    move/from16 p6, v19

    invoke-virtual/range {p1 .. p6}, Lcom/hozon/widget/PopupWindow;->update(IIIIZ)V

    :cond_c
    :goto_9
    return-void
.end method


# virtual methods
.method protected attachToAnchor(Landroid/view/View;III)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff",
            "yoff",
            "gravity"
        }
    .end annotation

    .line 2299
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->detachFromAnchor()V

    if-eqz p1, :cond_1

    .line 2301
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2303
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mOnScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 2305
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 2307
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 2308
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorRootDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 2309
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2311
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    .line 2312
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mAnchorRoot:Ljava/lang/ref/WeakReference;

    .line 2313
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mIsAnchorRootAttached:Z

    .line 2314
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mAnchorRoot:Ljava/lang/ref/WeakReference;

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mParentRootView:Ljava/lang/ref/WeakReference;

    .line 2316
    :cond_1
    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mAnchorXoff:I

    .line 2317
    iput p3, p0, Lcom/hozon/widget/PopupWindow;->mAnchorYoff:I

    .line 2318
    iput p4, p0, Lcom/hozon/widget/PopupWindow;->mAnchoredGravity:I

    return-void
.end method

.method protected final createPopupLayoutParams(Landroid/os/IBinder;Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "token",
            "view"
        }
    .end annotation

    .line 1454
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 1456
    invoke-virtual {p2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p2

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    const p2, 0x18406a8

    .line 1457
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 1459
    :cond_0
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-direct {p0, p2}, Lcom/hozon/widget/PopupWindow;->computeFlags(I)I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1461
    :goto_0
    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 1462
    iget-object p2, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_1

    .line 1463
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    goto :goto_1

    :cond_1
    const/4 p2, -0x3

    .line 1465
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 1468
    :goto_1
    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mHeightMode:I

    if-gez p2, :cond_2

    .line 1469
    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mLastHeight:I

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_2

    .line 1471
    :cond_2
    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mHeight:I

    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mLastHeight:I

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1474
    :goto_2
    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mWidthMode:I

    if-gez p2, :cond_3

    .line 1475
    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mLastWidth:I

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_3

    .line 1477
    :cond_3
    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mWidth:I

    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mLastWidth:I

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1483
    :goto_3
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeGravity()I

    move-result p2

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1485
    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    const/16 v1, 0x3e8

    if-lt p2, v1, :cond_4

    const/16 v1, 0x7cf

    if-gt p2, v1, :cond_4

    .line 1486
    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    goto :goto_4

    .line 1488
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PopupWindow mWindowLayoutType="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " remove token"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    .line 1490
    :goto_4
    iget p1, p0, Lcom/hozon/widget/PopupWindow;->mSoftInputMode:I

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 1491
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeAnimationResource()I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    const p1, 0x18000

    .line 1492
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    .line 1493
    iget-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAffectSystemUI:Z

    if-nez p1, :cond_5

    .line 1494
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 p1, p1, 0x8

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1496
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PopupWindow:|"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method protected detachFromAnchor()V
    .locals 3

    .line 2277
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getAnchor()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2279
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    .line 2280
    iget-object v2, p0, Lcom/hozon/widget/PopupWindow;->mOnScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 2281
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 2284
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mAnchorRoot:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_2

    .line 2286
    iget-object v2, p0, Lcom/hozon/widget/PopupWindow;->mOnAnchorRootDetachedListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 2287
    iget-object v2, p0, Lcom/hozon/widget/PopupWindow;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2290
    :cond_2
    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    .line 2291
    iput-object v1, p0, Lcom/hozon/widget/PopupWindow;->mAnchorRoot:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    .line 2292
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsAnchorRootAttached:Z

    return-void
.end method

.method public dismiss()V
    .locals 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 1850
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isTransitioningToDismiss()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1854
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    .line 1855
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    .line 1858
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 1859
    instance-of v3, v2, Landroid/view/ViewGroup;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 1860
    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object v2, v4

    .line 1866
    :goto_0
    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->cancelTransitions()V

    const/4 v3, 0x0

    .line 1868
    iput-boolean v3, p0, Lcom/hozon/widget/PopupWindow;->mIsShowing:Z

    const/4 v3, 0x1

    .line 1869
    iput-boolean v3, p0, Lcom/hozon/widget/PopupWindow;->mIsTransitioningToDismiss:Z

    .line 1876
    iget-object v3, p0, Lcom/hozon/widget/PopupWindow;->mExitTransition:Landroid/transition/Transition;

    if-eqz v3, :cond_4

    .line 1877
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isLaidOut()Z

    move-result v5

    if-eqz v5, :cond_4

    iget-boolean v5, p0, Lcom/hozon/widget/PopupWindow;->mIsAnchorRootAttached:Z

    if-nez v5, :cond_2

    iget-object v5, p0, Lcom/hozon/widget/PopupWindow;->mAnchorRoot:Ljava/lang/ref/WeakReference;

    if-nez v5, :cond_4

    .line 1879
    :cond_2
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager$LayoutParams;

    .line 1880
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v6, v6, 0x10

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v6, v6, 0x8

    .line 1881
    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v7, -0x20001

    and-int/2addr v6, v7

    .line 1882
    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1883
    iget-object v6, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v6, v0, v5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1885
    iget-object v5, p0, Lcom/hozon/widget/PopupWindow;->mAnchorRoot:Ljava/lang/ref/WeakReference;

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 1886
    :cond_3
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getTransitionEpicenter()Landroid/graphics/Rect;

    move-result-object v5

    .line 1891
    new-instance v6, Lcom/hozon/widget/PopupWindow$6;

    invoke-direct {v6, p0, v0, v2, v1}, Lcom/hozon/widget/PopupWindow$6;-><init>(Lcom/hozon/widget/PopupWindow;Lcom/hozon/widget/PopupWindow$PopupDecorView;Landroid/view/ViewGroup;Landroid/view/View;)V

    invoke-virtual {v0, v3, v4, v5, v6}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->startExitTransition(Landroid/transition/Transition;Landroid/view/View;Landroid/graphics/Rect;Landroid/transition/Transition$TransitionListener;)V

    goto :goto_1

    .line 1898
    :cond_4
    invoke-direct {p0, v0, v2, v1}, Lcom/hozon/widget/PopupWindow;->dismissImmediate(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 1902
    :goto_1
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->detachFromAnchor()V

    .line 1904
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnDismissListener:Lcom/hozon/widget/PopupWindow$OnDismissListener;

    if-eqz v0, :cond_5

    .line 1905
    invoke-interface {v0}, Lcom/hozon/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_5
    :goto_2
    return-void
.end method

.method protected final findDropDownPosition(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z
    .locals 26
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "outParams",
            "xOffset",
            "yOffset",
            "width",
            "height",
            "gravity",
            "allowScroll"
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    .line 1576
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v13

    .line 1577
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v14

    .line 1578
    iget-boolean v0, v10, Lcom/hozon/widget/PopupWindow;->mOverlapAnchor:Z

    if-eqz v0, :cond_0

    sub-int v0, p4, v13

    move v15, v0

    goto :goto_0

    :cond_0
    move/from16 v15, p4

    .line 1583
    :goto_0
    iget-object v9, v10, Lcom/hozon/widget/PopupWindow;->mTmpAppLocation:[I

    .line 1584
    invoke-direct/range {p0 .. p1}, Lcom/hozon/widget/PopupWindow;->getAppRootView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 1585
    invoke-virtual {v0, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1587
    iget-object v8, v10, Lcom/hozon/widget/PopupWindow;->mTmpScreenLocation:[I

    .line 1588
    invoke-virtual {v11, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1590
    iget-object v7, v10, Lcom/hozon/widget/PopupWindow;->mTmpDrawingLocation:[I

    const/16 v16, 0x0

    .line 1591
    aget v1, v8, v16

    aget v2, v9, v16

    sub-int/2addr v1, v2

    aput v1, v7, v16

    const/4 v6, 0x1

    .line 1592
    aget v1, v8, v6

    aget v2, v9, v6

    sub-int/2addr v1, v2

    aput v1, v7, v6

    .line 1593
    aget v1, v7, v16

    add-int v1, v1, p3

    iput v1, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1594
    aget v1, v7, v6

    add-int/2addr v1, v13

    add-int/2addr v1, v15

    iput v1, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1596
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 1597
    invoke-virtual {v0, v5}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    const/4 v0, -0x1

    move/from16 v1, p5

    if-ne v1, v0, :cond_1

    .line 1599
    iget v1, v5, Landroid/graphics/Rect;->right:I

    iget v2, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    :cond_1
    move v4, v1

    move/from16 v1, p6

    if-ne v1, v0, :cond_2

    .line 1602
    iget v0, v5, Landroid/graphics/Rect;->bottom:I

    iget v1, v5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v1

    move v3, v0

    goto :goto_1

    :cond_2
    move v3, v1

    .line 1606
    :goto_1
    invoke-direct/range {p0 .. p0}, Lcom/hozon/widget/PopupWindow;->computeGravity()I

    move-result v0

    iput v0, v12, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1607
    iput v4, v12, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1608
    iput v3, v12, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1612
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    move/from16 v1, p7

    invoke-static {v1, v0}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v0

    and-int/lit8 v2, v0, 0x7

    const/4 v1, 0x5

    if-ne v2, v1, :cond_3

    .line 1614
    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int v17, v4, v14

    sub-int v0, v0, v17

    iput v0, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1618
    :cond_3
    aget v17, v7, v6

    aget v18, v8, v6

    iget v0, v5, Landroid/graphics/Rect;->top:I

    move-object/from16 p4, v8

    iget v8, v5, Landroid/graphics/Rect;->bottom:I

    const/16 v19, 0x0

    move/from16 v20, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v21, v2

    move v2, v15

    move/from16 v22, v3

    move/from16 v23, v4

    move v4, v13

    move-object/from16 v24, v5

    move/from16 v5, v17

    move/from16 v6, v18

    move-object/from16 v17, v7

    move/from16 v7, v20

    move-object/from16 v10, p4

    move-object/from16 v18, v9

    move/from16 v9, v19

    invoke-direct/range {v0 .. v9}, Lcom/hozon/widget/PopupWindow;->tryFitVertical(Landroid/view/WindowManager$LayoutParams;IIIIIIIZ)Z

    move-result v19

    .line 1621
    aget v5, v17, v16

    aget v6, v10, v16

    move-object/from16 v9, v24

    iget v7, v9, Landroid/graphics/Rect;->left:I

    iget v8, v9, Landroid/graphics/Rect;->right:I

    const/16 v20, 0x0

    move/from16 v2, p3

    move/from16 v3, v23

    move v4, v14

    move-object/from16 v25, v9

    move/from16 v9, v20

    invoke-direct/range {v0 .. v9}, Lcom/hozon/widget/PopupWindow;->tryFitHorizontal(Landroid/view/WindowManager$LayoutParams;IIIIIIIZ)Z

    move-result v0

    if-eqz v19, :cond_5

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v13, 0x1

    move-object/from16 v10, p0

    goto/16 :goto_3

    .line 1625
    :cond_5
    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getScrollX()I

    move-result v0

    .line 1626
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getScrollY()I

    move-result v1

    .line 1627
    new-instance v2, Landroid/graphics/Rect;

    add-int v4, v0, v23

    add-int v4, v4, p3

    add-int v3, v1, v22

    add-int/2addr v3, v13

    add-int/2addr v3, v15

    invoke-direct {v2, v0, v1, v4, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v9, 0x1

    if-eqz p8, :cond_6

    .line 1628
    invoke-virtual {v11, v2, v9}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1630
    invoke-virtual {v11, v10}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1631
    aget v0, v10, v16

    aget v1, v18, v16

    sub-int/2addr v0, v1

    aput v0, v17, v16

    .line 1632
    aget v0, v10, v9

    aget v1, v18, v9

    sub-int/2addr v0, v1

    aput v0, v17, v9

    .line 1633
    aget v0, v17, v16

    add-int v0, v0, p3

    iput v0, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1634
    aget v1, v17, v9

    add-int/2addr v1, v13

    add-int/2addr v1, v15

    iput v1, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    move/from16 v1, v21

    const/4 v2, 0x5

    if-ne v1, v2, :cond_6

    sub-int v4, v23, v14

    sub-int/2addr v0, v4

    .line 1638
    iput v0, v12, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1643
    :cond_6
    aget v5, v17, v9

    aget v6, v10, v9

    move-object/from16 v11, v25

    iget v7, v11, Landroid/graphics/Rect;->top:I

    iget v8, v11, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v18, v10

    move-object/from16 v10, p0

    iget-boolean v4, v10, Lcom/hozon/widget/PopupWindow;->mClipToScreen:Z

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move v2, v15

    move/from16 v3, v22

    move v15, v4

    move v4, v13

    move v13, v9

    move v9, v15

    invoke-direct/range {v0 .. v9}, Lcom/hozon/widget/PopupWindow;->tryFitVertical(Landroid/view/WindowManager$LayoutParams;IIIIIIIZ)Z

    .line 1644
    aget v5, v17, v16

    aget v6, v18, v16

    iget v7, v11, Landroid/graphics/Rect;->left:I

    iget v8, v11, Landroid/graphics/Rect;->right:I

    iget-boolean v9, v10, Lcom/hozon/widget/PopupWindow;->mClipToScreen:Z

    move/from16 v2, p3

    move/from16 v3, v23

    move v4, v14

    invoke-direct/range {v0 .. v9}, Lcom/hozon/widget/PopupWindow;->tryFitHorizontal(Landroid/view/WindowManager$LayoutParams;IIIIIIIZ)Z

    .line 1648
    :goto_3
    iget v0, v12, Landroid/view/WindowManager$LayoutParams;->y:I

    aget v1, v17, v13

    if-ge v0, v1, :cond_7

    move/from16 v16, v13

    :cond_7
    return v16
.end method

.method protected final getAllowScrollingAnchorParent()Z
    .locals 1

    .line 799
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAllowScrollingAnchorParent:Z

    return v0
.end method

.method protected getAnchor()Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 2326
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getAnimationStyle()I
    .locals 1

    .line 520
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    return v0
.end method

.method public getBackground()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 469
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getContentView()Landroid/view/View;
    .locals 1

    .line 561
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    return-object v0
.end method

.method protected getDecorViewLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 2178
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public getElevation()F
    .locals 1

    .line 500
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mElevation:F

    return v0
.end method

.method public getEnterTransition()Landroid/transition/Transition;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 401
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mEnterTransition:Landroid/transition/Transition;

    return-object v0
.end method

.method public getExitTransition()Landroid/transition/Transition;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 425
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mExitTransition:Landroid/transition/Transition;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 977
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mHeight:I

    return v0
.end method

.method public getInputMethodMode()I
    .locals 1

    .line 645
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mInputMethodMode:I

    return v0
.end method

.method public getMaxAvailableHeight(Landroid/view/View;)I
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anchor"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1765
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/PopupWindow;->getMaxAvailableHeight(Landroid/view/View;I)I

    move-result p1

    return p1
.end method

.method public getMaxAvailableHeight(Landroid/view/View;I)I
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "anchor",
            "yOffset"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1780
    invoke-virtual {p0, p1, p2, v0}, Lcom/hozon/widget/PopupWindow;->getMaxAvailableHeight(Landroid/view/View;IZ)I

    move-result p1

    return p1
.end method

.method public getMaxAvailableHeight(Landroid/view/View;IZ)I
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "yOffset",
            "ignoreBottomDecorations"
        }
    .end annotation

    .line 1800
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1802
    invoke-direct {p0, p1}, Lcom/hozon/widget/PopupWindow;->getAppRootView(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 1803
    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    if-eqz p3, :cond_0

    .line 1809
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    .line 1810
    invoke-virtual {p1, p3}, Landroid/view/View;->getWindowDisplayFrame(Landroid/graphics/Rect;)V

    .line 1811
    iget v1, v0, Landroid/graphics/Rect;->top:I

    iput v1, p3, Landroid/graphics/Rect;->top:I

    .line 1812
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iput v1, p3, Landroid/graphics/Rect;->right:I

    .line 1813
    iget v0, v0, Landroid/graphics/Rect;->left:I

    iput v0, p3, Landroid/graphics/Rect;->left:I

    move-object v0, p3

    .line 1818
    :cond_0
    iget-object p3, p0, Lcom/hozon/widget/PopupWindow;->mTmpDrawingLocation:[I

    .line 1819
    invoke-virtual {p1, p3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1821
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 1824
    iget-boolean v2, p0, Lcom/hozon/widget/PopupWindow;->mOverlapAnchor:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 1825
    aget p1, p3, v3

    sub-int/2addr v1, p1

    goto :goto_0

    .line 1827
    :cond_1
    aget v2, p3, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr v2, p1

    sub-int/2addr v1, v2

    :goto_0
    sub-int/2addr v1, p2

    .line 1829
    aget p1, p3, v3

    iget p3, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, p3

    add-int/2addr p1, p2

    .line 1832
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1833
    iget-object p2, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_2

    .line 1834
    iget-object p3, p0, Lcom/hozon/widget/PopupWindow;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    .line 1835
    iget-object p2, p0, Lcom/hozon/widget/PopupWindow;->mTempRect:Landroid/graphics/Rect;

    iget p3, p2, Landroid/graphics/Rect;->top:I

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p3, p2

    sub-int/2addr p1, p3

    :cond_2
    return p1
.end method

.method protected final getOnDismissListener()Lcom/hozon/widget/PopupWindow$OnDismissListener;
    .locals 1

    .line 1981
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mOnDismissListener:Lcom/hozon/widget/PopupWindow$OnDismissListener;

    return-object v0
.end method

.method public getOverlapAnchor()Z
    .locals 1

    .line 1053
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mOverlapAnchor:Z

    return v0
.end method

.method public getSoftInputMode()I
    .locals 1

    .line 685
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mSoftInputMode:I

    return v0
.end method

.method protected final getTransitionEpicenter()Landroid/graphics/Rect;
    .locals 6

    .line 1921
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 1922
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    if-eqz v0, :cond_3

    if-nez v2, :cond_1

    goto :goto_1

    .line 1927
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getLocationOnScreen()[I

    move-result-object v1

    .line 1928
    iget-object v2, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLocationOnScreen()[I

    move-result-object v2

    .line 1931
    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/4 v5, 0x0

    invoke-direct {v3, v5, v5, v4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1932
    aget v0, v1, v5

    aget v4, v2, v5

    sub-int/2addr v0, v4

    const/4 v4, 0x1

    aget v1, v1, v4

    aget v2, v2, v4

    sub-int/2addr v1, v2

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 1935
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mEpicenterBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_2

    .line 1936
    iget v1, v3, Landroid/graphics/Rect;->left:I

    .line 1937
    iget v2, v3, Landroid/graphics/Rect;->top:I

    .line 1938
    invoke-virtual {v3, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 1939
    invoke-virtual {v3, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    :cond_2
    return-object v3

    :cond_3
    :goto_1
    return-object v1
.end method

.method public getViewEnterAnimator()I
    .locals 1

    .line 1425
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mViewEnterAnimator:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 1009
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mWidth:I

    return v0
.end method

.method public getWindowLayoutType()I
    .locals 1

    .line 924
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    return v0
.end method

.method protected hasContentView()Z
    .locals 1

    .line 2164
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected hasDecorView()Z
    .locals 1

    .line 2171
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAboveAnchor()Z
    .locals 1

    .line 1276
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAboveAnchor:Z

    return v0
.end method

.method public isAttachedInDecor()Z
    .locals 1

    .line 864
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecor:Z

    return v0
.end method

.method public isClippingEnabled()Z
    .locals 1

    .line 754
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mClippingEnabled:Z

    return v0
.end method

.method public isFocusable()Z
    .locals 1

    .line 617
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mFocusable:Z

    return v0
.end method

.method public isLayoutInScreenEnabled()Z
    .locals 1

    .line 840
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInScreen:Z

    return v0
.end method

.method protected final isLayoutInsetDecor()Z
    .locals 1

    .line 903
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInsetDecor:Z

    return v0
.end method

.method public isOutsideTouchable()Z
    .locals 1

    .line 724
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mOutsideTouchable:Z

    return v0
.end method

.method public isShowing()Z
    .locals 1

    .line 1062
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsShowing:Z

    return v0
.end method

.method public isSplitTouchEnabled()Z
    .locals 4

    .line 809
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mSplitTouchEnabled:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 810
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v3, 0xb

    if-lt v0, v3, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 812
    :cond_1
    iget v0, p0, Lcom/hozon/widget/PopupWindow;->mSplitTouchEnabled:I

    if-ne v0, v2, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method public isTouchable()Z
    .locals 1

    .line 695
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mTouchable:Z

    return v0
.end method

.method protected final isTransitioningToDismiss()Z
    .locals 1

    .line 1090
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsTransitioningToDismiss:Z

    return v0
.end method

.method public setAffectSystemUI(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "affect"
        }
    .end annotation

    .line 1504
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAffectSystemUI:Z

    return-void
.end method

.method setAllowScrollingAnchorParent(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 792
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAllowScrollingAnchorParent:Z

    return-void
.end method

.method public setAnimationStyle(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animationStyle"
        }
    .end annotation

    .line 551
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mAnimationStyle:I

    return-void
.end method

.method public setAttachedInDecor(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 879
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecor:Z

    const/4 p1, 0x1

    .line 880
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecorSet:Z

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "background"
        }
    .end annotation

    .line 481
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setClipToScreenEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 782
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mClipToScreen:Z

    return-void
.end method

.method public setClippingEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 772
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mClippingEnabled:Z

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    .line 575
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 579
    :cond_0
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    .line 581
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 582
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    .line 585
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 586
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    .line 593
    :cond_2
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_4

    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAttachedInDecorSet:Z

    if-nez v0, :cond_4

    .line 597
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v0, 0x16

    if-lt p1, v0, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/hozon/widget/PopupWindow;->setAttachedInDecor(Z)V

    :cond_4
    return-void
.end method

.method protected final setDropDown(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isDropDown"
        }
    .end annotation

    .line 1076
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    return-void
.end method

.method public setElevation(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "elevation"
        }
    .end annotation

    .line 511
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mElevation:F

    return-void
.end method

.method public setEnterTransition(Landroid/transition/Transition;)V
    .locals 0
    .param p1    # Landroid/transition/Transition;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enterTransition"
        }
    .end annotation

    .line 389
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mEnterTransition:Landroid/transition/Transition;

    return-void
.end method

.method public setEpicenterBounds(Landroid/graphics/Rect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bounds"
        }
    .end annotation

    .line 444
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mEpicenterBounds:Landroid/graphics/Rect;

    return-void
.end method

.method public setExitTransition(Landroid/transition/Transition;)V
    .locals 0
    .param p1    # Landroid/transition/Transition;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "exitTransition"
        }
    .end annotation

    .line 412
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mExitTransition:Landroid/transition/Transition;

    return-void
.end method

.method public setFocusable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "focusable"
        }
    .end annotation

    .line 636
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mFocusable:Z

    return-void
.end method

.method public setHeight(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 995
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mHeight:I

    return-void
.end method

.method public setIgnoreCheekPress()V
    .locals 1

    const/4 v0, 0x1

    .line 535
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIgnoreCheekPress:Z

    return-void
.end method

.method public setInputMethodMode(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 662
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mInputMethodMode:I

    return-void
.end method

.method public setLayoutInScreenEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 852
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInScreen:Z

    return-void
.end method

.method public setLayoutInsetDecor(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 896
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mLayoutInsetDecor:Z

    return-void
.end method

.method public setOnDismissListener(Lcom/hozon/widget/PopupWindow$OnDismissListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onDismissListener"
        }
    .end annotation

    .line 1974
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mOnDismissListener:Lcom/hozon/widget/PopupWindow$OnDismissListener;

    return-void
.end method

.method public setOutsideTouchable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchable"
        }
    .end annotation

    .line 744
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mOutsideTouchable:Z

    return-void
.end method

.method public setOverlapAnchor(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "overlapAnchor"
        }
    .end annotation

    .line 1042
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mOverlapAnchor:Z

    return-void
.end method

.method protected final setShowing(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isShowing"
        }
    .end annotation

    .line 1069
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mIsShowing:Z

    return-void
.end method

.method public setSoftInputMode(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 675
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mSoftInputMode:I

    return-void
.end method

.method public setSplitTouchEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 829
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mSplitTouchEnabled:I

    return-void
.end method

.method public setTouchInterceptor(Landroid/view/View$OnTouchListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "l"
        }
    .end annotation

    .line 607
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow;->mTouchInterceptor:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setTouchModal(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchModal"
        }
    .end annotation

    xor-int/lit8 p1, p1, 0x1

    .line 934
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mNotTouchModal:Z

    return-void
.end method

.method public setTouchable(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "touchable"
        }
    .end annotation

    .line 713
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mTouchable:Z

    return-void
.end method

.method protected final setTransitioningToDismiss(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "transitioningToDismiss"
        }
    .end annotation

    .line 1083
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mIsTransitioningToDismiss:Z

    return-void
.end method

.method public setViewEnterAnimator(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "viewEnterAnimator"
        }
    .end annotation

    .line 1421
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mViewEnterAnimator:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 1027
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mWidth:I

    return-void
.end method

.method public setWindowLayoutMode(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthSpec",
            "heightSpec"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 962
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mWidthMode:I

    .line 963
    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mHeightMode:I

    return-void
.end method

.method public setWindowLayoutType(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutType"
        }
    .end annotation

    .line 915
    iput p1, p0, Lcom/hozon/widget/PopupWindow;->mWindowLayoutType:I

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "anchor"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1142
    invoke-virtual {p0, p1, v0, v0}, Lcom/hozon/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff",
            "yoff"
        }
    .end annotation

    const v0, 0x800033

    .line 1162
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/hozon/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;III)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff",
            "yoff",
            "gravity"
        }
    .end annotation

    .line 1185
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->hasContentView()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 1189
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-static {v0}, Landroid/transition/TransitionManager;->endTransitions(Landroid/view/ViewGroup;)V

    .line 1191
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/hozon/widget/PopupWindow;->attachToAnchor(Landroid/view/View;III)V

    const/4 v0, 0x1

    .line 1193
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsShowing:Z

    .line 1194
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    .line 1196
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/hozon/widget/PopupWindow;->createPopupLayoutParams(Landroid/os/IBinder;Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1197
    invoke-direct {p0, v0}, Lcom/hozon/widget/PopupWindow;->preparePopup(Landroid/view/WindowManager$LayoutParams;)V

    .line 1199
    iget v6, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v7, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-boolean v9, p0, Lcom/hozon/widget/PopupWindow;->mAllowScrollingAnchorParent:Z

    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    move v4, p2

    move v5, p3

    move v8, p4

    invoke-virtual/range {v1 .. v9}, Lcom/hozon/widget/PopupWindow;->findDropDownPosition(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;IIIIIZ)Z

    move-result p2

    .line 1200
    invoke-virtual {p0, p2}, Lcom/hozon/widget/PopupWindow;->updateAboveAnchor(Z)V

    if-eqz p1, :cond_1

    .line 1202
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getAccessibilityViewId()I

    move-result p2

    int-to-long p2, p2

    goto :goto_0

    :catch_0
    move-exception p2

    goto :goto_1

    :cond_1
    const-wide/16 p2, -0x1

    :goto_0
    iput-wide p2, v0, Landroid/view/WindowManager$LayoutParams;->accessibilityIdOfAnchor:J
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 1204
    :goto_1
    invoke-virtual {p2}, Ljava/lang/NoSuchFieldError;->printStackTrace()V

    .line 1206
    :goto_2
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/hozon/widget/PopupWindow;->invokePopup(Landroid/view/WindowManager$LayoutParams;F)V

    :cond_2
    :goto_3
    return-void
.end method

.method public showAtLocation(IIIZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "xoff",
            "yoff",
            "gravity",
            "isAbove"
        }
    .end annotation

    .line 1210
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->hasContentView()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1213
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-static {v0}, Landroid/transition/TransitionManager;->endTransitions(Landroid/view/ViewGroup;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1215
    invoke-virtual {p0, v0, v1, v1, p3}, Lcom/hozon/widget/PopupWindow;->attachToAnchor(Landroid/view/View;III)V

    const/4 p3, 0x1

    .line 1217
    iput-boolean p3, p0, Lcom/hozon/widget/PopupWindow;->mIsShowing:Z

    .line 1218
    iput-boolean p3, p0, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    .line 1220
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object p3

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Lcom/hozon/widget/PopupWindow;->createPopupLayoutParams(Landroid/os/IBinder;Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p3

    .line 1221
    invoke-direct {p0, p3}, Lcom/hozon/widget/PopupWindow;->preparePopup(Landroid/view/WindowManager$LayoutParams;)V

    .line 1222
    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-eqz p4, :cond_1

    .line 1224
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    sub-int p1, p2, p1

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_0

    .line 1226
    :cond_1
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p1, p2

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    :goto_0
    const/16 p1, 0x7e2

    .line 1228
    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 1229
    iget-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAffectSystemUI:Z

    if-nez p1, :cond_2

    .line 1230
    iget p1, p3, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1233
    :cond_2
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeGravity()I

    move-result p1

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1234
    invoke-virtual {p0, p4}, Lcom/hozon/widget/PopupWindow;->updateAboveAnchor(Z)V

    const-wide/16 v0, -0x1

    .line 1235
    iput-wide v0, p3, Landroid/view/WindowManager$LayoutParams;->accessibilityIdOfAnchor:J

    int-to-float p1, p2

    .line 1237
    invoke-direct {p0, p3, p1}, Lcom/hozon/widget/PopupWindow;->invokePopup(Landroid/view/WindowManager$LayoutParams;F)V

    :cond_3
    :goto_1
    return-void
.end method

.method public showAtLocation(Landroid/view/View;III)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parent",
            "gravity",
            "x",
            "y"
        }
    .end annotation

    .line 1108
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozon/widget/PopupWindow;->mParentRootView:Ljava/lang/ref/WeakReference;

    .line 1109
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mContentView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1112
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-static {v0}, Landroid/transition/TransitionManager;->endTransitions(Landroid/view/ViewGroup;)V

    .line 1114
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->detachFromAnchor()V

    const/4 v0, 0x1

    .line 1116
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsShowing:Z

    const/4 v0, 0x0

    .line 1117
    iput-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mIsDropdown:Z

    .line 1118
    iput p2, p0, Lcom/hozon/widget/PopupWindow;->mGravity:I

    .line 1120
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Lcom/hozon/widget/PopupWindow;->createPopupLayoutParams(Landroid/os/IBinder;Landroid/view/View;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 1121
    invoke-direct {p0, p2}, Lcom/hozon/widget/PopupWindow;->preparePopup(Landroid/view/WindowManager$LayoutParams;)V

    .line 1123
    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1124
    iput p4, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1126
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/hozon/widget/PopupWindow;->invokePopup(Landroid/view/WindowManager$LayoutParams;F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public update()V
    .locals 5

    .line 1999
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->hasContentView()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 2003
    :cond_0
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getDecorViewLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x0

    .line 2007
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeAnimationResource()I

    move-result v2

    .line 2008
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    const/4 v4, 0x1

    if-eq v2, v3, :cond_1

    .line 2009
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    move v1, v4

    .line 2013
    :cond_1
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-direct {p0, v2}, Lcom/hozon/widget/PopupWindow;->computeFlags(I)I

    move-result v2

    .line 2014
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    if-eq v2, v3, :cond_2

    .line 2015
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    move v1, v4

    .line 2019
    :cond_2
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeGravity()I

    move-result v2

    .line 2020
    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-eq v2, v3, :cond_3

    .line 2021
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_0

    :cond_3
    move v4, v1

    :goto_0
    if-eqz v4, :cond_5

    .line 2026
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0, v1, v0}, Lcom/hozon/widget/PopupWindow;->update(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public update(II)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 2048
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getDecorViewLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 2049
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v6, 0x0

    move-object v1, p0

    move v4, p1

    move v5, p2

    invoke-virtual/range {v1 .. v6}, Lcom/hozon/widget/PopupWindow;->update(IIIIZ)V

    return-void
.end method

.method public update(IIII)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "width",
            "height"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 2065
    invoke-virtual/range {v0 .. v5}, Lcom/hozon/widget/PopupWindow;->update(IIIIZ)V

    return-void
.end method

.method public update(IIIIZ)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "width",
            "height",
            "force"
        }
    .end annotation

    if-ltz p3, :cond_0

    .line 2085
    iput p3, p0, Lcom/hozon/widget/PopupWindow;->mLastWidth:I

    .line 2086
    invoke-virtual {p0, p3}, Lcom/hozon/widget/PopupWindow;->setWidth(I)V

    :cond_0
    if-ltz p4, :cond_1

    .line 2090
    iput p4, p0, Lcom/hozon/widget/PopupWindow;->mLastHeight:I

    .line 2091
    invoke-virtual {p0, p4}, Lcom/hozon/widget/PopupWindow;->setHeight(I)V

    .line 2094
    :cond_1
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->hasContentView()Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    .line 2098
    :cond_2
    invoke-virtual {p0}, Lcom/hozon/widget/PopupWindow;->getDecorViewLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 2102
    iget v1, p0, Lcom/hozon/widget/PopupWindow;->mWidthMode:I

    if-gez v1, :cond_3

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/hozon/widget/PopupWindow;->mLastWidth:I

    :goto_0
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq p3, v2, :cond_4

    .line 2103
    iget p3, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    if-eq p3, v1, :cond_4

    .line 2104
    iput v1, p0, Lcom/hozon/widget/PopupWindow;->mLastWidth:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    move p5, v3

    .line 2108
    :cond_4
    iget p3, p0, Lcom/hozon/widget/PopupWindow;->mHeightMode:I

    if-gez p3, :cond_5

    goto :goto_1

    :cond_5
    iget p3, p0, Lcom/hozon/widget/PopupWindow;->mLastHeight:I

    :goto_1
    if-eq p4, v2, :cond_6

    .line 2109
    iget p4, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq p4, p3, :cond_6

    .line 2110
    iput p3, p0, Lcom/hozon/widget/PopupWindow;->mLastHeight:I

    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    move p5, v3

    .line 2114
    :cond_6
    iget p3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    if-eq p3, p1, :cond_7

    .line 2115
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    move p5, v3

    .line 2119
    :cond_7
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    if-eq p1, p2, :cond_8

    .line 2120
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    move p5, v3

    .line 2124
    :cond_8
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeAnimationResource()I

    move-result p1

    .line 2125
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    if-eq p1, p2, :cond_9

    .line 2126
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    move p5, v3

    .line 2130
    :cond_9
    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-direct {p0, p1}, Lcom/hozon/widget/PopupWindow;->computeFlags(I)I

    move-result p1

    .line 2131
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    if-eq p1, p2, :cond_a

    .line 2132
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    move p5, v3

    .line 2136
    :cond_a
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->computeGravity()I

    move-result p1

    .line 2137
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-eq p1, p2, :cond_b

    .line 2138
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    move p5, v3

    :cond_b
    const/4 p1, 0x0

    .line 2145
    iget-object p2, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_c

    .line 2146
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mAnchor:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 2147
    invoke-virtual {p1}, Landroid/view/View;->getAccessibilityViewId()I

    move-result v2

    :cond_c
    int-to-long p2, v2

    .line 2150
    iget-wide v1, v0, Landroid/view/WindowManager$LayoutParams;->accessibilityIdOfAnchor:J

    cmp-long p4, p2, v1

    if-eqz p4, :cond_d

    .line 2151
    iput-wide p2, v0, Landroid/view/WindowManager$LayoutParams;->accessibilityIdOfAnchor:J

    goto :goto_2

    :cond_d
    move v3, p5

    :goto_2
    if-eqz v3, :cond_e

    .line 2156
    invoke-virtual {p0, p1, v0}, Lcom/hozon/widget/PopupWindow;->update(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    :cond_e
    :goto_3
    return-void
.end method

.method public update(Landroid/view/View;II)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "width",
            "height"
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v5, p2

    move v6, p3

    .line 2192
    invoke-direct/range {v0 .. v6}, Lcom/hozon/widget/PopupWindow;->update(Landroid/view/View;ZIIII)V

    return-void
.end method

.method public update(Landroid/view/View;IIII)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "anchor",
            "xoff",
            "yoff",
            "width",
            "height"
        }
    .end annotation

    const/4 v2, 0x1

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 2212
    invoke-direct/range {v0 .. v6}, Lcom/hozon/widget/PopupWindow;->update(Landroid/view/View;ZIIII)V

    return-void
.end method

.method protected update(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "anchor",
            "params"
        }
    .end annotation

    .line 2034
    invoke-direct {p0}, Lcom/hozon/widget/PopupWindow;->setLayoutDirectionFromAnchor()V

    .line 2035
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mDecorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-interface {p1, v0, p2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected final updateAboveAnchor(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aboveAnchor"
        }
    .end annotation

    .line 1244
    iget-boolean v0, p0, Lcom/hozon/widget/PopupWindow;->mAboveAnchor:Z

    if-eq p1, v0, :cond_2

    .line 1245
    iput-boolean p1, p0, Lcom/hozon/widget/PopupWindow;->mAboveAnchor:Z

    .line 1247
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozon/widget/PopupWindow;->mBackgroundView:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 1251
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow;->mAboveAnchorBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 1253
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1255
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow;->mBelowAnchorBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1258
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->refreshDrawableState()V

    :cond_2
    :goto_0
    return-void
.end method
