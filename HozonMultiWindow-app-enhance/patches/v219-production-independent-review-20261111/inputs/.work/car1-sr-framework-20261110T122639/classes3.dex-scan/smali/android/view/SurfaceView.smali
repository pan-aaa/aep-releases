.class public Landroid/view/SurfaceView;
.super Landroid/view/View;
.source "SurfaceView.java"

# interfaces
.implements Landroid/view/ViewRootImpl$SurfaceChangedCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    }
.end annotation


# static fields
.field private static final greylist-max-o DEBUG:Z = false

.field private static final blacklist DEBUG_POSITION:Z = false

.field private static final greylist-max-o TAG:Ljava/lang/String; = "SurfaceView"


# instance fields
.field private greylist-max-o mAttachedToWindow:Z

.field blacklist mBackgroundColor:I

.field blacklist mBackgroundControl:Landroid/view/SurfaceControl;

.field final greylist mCallbacks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/SurfaceHolder$Callback;",
            ">;"
        }
    .end annotation
.end field

.field blacklist mClipSurfaceToBounds:Z

.field blacklist mCornerRadius:F

.field greylist-max-o mDeferredDestroySurfaceControl:Landroid/view/SurfaceControl;

.field private blacklist mDisableBackgroundLayer:Z

.field greylist-max-o mDrawFinished:Z

.field private final greylist mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field greylist-max-p mDrawingStopped:Z

.field greylist mFormat:I

.field private greylist-max-o mGlobalListenersAdded:Z

.field greylist mHaveFrame:Z

.field blacklist mHonzonCornerRadius:F

.field greylist-max-p mIsCreating:Z

.field greylist-max-p mLastLockTime:J

.field greylist-max-o mLastSurfaceHeight:I

.field greylist-max-o mLastSurfaceWidth:I

.field greylist-max-o mLastWindowVisibility:Z

.field final greylist-max-o mLocation:[I

.field private final blacklist mMatrixValues:[F

.field private blacklist mParentSurfaceGenerationId:I

.field private greylist-max-o mPendingReportDraws:I

.field private blacklist mPositionListener:Landroid/graphics/RenderNode$PositionUpdateListener;

.field private greylist-max-o mRTLastReportedPosition:Landroid/graphics/Rect;

.field private blacklist mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

.field greylist mRequestedFormat:I

.field greylist-max-p mRequestedHeight:I

.field greylist-max-o mRequestedVisible:Z

.field greylist-max-p mRequestedWidth:I

.field blacklist mRoundedViewportPaint:Landroid/graphics/Paint;

.field private volatile greylist-max-o mRtHandlingPositionUpdates:Z

.field private volatile blacklist mRtReleaseSurfaces:Z

.field private greylist-max-o mRtTransaction:Landroid/view/SurfaceControl$Transaction;

.field private final blacklist mScreenMatrixForEmbeddedHierarchy:Landroid/graphics/Matrix;

.field final greylist-max-o mScreenRect:Landroid/graphics/Rect;

.field private final greylist-max-o mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

.field greylist-max-o mSubLayer:I

.field final greylist mSurface:Landroid/view/Surface;

.field blacklist mSurfaceAlpha:F

.field blacklist mSurfaceControl:Landroid/view/SurfaceControl;

.field final blacklist mSurfaceControlLock:Ljava/lang/Object;

.field greylist-max-o mSurfaceCreated:Z

.field private greylist-max-o mSurfaceFlags:I

.field final greylist-max-p mSurfaceFrame:Landroid/graphics/Rect;

.field greylist-max-o mSurfaceHeight:I

.field private final greylist mSurfaceHolder:Landroid/view/SurfaceHolder;

.field final greylist mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

.field blacklist mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

.field private final greylist-max-o mSurfaceSession:Landroid/view/SurfaceSession;

.field greylist-max-o mSurfaceWidth:I

.field private final blacklist mTmpMatrix:Landroid/graphics/Matrix;

.field final greylist-max-o mTmpRect:Landroid/graphics/Rect;

.field private blacklist mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

.field blacklist mUseAlpha:Z

.field greylist-max-o mViewVisibility:Z

.field greylist-max-o mVisible:Z

.field greylist-max-o mWindowSpaceLeft:I

.field greylist-max-o mWindowSpaceTop:I

.field greylist-max-o mWindowStopped:Z

.field greylist-max-o mWindowVisibility:Z


# direct methods
.method public constructor whitelist test-api <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 237
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 238
    return-void
.end method

.method public constructor whitelist test-api <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 241
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 242
    return-void
.end method

.method public constructor whitelist test-api <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 245
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 246
    return-void
.end method

.method public constructor whitelist test-api <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I
    .param p4, "defStyleRes"    # I

    .line 249
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIZ)V

    .line 250
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/util/AttributeSet;IIZ)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I
    .param p4, "defStyleRes"    # I
    .param p5, "disableBackgroundLayer"    # Z

    .line 255
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    .line 115
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Landroid/view/SurfaceView;->mLocation:[I

    .line 117
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 119
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0}, Landroid/view/Surface;-><init>()V

    iput-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mDrawingStopped:Z

    .line 126
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    .line 128
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 129
    new-instance v2, Landroid/view/SurfaceSession;

    invoke-direct {v2}, Landroid/view/SurfaceSession;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    .line 136
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mDisableBackgroundLayer:Z

    .line 154
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    .line 155
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    .line 159
    const/4 v2, -0x2

    iput v2, p0, Landroid/view/SurfaceView;->mSubLayer:I

    .line 161
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 163
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mRtHandlingPositionUpdates:Z

    .line 164
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mRtReleaseSurfaces:Z

    .line 166
    new-instance v2, Landroid/view/-$$Lambda$PYGleuqIeCxjTD1pJqqx1opFv1g;

    invoke-direct {v2, p0}, Landroid/view/-$$Lambda$PYGleuqIeCxjTD1pJqqx1opFv1g;-><init>(Landroid/view/SurfaceView;)V

    iput-object v2, p0, Landroid/view/SurfaceView;->mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 169
    new-instance v2, Landroid/view/-$$Lambda$SurfaceView$w68OV7dB_zKVNsA-r0IrAUtyWas;

    invoke-direct {v2, p0}, Landroid/view/-$$Lambda$SurfaceView$w68OV7dB_zKVNsA-r0IrAUtyWas;-><init>(Landroid/view/SurfaceView;)V

    iput-object v2, p0, Landroid/view/SurfaceView;->mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 177
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 178
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    .line 179
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mLastWindowVisibility:Z

    .line 180
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    .line 181
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    .line 183
    const/4 v2, -0x1

    iput v2, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    .line 185
    iput v2, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    .line 190
    const/4 v3, 0x4

    iput v3, p0, Landroid/view/SurfaceView;->mRequestedFormat:I

    .line 193
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mUseAlpha:Z

    .line 194
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Landroid/view/SurfaceView;->mSurfaceAlpha:F

    .line 196
    const/high16 v4, -0x1000000

    iput v4, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    .line 198
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    .line 200
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    .line 201
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Landroid/view/SurfaceView;->mLastLockTime:J

    .line 204
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mVisible:Z

    .line 205
    iput v2, p0, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    .line 206
    iput v2, p0, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    .line 207
    iput v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    .line 208
    iput v2, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    .line 211
    iput v2, p0, Landroid/view/SurfaceView;->mFormat:I

    .line 213
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    .line 215
    iput v2, p0, Landroid/view/SurfaceView;->mLastSurfaceWidth:I

    iput v2, p0, Landroid/view/SurfaceView;->mLastSurfaceHeight:I

    .line 220
    iput v3, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 224
    new-instance v1, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v1}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iput-object v1, p0, Landroid/view/SurfaceView;->mRtTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 225
    new-instance v1, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v1}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iput-object v1, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 230
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Landroid/view/SurfaceView;->mScreenMatrixForEmbeddedHierarchy:Landroid/graphics/Matrix;

    .line 231
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    .line 232
    const/16 v1, 0x9

    new-array v1, v1, [F

    iput-object v1, p0, Landroid/view/SurfaceView;->mMatrixValues:[F

    .line 1297
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Landroid/view/SurfaceView;->mRTLastReportedPosition:Landroid/graphics/Rect;

    .line 1299
    new-instance v1, Landroid/view/SurfaceView$1;

    invoke-direct {v1, p0}, Landroid/view/SurfaceView$1;-><init>(Landroid/view/SurfaceView;)V

    iput-object v1, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/graphics/RenderNode$PositionUpdateListener;

    .line 1440
    new-instance v1, Landroid/view/SurfaceView$2;

    invoke-direct {v1, p0}, Landroid/view/SurfaceView$2;-><init>(Landroid/view/SurfaceView;)V

    iput-object v1, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    .line 256
    iget-object v1, p0, Landroid/view/SurfaceView;->mRenderNode:Landroid/graphics/RenderNode;

    iget-object v2, p0, Landroid/view/SurfaceView;->mPositionListener:Landroid/graphics/RenderNode$PositionUpdateListener;

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->addPositionUpdateListener(Landroid/graphics/RenderNode$PositionUpdateListener;)V

    .line 258
    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->setWillNotDraw(Z)V

    .line 259
    iput-boolean p5, p0, Landroid/view/SurfaceView;->mDisableBackgroundLayer:Z

    .line 260
    return-void
.end method

.method static synthetic blacklist access$002(Landroid/view/SurfaceView;Z)Z
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;
    .param p1, "x1"    # Z

    .line 107
    iput-boolean p1, p0, Landroid/view/SurfaceView;->mRtHandlingPositionUpdates:Z

    return p1
.end method

.method static synthetic blacklist access$100(Landroid/view/SurfaceView;)Landroid/graphics/Rect;
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;

    .line 107
    iget-object v0, p0, Landroid/view/SurfaceView;->mRTLastReportedPosition:Landroid/graphics/Rect;

    return-object v0
.end method

.method static synthetic blacklist access$200(Landroid/view/SurfaceView;Landroid/graphics/Rect;J)V
    .registers 4
    .param p0, "x0"    # Landroid/view/SurfaceView;
    .param p1, "x1"    # Landroid/graphics/Rect;
    .param p2, "x2"    # J

    .line 107
    invoke-direct {p0, p1, p2, p3}, Landroid/view/SurfaceView;->setParentSpaceRectangle(Landroid/graphics/Rect;J)V

    return-void
.end method

.method static synthetic blacklist access$300(Landroid/view/SurfaceView;)Landroid/view/SurfaceControl$Transaction;
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;

    .line 107
    iget-object v0, p0, Landroid/view/SurfaceView;->mRtTransaction:Landroid/view/SurfaceControl$Transaction;

    return-object v0
.end method

.method static synthetic blacklist access$400(Landroid/view/SurfaceView;)Z
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;

    .line 107
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mRtReleaseSurfaces:Z

    return v0
.end method

.method static synthetic blacklist access$402(Landroid/view/SurfaceView;Z)Z
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;
    .param p1, "x1"    # Z

    .line 107
    iput-boolean p1, p0, Landroid/view/SurfaceView;->mRtReleaseSurfaces:Z

    return p1
.end method

.method static synthetic blacklist access$500(Landroid/view/SurfaceView;Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;
    .param p1, "x1"    # Ljava/lang/Runnable;

    .line 107
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic blacklist access$600(Landroid/view/SurfaceView;)Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;

    .line 107
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    return-object v0
.end method

.method static synthetic blacklist access$602(Landroid/view/SurfaceView;Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;)Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    .registers 2
    .param p0, "x0"    # Landroid/view/SurfaceView;
    .param p1, "x1"    # Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    .line 107
    iput-object p1, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    return-object p1
.end method

.method private blacklist applySurfaceTransforms(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;J)V
    .registers 15
    .param p1, "surface"    # Landroid/view/SurfaceControl;
    .param p2, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p3, "position"    # Landroid/graphics/Rect;
    .param p4, "frameNumber"    # J

    .line 1255
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1256
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    const-wide/16 v1, 0x0

    cmp-long v1, p4, v1

    if-lez v1, :cond_19

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->isDrawingToBLASTTransaction()Z

    move-result v1

    if-nez v1, :cond_19

    .line 1257
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getRenderSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    invoke-virtual {p2, p1, v1, p4, p5}, Landroid/view/SurfaceControl$Transaction;->deferTransactionUntil(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;J)Landroid/view/SurfaceControl$Transaction;

    .line 1261
    :cond_19
    iget v5, p3, Landroid/graphics/Rect;->left:I

    iget v6, p3, Landroid/graphics/Rect;->top:I

    .line 1264
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v2, v2

    div-float v7, v1, v2

    .line 1265
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v2, v2

    div-float v8, v1, v2

    .line 1261
    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    invoke-virtual/range {v2 .. v8}, Landroid/view/SurfaceView;->onSetSurfacePositionAndScaleRT(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V

    .line 1267
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    if-eqz v1, :cond_3e

    .line 1268
    invoke-virtual {p2, p1}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1270
    :cond_3e
    return-void
.end method

.method private blacklist clearSurfaceViewPort(Landroid/graphics/Canvas;)V
    .registers 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 658
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_39

    .line 659
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 660
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_1b

    .line 661
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget-object v1, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    .line 663
    :cond_1b
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v0

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v0

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v0

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v0

    iget v7, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    iget-object v8, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    move-object v1, p1

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_3f

    .line 666
    :cond_39
    const/4 v0, 0x0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 668
    :goto_3f
    return-void
.end method

.method private blacklist getFixedAlpha()F
    .registers 3

    .line 364
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getAlpha()F

    move-result v0

    .line 365
    .local v0, "alpha":F
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mUseAlpha:Z

    if-eqz v1, :cond_13

    iget v1, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-gtz v1, :cond_11

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_13

    :cond_11
    move v1, v0

    goto :goto_15

    :cond_13
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_15
    return v1
.end method

.method private blacklist getRemoteAccessibilityEmbeddedConnection()Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    .registers 2

    .line 1796
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    return-object v0
.end method

.method private greylist-max-o getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;
    .registers 4

    .line 1392
    iget-object v0, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 1393
    :try_start_3
    iget-object v1, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/view/SurfaceHolder$Callback;

    .line 1394
    .local v1, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    iget-object v2, p0, Landroid/view/SurfaceView;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1395
    monitor-exit v0

    .line 1396
    return-object v1

    .line 1395
    .end local v1    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private blacklist initEmbeddedHierarchyForAccessibility(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    .registers 7
    .param p1, "p"    # Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 1754
    invoke-virtual {p1}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getAccessibilityEmbeddedConnection()Landroid/view/accessibility/IAccessibilityEmbeddedConnection;

    move-result-object v0

    .line 1755
    .local v0, "connection":Landroid/view/accessibility/IAccessibilityEmbeddedConnection;
    nop

    .line 1756
    invoke-direct {p0}, Landroid/view/SurfaceView;->getRemoteAccessibilityEmbeddedConnection()Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    move-result-object v1

    .line 1759
    .local v1, "wrapper":Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;->getConnection()Landroid/view/accessibility/IAccessibilityEmbeddedConnection;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1760
    return-void

    .line 1764
    :cond_16
    const/4 v2, 0x0

    invoke-direct {p0, v2, v2}, Landroid/view/SurfaceView;->setRemoteAccessibilityEmbeddedConnection(Landroid/view/accessibility/IAccessibilityEmbeddedConnection;Landroid/os/IBinder;)V

    .line 1767
    nop

    .line 1768
    :try_start_1b
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v2

    iget-object v2, v2, Landroid/view/ViewRootImpl;->mLeashToken:Landroid/os/IBinder;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getAccessibilityViewId()I

    move-result v3

    .line 1767
    invoke-interface {v0, v2, v3}, Landroid/view/accessibility/IAccessibilityEmbeddedConnection;->associateEmbeddedHierarchy(Landroid/os/IBinder;I)Landroid/os/IBinder;

    move-result-object v2

    .line 1769
    .local v2, "leashToken":Landroid/os/IBinder;
    invoke-direct {p0, v0, v2}, Landroid/view/SurfaceView;->setRemoteAccessibilityEmbeddedConnection(Landroid/view/accessibility/IAccessibilityEmbeddedConnection;Landroid/os/IBinder;)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_2c} :catch_2d

    .line 1772
    .end local v2    # "leashToken":Landroid/os/IBinder;
    goto :goto_44

    .line 1770
    :catch_2d
    move-exception v2

    .line 1771
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error while associateEmbeddedHierarchy "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SurfaceView"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1773
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_44
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateScreenMatrixForEmbeddedHierarchy()V

    .line 1774
    return-void
.end method

.method private greylist-max-o isAboveParent()Z
    .registers 2

    .line 1421
    iget v0, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public static synthetic blacklist lambda$SyyzxOgxKwZMRgiiTGcRYbOU5JY(Landroid/view/SurfaceView;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/SurfaceView;->onDrawFinished()V

    return-void
.end method

.method public static synthetic blacklist lambda$TWz4D2u33ZlAmRtgKzbqqDue3iM(Landroid/view/SurfaceView;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/SurfaceView;->performDrawFinished()V

    return-void
.end method

.method private blacklist notifySurfaceDestroyed()V
    .registers 6

    .line 1826
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1829
    invoke-direct {p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v0

    .line 1830
    .local v0, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1a

    aget-object v3, v0, v2

    .line 1831
    .local v3, "c":Landroid/view/SurfaceHolder$Callback;
    iget-object v4, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v3, v4}, Landroid/view/SurfaceHolder$Callback;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 1830
    .end local v3    # "c":Landroid/view/SurfaceHolder$Callback;
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 1844
    :cond_1a
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1845
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->forceScopedDisconnect()V

    .line 1848
    .end local v0    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    :cond_27
    return-void
.end method

.method private greylist-max-o onDrawFinished()V
    .registers 2

    .line 1205
    new-instance v0, Landroid/view/-$$Lambda$SurfaceView$TWz4D2u33ZlAmRtgKzbqqDue3iM;

    invoke-direct {v0, p0}, Landroid/view/-$$Lambda$SurfaceView$TWz4D2u33ZlAmRtgKzbqqDue3iM;-><init>(Landroid/view/SurfaceView;)V

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1206
    return-void
.end method

.method private greylist-max-o performDrawFinished()V
    .registers 4

    .line 475
    iget-object v0, p0, Landroid/view/SurfaceView;->mDeferredDestroySurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_1a

    .line 476
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    monitor-enter v0

    .line 477
    :try_start_7
    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v2, p0, Landroid/view/SurfaceView;->mDeferredDestroySurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v2}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 478
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/view/SurfaceView;->mDeferredDestroySurfaceControl:Landroid/view/SurfaceControl;

    .line 479
    monitor-exit v0

    goto :goto_1a

    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw v1

    .line 482
    :cond_1a
    :goto_1a
    iget v0, p0, Landroid/view/SurfaceView;->mPendingReportDraws:I

    if-lez v0, :cond_31

    .line 483
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    .line 484
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    if-eqz v0, :cond_4b

    .line 485
    iget-object v0, p0, Landroid/view/SurfaceView;->mParent:Landroid/view/ViewParent;

    invoke-interface {v0, p0}, Landroid/view/ViewParent;->requestTransparentRegion(Landroid/view/View;)V

    .line 486
    invoke-virtual {p0}, Landroid/view/SurfaceView;->notifyDrawFinished()V

    .line 487
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    goto :goto_4b

    .line 490
    :cond_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "finished drawing but no pending report draw (extra call to draw completion runnable?)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SurfaceView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    :cond_4b
    :goto_4b
    return-void
.end method

.method private blacklist releaseSurfaces()V
    .registers 5

    .line 873
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceAlpha:F

    .line 875
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    monitor-enter v0

    .line 876
    :try_start_7
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 878
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mRtHandlingPositionUpdates:Z

    if-eqz v1, :cond_15

    .line 879
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/view/SurfaceView;->mRtReleaseSurfaces:Z

    .line 880
    monitor-exit v0

    return-void

    .line 883
    :cond_15
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    const/4 v2, 0x0

    if-eqz v1, :cond_23

    .line 884
    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 885
    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 887
    :cond_23
    iget-object v1, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-eqz v1, :cond_30

    .line 888
    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v3, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v3}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 889
    iput-object v2, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    .line 891
    :cond_30
    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 892
    monitor-exit v0

    .line 893
    return-void

    .line 892
    :catchall_37
    move-exception v1

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_7 .. :try_end_39} :catchall_37

    throw v1
.end method

.method private blacklist reparentSurfacePackage(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    .registers 5
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "p"    # Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 1721
    invoke-direct {p0, p2}, Landroid/view/SurfaceView;->initEmbeddedHierarchyForAccessibility(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 1722
    invoke-virtual {p2}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    .line 1723
    .local v0, "sc":Landroid/view/SurfaceControl;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0, v1}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1724
    return-void
.end method

.method private greylist-max-o runOnUiThread(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .line 1400
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    .line 1401
    .local v0, "handler":Landroid/os/Handler;
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_14

    .line 1402
    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_17

    .line 1404
    :cond_14
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1406
    :goto_17
    return-void
.end method

.method private greylist-max-o setParentSpaceRectangle(Landroid/graphics/Rect;J)V
    .registers 13
    .param p1, "position"    # Landroid/graphics/Rect;
    .param p2, "frameNumber"    # J

    .line 1282
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1283
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->isDrawingToBLASTTransaction()Z

    move-result v1

    .line 1284
    .local v1, "useBLAST":Z
    if-eqz v1, :cond_f

    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getBLASTSyncTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    goto :goto_11

    .line 1285
    :cond_f
    iget-object v2, p0, Landroid/view/SurfaceView;->mRtTransaction:Landroid/view/SurfaceControl$Transaction;

    :goto_11
    nop

    .line 1287
    .local v2, "t":Landroid/view/SurfaceControl$Transaction;
    iget-object v4, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    move-object v3, p0

    move-object v5, v2

    move-object v6, p1

    move-wide v7, p2

    invoke-direct/range {v3 .. v8}, Landroid/view/SurfaceView;->applySurfaceTransforms(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;J)V

    .line 1289
    iget-object v3, v0, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    invoke-virtual {p0, v2, v3, p2, p3}, Landroid/view/SurfaceView;->applyChildSurfaceTransaction_renderWorker(Landroid/view/SurfaceControl$Transaction;Landroid/view/Surface;J)V

    .line 1292
    if-nez v1, :cond_25

    .line 1293
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1295
    :cond_25
    return-void
.end method

.method private blacklist setRemoteAccessibilityEmbeddedConnection(Landroid/view/accessibility/IAccessibilityEmbeddedConnection;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "connection"    # Landroid/view/accessibility/IAccessibilityEmbeddedConnection;
    .param p2, "leashToken"    # Landroid/os/IBinder;

    .line 1779
    :try_start_0
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    if-eqz v0, :cond_15

    .line 1780
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    invoke-virtual {v0}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;->getConnection()Landroid/view/accessibility/IAccessibilityEmbeddedConnection;

    move-result-object v0

    .line 1781
    invoke-interface {v0}, Landroid/view/accessibility/IAccessibilityEmbeddedConnection;->disassociateEmbeddedHierarchy()V

    .line 1782
    iget-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    invoke-virtual {v0}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;->unlinkToDeath()V

    .line 1783
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    .line 1785
    :cond_15
    if-eqz p1, :cond_23

    if-eqz p2, :cond_23

    .line 1786
    new-instance v0, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    invoke-direct {v0, p0, p1, p2}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;-><init>(Landroid/view/SurfaceView;Landroid/view/accessibility/IAccessibilityEmbeddedConnection;Landroid/os/IBinder;)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    .line 1788
    invoke-virtual {v0}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;->linkToDeath()V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_23} :catch_24

    .line 1792
    :cond_23
    goto :goto_3b

    .line 1790
    :catch_24
    move-exception v0

    .line 1791
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error while setRemoteEmbeddedConnection "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SurfaceView"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3b
    return-void
.end method

.method private blacklist setWindowStopped(Z)V
    .registers 2
    .param p1, "stopped"    # Z

    .line 277
    iput-boolean p1, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    .line 278
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateRequestedVisibility()V

    .line 279
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 280
    return-void
.end method

.method private blacklist updateBackgroundColor(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;
    .registers 6
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 866
    const/4 v0, 0x3

    new-array v0, v0, [F

    iget v1, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    const/4 v3, 0x0

    aput v1, v0, v3

    iget v1, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    .line 867
    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    const/4 v3, 0x1

    aput v1, v0, v3

    iget v1, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 868
    .local v0, "colorComponents":[F
    iget-object v1, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v1, v0}, Landroid/view/SurfaceControl$Transaction;->setColor(Landroid/view/SurfaceControl;[F)Landroid/view/SurfaceControl$Transaction;

    .line 869
    return-object p1
.end method

.method private blacklist updateBackgroundVisibility(Landroid/view/SurfaceControl$Transaction;)V
    .registers 4
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 854
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_5

    .line 855
    return-void

    .line 857
    :cond_5
    iget v1, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-gez v1, :cond_17

    iget v1, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_17

    iget-boolean v1, p0, Landroid/view/SurfaceView;->mDisableBackgroundLayer:Z

    if-nez v1, :cond_17

    .line 859
    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    goto :goto_1c

    .line 861
    :cond_17
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->hide(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 863
    :goto_1c
    return-void
.end method

.method private greylist-max-o updateOpaqueFlag()V
    .registers 2

    .line 846
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedFormat:I

    invoke-static {v0}, Landroid/graphics/PixelFormat;->formatHasAlpha(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 847
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    goto :goto_15

    .line 849
    :cond_f
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v0, v0, -0x401

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 851
    :goto_15
    return-void
.end method

.method private blacklist updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V
    .registers 6
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1672
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1673
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v0, :cond_7

    .line 1675
    return-void

    .line 1677
    :cond_7
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    .line 1678
    .local v1, "viewRootControl":Landroid/view/SurfaceControl;
    iget-object v2, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    const/high16 v3, -0x80000000

    invoke-virtual {p1, v2, v1, v3}, Landroid/view/SurfaceControl$Transaction;->setRelativeLayer(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 1679
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v3, p0, Landroid/view/SurfaceView;->mSubLayer:I

    invoke-virtual {p1, v2, v1, v3}, Landroid/view/SurfaceControl$Transaction;->setRelativeLayer(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 1680
    return-void
.end method

.method private greylist-max-o updateRequestedVisibility()V
    .registers 2

    .line 273
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 274
    return-void
.end method

.method private blacklist updateScreenMatrixForEmbeddedHierarchy()V
    .registers 5

    .line 1800
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->getBoundsOnScreen(Landroid/graphics/Rect;)V

    .line 1801
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 1802
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 1803
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1804
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 1803
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1807
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result v0

    if-nez v0, :cond_7f

    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenMatrixForEmbeddedHierarchy:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_7f

    .line 1812
    :cond_47
    nop

    .line 1813
    :try_start_48
    invoke-direct {p0}, Landroid/view/SurfaceView;->getRemoteAccessibilityEmbeddedConnection()Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    move-result-object v0

    .line 1814
    .local v0, "wrapper":Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    if-nez v0, :cond_4f

    .line 1815
    return-void

    .line 1817
    :cond_4f
    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Landroid/view/SurfaceView;->mMatrixValues:[F

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->getValues([F)V

    .line 1818
    invoke-virtual {v0}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;->getConnection()Landroid/view/accessibility/IAccessibilityEmbeddedConnection;

    move-result-object v1

    iget-object v2, p0, Landroid/view/SurfaceView;->mMatrixValues:[F

    invoke-interface {v1, v2}, Landroid/view/accessibility/IAccessibilityEmbeddedConnection;->setScreenMatrix([F)V

    .line 1819
    iget-object v1, p0, Landroid/view/SurfaceView;->mScreenMatrixForEmbeddedHierarchy:Landroid/graphics/Matrix;

    iget-object v2, p0, Landroid/view/SurfaceView;->mTmpMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_48 .. :try_end_66} :catch_67

    .line 1822
    .end local v0    # "wrapper":Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    goto :goto_7e

    .line 1820
    :catch_67
    move-exception v0

    .line 1821
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error while setScreenMatrix "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SurfaceView"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1823
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_7e
    return-void

    .line 1808
    :cond_7f
    :goto_7f
    return-void
.end method

.method private blacklist updateSurfaceAlpha()V
    .registers 13

    .line 369
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mUseAlpha:Z

    if-nez v0, :cond_5

    .line 374
    return-void

    .line 376
    :cond_5
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getAlpha()F

    move-result v0

    .line 377
    .local v0, "viewAlpha":F
    iget v1, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-gez v1, :cond_32

    const/4 v1, 0x0

    cmpg-float v1, v1, v0

    if-gez v1, :cond_32

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_32

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " updateSurfaceAlpha: translucent color is not supported for a surface placed z-below."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SurfaceView"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    :cond_32
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    if-nez v1, :cond_37

    .line 387
    return-void

    .line 389
    :cond_37
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v1

    .line 390
    .local v1, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v1, :cond_3e

    .line 395
    return-void

    .line 397
    :cond_3e
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v2, :cond_43

    .line 403
    return-void

    .line 405
    :cond_43
    iget-object v8, v1, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    .line 406
    .local v8, "parent":Landroid/view/Surface;
    if-eqz v8, :cond_82

    invoke-virtual {v8}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-nez v2, :cond_4e

    goto :goto_82

    .line 413
    :cond_4e
    invoke-direct {p0}, Landroid/view/SurfaceView;->getFixedAlpha()F

    move-result v9

    .line 414
    .local v9, "alpha":F
    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceAlpha:F

    cmpl-float v2, v9, v2

    if-eqz v2, :cond_81

    .line 415
    invoke-virtual {p0}, Landroid/view/SurfaceView;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_74

    .line 421
    invoke-virtual {v1}, Landroid/view/ViewRootImpl;->useBLAST()Z

    move-result v10

    .line 422
    .local v10, "useBLAST":Z
    new-instance v11, Landroid/view/-$$Lambda$SurfaceView$DKSyxzWn62XKbC15Dh1hMSfxKQg;

    move-object v2, v11

    move-object v3, p0

    move v4, v10

    move-object v5, v1

    move-object v6, v8

    move v7, v9

    invoke-direct/range {v2 .. v7}, Landroid/view/-$$Lambda$SurfaceView$DKSyxzWn62XKbC15Dh1hMSfxKQg;-><init>(Landroid/view/SurfaceView;ZLandroid/view/ViewRootImpl;Landroid/view/Surface;F)V

    invoke-virtual {v1, v11}, Landroid/view/ViewRootImpl;->registerRtFrameCallback(Landroid/graphics/HardwareRenderer$FrameDrawingCallback;)V

    .line 462
    invoke-virtual {p0}, Landroid/view/SurfaceView;->damageInParent()V

    .line 463
    .end local v10    # "useBLAST":Z
    goto :goto_7f

    .line 468
    :cond_74
    iget-object v2, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v2, v3, v9}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 470
    :goto_7f
    iput v9, p0, Landroid/view/SurfaceView;->mSurfaceAlpha:F

    .line 472
    :cond_81
    return-void

    .line 411
    .end local v9    # "alpha":F
    :cond_82
    :goto_82
    return-void
.end method


# virtual methods
.method protected greylist-max-o applyChildSurfaceTransaction_renderWorker(Landroid/view/SurfaceControl$Transaction;Landroid/view/Surface;J)V
    .registers 5
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "viewRootSurface"    # Landroid/view/Surface;
    .param p3, "nextViewRootFrameNumber"    # J

    .line 1217
    return-void
.end method

.method protected whitelist test-api dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 607
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-eqz v0, :cond_14

    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_14

    .line 609
    iget v0, p0, Landroid/view/SurfaceView;->mPrivateFlags:I

    const/16 v1, 0x80

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_14

    .line 611
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->clearSurfaceViewPort(Landroid/graphics/Canvas;)V

    .line 614
    :cond_14
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 615
    return-void
.end method

.method public whitelist test-api draw(Landroid/graphics/Canvas;)V
    .registers 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 595
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-eqz v0, :cond_13

    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_13

    .line 597
    iget v0, p0, Landroid/view/SurfaceView;->mPrivateFlags:I

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_13

    .line 599
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->clearSurfaceViewPort(Landroid/graphics/Canvas;)V

    .line 602
    :cond_13
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 603
    return-void
.end method

.method public whitelist test-api gatherTransparentRegion(Landroid/graphics/Region;)Z
    .registers 13
    .param p1, "region"    # Landroid/graphics/Region;

    .line 568
    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_48

    iget-boolean v0, p0, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-nez v0, :cond_b

    goto :goto_48

    .line 572
    :cond_b
    const/4 v0, 0x1

    .line 573
    .local v0, "opaque":Z
    iget v1, p0, Landroid/view/SurfaceView;->mPrivateFlags:I

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_17

    .line 575
    invoke-super {p0, p1}, Landroid/view/View;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    move-result v0

    goto :goto_3e

    .line 576
    :cond_17
    if-eqz p1, :cond_3e

    .line 577
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v1

    .line 578
    .local v1, "w":I
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v2

    .line 579
    .local v2, "h":I
    if-lez v1, :cond_3e

    if-lez v2, :cond_3e

    .line 580
    iget-object v3, p0, Landroid/view/SurfaceView;->mLocation:[I

    invoke-virtual {p0, v3}, Landroid/view/SurfaceView;->getLocationInWindow([I)V

    .line 582
    iget-object v3, p0, Landroid/view/SurfaceView;->mLocation:[I

    const/4 v4, 0x0

    aget v4, v3, v4

    .line 583
    .local v4, "l":I
    const/4 v5, 0x1

    aget v3, v3, v5

    .line 584
    .local v3, "t":I
    add-int v8, v4, v1

    add-int v9, v3, v2

    sget-object v10, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    move-object v5, p1

    move v6, v4

    move v7, v3

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    .line 587
    .end local v1    # "w":I
    .end local v2    # "h":I
    .end local v3    # "t":I
    .end local v4    # "l":I
    :cond_3e
    :goto_3e
    iget v1, p0, Landroid/view/SurfaceView;->mRequestedFormat:I

    invoke-static {v1}, Landroid/graphics/PixelFormat;->formatHasAlpha(I)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 588
    const/4 v0, 0x0

    .line 590
    :cond_47
    return v0

    .line 569
    .end local v0    # "opaque":Z
    :cond_48
    :goto_48
    invoke-super {p0, p1}, Landroid/view/View;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    move-result v0

    return v0
.end method

.method public blacklist getCornerRadius()F
    .registers 2

    .line 694
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    return v0
.end method

.method public whitelist test-api getHolder()Landroid/view/SurfaceHolder;
    .registers 2

    .line 269
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    return-object v0
.end method

.method public whitelist test-api getHostToken()Landroid/os/IBinder;
    .registers 3

    .line 1631
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 1632
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v0, :cond_8

    .line 1633
    const/4 v1, 0x0

    return-object v1

    .line 1635
    :cond_8
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->getInputToken()Landroid/os/IBinder;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api getImportantForAccessibility()I
    .registers 3

    .line 1742
    invoke-super {p0}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v0

    .line 1746
    .local v0, "mode":I
    iget-object v1, p0, Landroid/view/SurfaceView;->mRemoteAccessibilityEmbeddedConnection:Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    if-eqz v1, :cond_d

    if-eqz v0, :cond_b

    goto :goto_d

    .line 1750
    :cond_b
    const/4 v1, 0x1

    return v1

    .line 1748
    :cond_d
    :goto_d
    return v0
.end method

.method public whitelist test-api getSurfaceControl()Landroid/view/SurfaceControl;
    .registers 2

    .line 1621
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    return-object v0
.end method

.method public blacklist getSurfaceRenderPosition()Landroid/graphics/Rect;
    .registers 2

    .line 1278
    iget-object v0, p0, Landroid/view/SurfaceView;->mRTLastReportedPosition:Landroid/graphics/Rect;

    return-object v0
.end method

.method public greylist isFixedSize()Z
    .registers 3

    .line 1417
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    iget v0, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    if-eq v0, v1, :cond_a

    goto :goto_c

    :cond_a
    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 v0, 0x1

    :goto_d
    return v0
.end method

.method public blacklist isZOrderedOnTop()Z
    .registers 2

    .line 743
    iget v0, p0, Landroid/view/SurfaceView;->mSubLayer:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public synthetic blacklist lambda$new$0$SurfaceView()Z
    .registers 3

    .line 172
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_f

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v0

    if-lez v0, :cond_f

    move v0, v1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    .line 173
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 174
    return v1
.end method

.method public synthetic blacklist lambda$setZOrderedOnTop$2$SurfaceView(ZLandroid/view/ViewRootImpl;Landroid/view/Surface;J)V
    .registers 10
    .param p1, "useBLAST"    # Z
    .param p2, "viewRoot"    # Landroid/view/ViewRootImpl;
    .param p3, "parent"    # Landroid/view/Surface;
    .param p4, "frame"    # J

    .line 797
    if-eqz p1, :cond_7

    .line 798
    :try_start_2
    invoke-virtual {p2}, Landroid/view/ViewRootImpl;->getBLASTSyncTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    goto :goto_c

    .line 799
    :cond_7
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    :goto_c
    nop

    .line 800
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_10} :catch_33

    .line 801
    :try_start_10
    invoke-virtual {p3}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-eqz v2, :cond_2e

    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v2, :cond_1b

    goto :goto_2e

    .line 804
    :cond_1b
    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V

    .line 805
    if-nez p1, :cond_29

    .line 806
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 807
    invoke-virtual {p2}, Landroid/view/ViewRootImpl;->getRenderSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v3

    .line 806
    invoke-virtual {v0, v2, v3, p4, p5}, Landroid/view/SurfaceControl$Transaction;->deferTransactionUntil(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;J)Landroid/view/SurfaceControl$Transaction;

    .line 809
    :cond_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_10 .. :try_end_2a} :catchall_30

    .line 813
    :try_start_2a
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_33

    .line 817
    .end local v0    # "t":Landroid/view/SurfaceControl$Transaction;
    goto :goto_4f

    .line 802
    .restart local v0    # "t":Landroid/view/SurfaceControl$Transaction;
    :cond_2e
    :goto_2e
    :try_start_2e
    monitor-exit v1

    return-void

    .line 809
    :catchall_30
    move-exception v2

    monitor-exit v1
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_30

    .end local p0    # "this":Landroid/view/SurfaceView;
    .end local p1    # "useBLAST":Z
    .end local p2    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local p3    # "parent":Landroid/view/Surface;
    .end local p4    # "frame":J
    :try_start_32
    throw v2
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_33} :catch_33

    .line 814
    .end local v0    # "t":Landroid/view/SurfaceControl$Transaction;
    .restart local p0    # "this":Landroid/view/SurfaceView;
    .restart local p1    # "useBLAST":Z
    .restart local p2    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local p3    # "parent":Landroid/view/Surface;
    .restart local p4    # "frame":J
    :catch_33
    move-exception v0

    .line 815
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setZOrderOnTop RT: Exception during surface transaction"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SurfaceView"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 818
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_4f
    return-void
.end method

.method public synthetic blacklist lambda$updateSurfaceAlpha$1$SurfaceView(ZLandroid/view/ViewRootImpl;Landroid/view/Surface;FJ)V
    .registers 11
    .param p1, "useBLAST"    # Z
    .param p2, "viewRoot"    # Landroid/view/ViewRootImpl;
    .param p3, "parent"    # Landroid/view/Surface;
    .param p4, "alpha"    # F
    .param p5, "frame"    # J

    .line 424
    if-eqz p1, :cond_7

    .line 425
    :try_start_2
    invoke-virtual {p2}, Landroid/view/ViewRootImpl;->getBLASTSyncTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    goto :goto_c

    :cond_7
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 426
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    :goto_c
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControlLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_f} :catch_35

    .line 427
    :try_start_f
    invoke-virtual {p3}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-nez v2, :cond_17

    .line 433
    monitor-exit v1

    return-void

    .line 435
    :cond_17
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v2, :cond_1d

    .line 441
    monitor-exit v1

    return-void

    .line 447
    :cond_1d
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v2, p4}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 448
    if-nez p1, :cond_2d

    .line 449
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 450
    invoke-virtual {p2}, Landroid/view/ViewRootImpl;->getRenderSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v3

    .line 449
    invoke-virtual {v0, v2, v3, p5, p6}, Landroid/view/SurfaceControl$Transaction;->deferTransactionUntil(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;J)Landroid/view/SurfaceControl$Transaction;

    .line 452
    :cond_2d
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_32

    .line 456
    :try_start_2e
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_35

    .line 460
    .end local v0    # "t":Landroid/view/SurfaceControl$Transaction;
    goto :goto_51

    .line 452
    .restart local v0    # "t":Landroid/view/SurfaceControl$Transaction;
    :catchall_32
    move-exception v2

    :try_start_33
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    .end local p0    # "this":Landroid/view/SurfaceView;
    .end local p1    # "useBLAST":Z
    .end local p2    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local p3    # "parent":Landroid/view/Surface;
    .end local p4    # "alpha":F
    .end local p5    # "frame":J
    :try_start_34
    throw v2
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_35} :catch_35

    .line 457
    .end local v0    # "t":Landroid/view/SurfaceControl$Transaction;
    .restart local p0    # "this":Landroid/view/SurfaceView;
    .restart local p1    # "useBLAST":Z
    .restart local p2    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local p3    # "parent":Landroid/view/Surface;
    .restart local p4    # "alpha":F
    .restart local p5    # "frame":J
    :catch_35
    move-exception v0

    .line 458
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "updateSurfaceAlpha RT: Exception during surface transaction"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SurfaceView"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 461
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_51
    return-void
.end method

.method greylist-max-o notifyDrawFinished()V
    .registers 3

    .line 497
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 498
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-eqz v0, :cond_9

    .line 499
    invoke-virtual {v0}, Landroid/view/ViewRootImpl;->pendingDrawFinished()V

    .line 501
    :cond_9
    iget v1, p0, Landroid/view/SurfaceView;->mPendingReportDraws:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/view/SurfaceView;->mPendingReportDraws:I

    .line 502
    return-void
.end method

.method protected whitelist test-api onAttachedToWindow()V
    .registers 4

    .line 284
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 286
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewRootImpl;->addSurfaceChangedCallback(Landroid/view/ViewRootImpl$SurfaceChangedCallback;)V

    .line 287
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    .line 289
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getVisibility()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_15

    move v0, v2

    :cond_15
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    .line 290
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateRequestedVisibility()V

    .line 292
    iput-boolean v2, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    .line 293
    iget-object v0, p0, Landroid/view/SurfaceView;->mParent:Landroid/view/ViewParent;

    invoke-interface {v0, p0}, Landroid/view/ViewParent;->requestTransparentRegion(Landroid/view/View;)V

    .line 294
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    if-nez v0, :cond_35

    .line 295
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 296
    .local v0, "observer":Landroid/view/ViewTreeObserver;
    iget-object v1, p0, Landroid/view/SurfaceView;->mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 297
    iget-object v1, p0, Landroid/view/SurfaceView;->mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 298
    iput-boolean v2, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    .line 300
    .end local v0    # "observer":Landroid/view/ViewTreeObserver;
    :cond_35
    return-void
.end method

.method protected whitelist test-api onDetachedFromWindow()V
    .registers 5

    .line 506
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    .line 512
    .local v0, "viewRoot":Landroid/view/ViewRootImpl;
    if-eqz v0, :cond_9

    .line 513
    invoke-virtual {v0, p0}, Landroid/view/ViewRootImpl;->removeSurfaceChangedCallback(Landroid/view/ViewRootImpl$SurfaceChangedCallback;)V

    .line 516
    :cond_9
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/view/SurfaceView;->mAttachedToWindow:Z

    .line 517
    iget-boolean v2, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    if-eqz v2, :cond_20

    .line 518
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    .line 519
    .local v2, "observer":Landroid/view/ViewTreeObserver;
    iget-object v3, p0, Landroid/view/SurfaceView;->mScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 520
    iget-object v3, p0, Landroid/view/SurfaceView;->mDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 521
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mGlobalListenersAdded:Z

    .line 524
    .end local v2    # "observer":Landroid/view/ViewTreeObserver;
    :cond_20
    :goto_20
    iget v2, p0, Landroid/view/SurfaceView;->mPendingReportDraws:I

    if-lez v2, :cond_28

    .line 525
    invoke-virtual {p0}, Landroid/view/SurfaceView;->notifyDrawFinished()V

    goto :goto_20

    .line 528
    :cond_28
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 530
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 531
    invoke-direct {p0}, Landroid/view/SurfaceView;->releaseSurfaces()V

    .line 537
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    if-eqz v2, :cond_3a

    .line 538
    invoke-virtual {v2}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->release()V

    .line 539
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 542
    :cond_3a
    iput-boolean v1, p0, Landroid/view/SurfaceView;->mHaveFrame:Z

    .line 543
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 544
    return-void
.end method

.method public blacklist onInitializeAccessibilityNodeInfoInternal(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 1729
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfoInternal(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1730
    nop

    .line 1731
    invoke-direct {p0}, Landroid/view/SurfaceView;->getRemoteAccessibilityEmbeddedConnection()Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;

    move-result-object v0

    .line 1732
    .local v0, "wrapper":Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;
    if-nez v0, :cond_b

    .line 1733
    return-void

    .line 1737
    :cond_b
    invoke-virtual {v0}, Landroid/view/SurfaceView$RemoteAccessibilityEmbeddedConnection;->getLeashToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/os/IBinder;)V

    .line 1738
    return-void
.end method

.method protected whitelist test-api onMeasure(II)V
    .registers 6
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .line 548
    iget v0, p0, Landroid/view/SurfaceView;->mRequestedWidth:I

    const/4 v1, 0x0

    if-ltz v0, :cond_a

    .line 549
    invoke-static {v0, p1, v1}, Landroid/view/SurfaceView;->resolveSizeAndState(III)I

    move-result v0

    goto :goto_e

    .line 550
    :cond_a
    invoke-static {v1, p1}, Landroid/view/SurfaceView;->getDefaultSize(II)I

    move-result v0

    :goto_e
    nop

    .line 551
    .local v0, "width":I
    iget v2, p0, Landroid/view/SurfaceView;->mRequestedHeight:I

    if-ltz v2, :cond_18

    .line 552
    invoke-static {v2, p2, v1}, Landroid/view/SurfaceView;->resolveSizeAndState(III)I

    move-result v1

    goto :goto_1c

    .line 553
    :cond_18
    invoke-static {v1, p2}, Landroid/view/SurfaceView;->getDefaultSize(II)I

    move-result v1

    :goto_1c
    nop

    .line 554
    .local v1, "height":I
    invoke-virtual {p0, v0, v1}, Landroid/view/SurfaceView;->setMeasuredDimension(II)V

    .line 555
    return-void
.end method

.method protected blacklist onSetSurfacePositionAndScaleRT(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V
    .registers 15
    .param p1, "transaction"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "surface"    # Landroid/view/SurfaceControl;
    .param p3, "positionLeft"    # I
    .param p4, "positionTop"    # I
    .param p5, "postScaleX"    # F
    .param p6, "postScaleY"    # F

    .line 1235
    int-to-float v0, p3

    int-to-float v1, p4

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 1236
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    move-object v3, p2

    move v4, p5

    move v7, p6

    invoke-virtual/range {v2 .. v7}, Landroid/view/SurfaceControl$Transaction;->setMatrix(Landroid/view/SurfaceControl;FFFF)Landroid/view/SurfaceControl$Transaction;

    .line 1238
    return-void
.end method

.method protected whitelist test-api onWindowVisibilityChanged(I)V
    .registers 3
    .param p1, "visibility"    # I

    .line 304
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 305
    if-nez p1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    .line 306
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateRequestedVisibility()V

    .line 307
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 308
    return-void
.end method

.method public blacklist requestUpdateSurfacePositionAndScale()V
    .registers 8

    .line 1242
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v2, :cond_5

    .line 1243
    return-void

    .line 1245
    :cond_5
    iget-object v1, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v0, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1248
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v5, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v5, v5

    div-float v5, v0, v5

    iget-object v0, p0, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1249
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget v6, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v6, v6

    div-float v6, v0, v6

    .line 1245
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/view/SurfaceView;->onSetSurfacePositionAndScaleRT(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V

    .line 1250
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1251
    return-void
.end method

.method public whitelist test-api setAlpha(F)V
    .registers 2
    .param p1, "alpha"    # F

    .line 358
    invoke-super {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 359
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateSurfaceAlpha()V

    .line 360
    return-void
.end method

.method public whitelist test-api setChildSurfacePackage(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    .registers 6
    .param p1, "p"    # Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 1706
    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    goto :goto_9

    :cond_8
    move-object v1, v0

    .line 1707
    .local v1, "sc":Landroid/view/SurfaceControl;
    :goto_9
    iget-object v2, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    if-eqz v2, :cond_12

    .line 1708
    invoke-virtual {v2}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v2

    goto :goto_13

    :cond_12
    move-object v2, v0

    .line 1709
    .local v2, "lastSc":Landroid/view/SurfaceControl;
    :goto_13
    iget-object v3, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v3, :cond_28

    if-eqz v2, :cond_28

    .line 1710
    iget-object v3, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v3, v2, v0}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1711
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v0}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->release()V

    goto :goto_36

    .line 1712
    :cond_28
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_36

    .line 1713
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p0, v0, p1}, Landroid/view/SurfaceView;->reparentSurfacePackage(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 1714
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1716
    :cond_36
    :goto_36
    iput-object p1, p0, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 1717
    return-void
.end method

.method public whitelist test-api setClipBounds(Landroid/graphics/Rect;)V
    .registers 7
    .param p1, "clipBounds"    # Landroid/graphics/Rect;

    .line 631
    invoke-super {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 633
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    if-nez v0, :cond_8

    .line 634
    return-void

    .line 639
    :cond_8
    iget v0, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_18

    invoke-direct {p0}, Landroid/view/SurfaceView;->isAboveParent()Z

    move-result v0

    if-nez v0, :cond_18

    .line 640
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 643
    :cond_18
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_50

    .line 644
    iget-object v0, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    .line 645
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget-object v2, p0, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_32

    .line 647
    :cond_29
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    iget v2, p0, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v3, p0, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-virtual {v0, v1, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 649
    :goto_32
    new-instance v0, Landroid/view/SyncRtSurfaceTransactionApplier;

    invoke-direct {v0, p0}, Landroid/view/SyncRtSurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    .line 650
    .local v0, "applier":Landroid/view/SyncRtSurfaceTransactionApplier;
    const/4 v2, 0x1

    new-array v2, v2, [Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams;

    new-instance v3, Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams$Builder;

    iget-object v4, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-direct {v3, v4}, Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams$Builder;-><init>(Landroid/view/SurfaceControl;)V

    iget-object v4, p0, Landroid/view/SurfaceView;->mTmpRect:Landroid/graphics/Rect;

    .line 652
    invoke-virtual {v3, v4}, Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams$Builder;->withWindowCrop(Landroid/graphics/Rect;)Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams$Builder;

    move-result-object v3

    .line 653
    invoke-virtual {v3}, Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams$Builder;->build()Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams;

    move-result-object v3

    aput-object v3, v2, v1

    .line 650
    invoke-virtual {v0, v2}, Landroid/view/SyncRtSurfaceTransactionApplier;->scheduleApply([Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams;)V

    .line 655
    .end local v0    # "applier":Landroid/view/SyncRtSurfaceTransactionApplier;
    :cond_50
    return-void
.end method

.method public blacklist setCornerRadius(F)V
    .registers 4
    .param p1, "cornerRadius"    # F

    .line 678
    iput p1, p0, Landroid/view/SurfaceView;->mCornerRadius:F

    .line 679
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1e

    iget-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_1e

    .line 680
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    .line 681
    sget-object v1, Landroid/graphics/BlendMode;->CLEAR:Landroid/graphics/BlendMode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 682
    iget-object v0, p0, Landroid/view/SurfaceView;->mRoundedViewportPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 684
    :cond_1e
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 685
    return-void
.end method

.method public blacklist setEnableSurfaceClipping(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 625
    iput-boolean p1, p0, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    .line 626
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 627
    return-void
.end method

.method protected greylist setFrame(IIII)Z
    .registers 6
    .param p1, "left"    # I
    .param p2, "top"    # I
    .param p3, "right"    # I
    .param p4, "bottom"    # I

    .line 561
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->setFrame(IIII)Z

    move-result v0

    .line 562
    .local v0, "result":Z
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 563
    return v0
.end method

.method public greylist-max-o setResizeBackgroundColor(I)V
    .registers 3
    .param p1, "bgColor"    # I

    .line 1432
    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_5

    .line 1433
    return-void

    .line 1436
    :cond_5
    iput p1, p0, Landroid/view/SurfaceView;->mBackgroundColor:I

    .line 1437
    iget-object v0, p0, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->updateBackgroundColor(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1438
    return-void
.end method

.method public whitelist test-api setSecure(Z)V
    .registers 3
    .param p1, "isSecure"    # Z

    .line 838
    if-eqz p1, :cond_9

    .line 839
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    goto :goto_f

    .line 841
    :cond_9
    iget v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v0, v0, -0x81

    iput v0, p0, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 843
    :goto_f
    return-void
.end method

.method public blacklist setUseAlpha()V
    .registers 2

    .line 338
    iget-boolean v0, p0, Landroid/view/SurfaceView;->mUseAlpha:Z

    if-nez v0, :cond_a

    .line 339
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/SurfaceView;->mUseAlpha:Z

    .line 340
    invoke-direct {p0}, Landroid/view/SurfaceView;->updateSurfaceAlpha()V

    .line 342
    :cond_a
    return-void
.end method

.method public whitelist test-api setVisibility(I)V
    .registers 6
    .param p1, "visibility"    # I

    .line 312
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 313
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_9

    move v2, v0

    goto :goto_a

    :cond_9
    move v2, v1

    :goto_a
    iput-boolean v2, p0, Landroid/view/SurfaceView;->mViewVisibility:Z

    .line 314
    iget-boolean v3, p0, Landroid/view/SurfaceView;->mWindowVisibility:Z

    if-eqz v3, :cond_17

    if-eqz v2, :cond_17

    iget-boolean v2, p0, Landroid/view/SurfaceView;->mWindowStopped:Z

    if-nez v2, :cond_17

    goto :goto_18

    :cond_17
    move v0, v1

    .line 315
    .local v0, "newRequestedVisible":Z
    :goto_18
    iget-boolean v1, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eq v0, v1, :cond_1f

    .line 322
    invoke-virtual {p0}, Landroid/view/SurfaceView;->requestLayout()V

    .line 324
    :cond_1f
    iput-boolean v0, p0, Landroid/view/SurfaceView;->mRequestedVisible:Z

    .line 325
    invoke-virtual {p0}, Landroid/view/SurfaceView;->updateSurface()V

    .line 326
    return-void
.end method

.method public whitelist test-api setZOrderMediaOverlay(Z)V
    .registers 3
    .param p1, "isMediaOverlay"    # Z

    .line 709
    if-eqz p1, :cond_4

    .line 710
    const/4 v0, -0x1

    goto :goto_5

    :cond_4
    const/4 v0, -0x2

    :goto_5
    iput v0, p0, Landroid/view/SurfaceView;->mSubLayer:I

    .line 711
    return-void
.end method

.method public whitelist test-api setZOrderOnTop(Z)V
    .registers 4
    .param p1, "onTop"    # Z

    .line 732
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v1, 0x1d

    if-le v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 734
    .local v0, "allowDynamicChange":Z
    :goto_11
    invoke-virtual {p0, p1, v0}, Landroid/view/SurfaceView;->setZOrderedOnTop(ZZ)Z

    .line 735
    return-void
.end method

.method public blacklist setZOrderedOnTop(ZZ)Z
    .registers 9
    .param p1, "onTop"    # Z
    .param p2, "allowDynamicChange"    # Z

    .line 764
    if-eqz p1, :cond_4

    .line 765
    const/4 v0, 0x1

    .local v0, "subLayer":I
    goto :goto_5

    .line 767
    .end local v0    # "subLayer":I
    :cond_4
    const/4 v0, -0x2

    .line 769
    .restart local v0    # "subLayer":I
    :goto_5
    iget v1, p0, Landroid/view/SurfaceView;->mSubLayer:I

    const/4 v2, 0x0

    if-ne v1, v0, :cond_b

    .line 770
    return v2

    .line 772
    :cond_b
    iput v0, p0, Landroid/view/SurfaceView;->mSubLayer:I

    .line 774
    if-nez p2, :cond_10

    .line 775
    return v2

    .line 777
    :cond_10
    iget-object v1, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    const/4 v2, 0x1

    if-nez v1, :cond_16

    .line 778
    return v2

    .line 780
    :cond_16
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v1

    .line 781
    .local v1, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v1, :cond_1d

    .line 782
    return v2

    .line 784
    :cond_1d
    iget-object v3, v1, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    .line 785
    .local v3, "parent":Landroid/view/Surface;
    if-eqz v3, :cond_38

    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v4

    if-nez v4, :cond_28

    goto :goto_38

    .line 794
    :cond_28
    invoke-virtual {v1}, Landroid/view/ViewRootImpl;->useBLAST()Z

    move-result v4

    .line 795
    .local v4, "useBLAST":Z
    new-instance v5, Landroid/view/-$$Lambda$SurfaceView$LV-kXr5_jITlrRhkV6FsfMSbnO8;

    invoke-direct {v5, p0, v4, v1, v3}, Landroid/view/-$$Lambda$SurfaceView$LV-kXr5_jITlrRhkV6FsfMSbnO8;-><init>(Landroid/view/SurfaceView;ZLandroid/view/ViewRootImpl;Landroid/view/Surface;)V

    invoke-virtual {v1, v5}, Landroid/view/ViewRootImpl;->registerRtFrameCallback(Landroid/graphics/HardwareRenderer$FrameDrawingCallback;)V

    .line 820
    invoke-virtual {p0}, Landroid/view/SurfaceView;->invalidate()V

    .line 822
    return v2

    .line 786
    .end local v4    # "useBLAST":Z
    :cond_38
    :goto_38
    return v2
.end method

.method public blacklist surfaceCreated(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1645
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->setWindowStopped(Z)V

    .line 1646
    return-void
.end method

.method public blacklist surfaceDestroyed()V
    .registers 2

    .line 1655
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;->setWindowStopped(Z)V

    .line 1656
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Landroid/view/SurfaceView;->setRemoteAccessibilityEmbeddedConnection(Landroid/view/accessibility/IAccessibilityEmbeddedConnection;Landroid/os/IBinder;)V

    .line 1657
    return-void
.end method

.method public blacklist surfaceReplaced(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1666
    iget-object v0, p0, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_b

    .line 1667
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;->updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V

    .line 1669
    :cond_b
    return-void
.end method

.method protected greylist-max-o updateSurface()V
    .registers 29

    .line 897
    move-object/from16 v8, p0

    const-string v0, "SurfaceView.updateSurface"

    iget-boolean v1, v8, Landroid/view/SurfaceView;->mHaveFrame:Z

    if-nez v1, :cond_9

    .line 901
    return-void

    .line 903
    :cond_9
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v9

    .line 905
    .local v9, "viewRoot":Landroid/view/ViewRootImpl;
    if-nez v9, :cond_10

    .line 906
    return-void

    .line 909
    :cond_10
    iget-object v1, v9, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    if-eqz v1, :cond_3f1

    iget-object v1, v9, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_1e

    goto/16 :goto_3f1

    .line 915
    :cond_1e
    iget-object v10, v9, Landroid/view/ViewRootImpl;->mTranslator:Landroid/content/res/CompatibilityInfo$Translator;

    .line 916
    .local v10, "translator":Landroid/content/res/CompatibilityInfo$Translator;
    if-eqz v10, :cond_27

    .line 917
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v1, v10}, Landroid/view/Surface;->setCompatibilityTranslator(Landroid/content/res/CompatibilityInfo$Translator;)V

    .line 920
    :cond_27
    iget v1, v8, Landroid/view/SurfaceView;->mRequestedWidth:I

    .line 921
    .local v1, "myWidth":I
    if-gtz v1, :cond_2f

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v1

    :cond_2f
    move v11, v1

    .line 922
    .end local v1    # "myWidth":I
    .local v11, "myWidth":I
    iget v1, v8, Landroid/view/SurfaceView;->mRequestedHeight:I

    .line 923
    .local v1, "myHeight":I
    if-gtz v1, :cond_38

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v1

    :cond_38
    move v12, v1

    .line 925
    .end local v1    # "myHeight":I
    .local v12, "myHeight":I
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getFixedAlpha()F

    move-result v13

    .line 926
    .local v13, "alpha":F
    iget v1, v8, Landroid/view/SurfaceView;->mFormat:I

    iget v2, v8, Landroid/view/SurfaceView;->mRequestedFormat:I

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eq v1, v2, :cond_47

    move v1, v14

    goto :goto_48

    :cond_47
    move v1, v15

    :goto_48
    move/from16 v16, v1

    .line 927
    .local v16, "formatChanged":Z
    iget-boolean v1, v8, Landroid/view/SurfaceView;->mVisible:Z

    iget-boolean v2, v8, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eq v1, v2, :cond_52

    move v1, v14

    goto :goto_53

    :cond_52
    move v1, v15

    :goto_53
    move/from16 v17, v1

    .line 928
    .local v17, "visibleChanged":Z
    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceAlpha:F

    cmpl-float v1, v1, v13

    if-eqz v1, :cond_5d

    move v1, v14

    goto :goto_5e

    :cond_5d
    move v1, v15

    :goto_5e
    move/from16 v18, v1

    .line 929
    .local v18, "alphaChanged":Z
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v1, :cond_68

    if-nez v16, :cond_68

    if-eqz v17, :cond_6e

    :cond_68
    iget-boolean v1, v8, Landroid/view/SurfaceView;->mRequestedVisible:Z

    if-eqz v1, :cond_6e

    move v1, v14

    goto :goto_6f

    :cond_6e
    move v1, v15

    :goto_6f
    move/from16 v19, v1

    .line 931
    .local v19, "creating":Z
    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    if-ne v1, v11, :cond_7c

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    if-eq v1, v12, :cond_7a

    goto :goto_7c

    :cond_7a
    move v1, v15

    goto :goto_7d

    :cond_7c
    :goto_7c
    move v1, v14

    :goto_7d
    move/from16 v20, v1

    .line 932
    .local v20, "sizeChanged":Z
    iget-boolean v1, v8, Landroid/view/SurfaceView;->mWindowVisibility:Z

    iget-boolean v2, v8, Landroid/view/SurfaceView;->mLastWindowVisibility:Z

    if-eq v1, v2, :cond_87

    move v1, v14

    goto :goto_88

    :cond_87
    move v1, v15

    :goto_88
    move/from16 v21, v1

    .line 933
    .local v21, "windowVisibleChanged":Z
    const/16 v22, 0x0

    .line 934
    .local v22, "redrawNeeded":Z
    iget-object v1, v8, Landroid/view/SurfaceView;->mLocation:[I

    invoke-virtual {v8, v1}, Landroid/view/SurfaceView;->getLocationInSurface([I)V

    .line 935
    iget v1, v8, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    iget-object v2, v8, Landroid/view/SurfaceView;->mLocation:[I

    aget v3, v2, v15

    if-ne v1, v3, :cond_a2

    iget v1, v8, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    aget v2, v2, v14

    if-eq v1, v2, :cond_a0

    goto :goto_a2

    :cond_a0
    move v1, v15

    goto :goto_a3

    :cond_a2
    :goto_a2
    move v1, v14

    :goto_a3
    move/from16 v23, v1

    .line 937
    .local v23, "positionChanged":Z
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v1

    iget-object v2, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-ne v1, v2, :cond_c0

    .line 938
    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v1

    iget-object v2, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-eq v1, v2, :cond_be

    goto :goto_c0

    :cond_be
    move v1, v15

    goto :goto_c1

    :cond_c0
    :goto_c0
    move v1, v14

    :goto_c1
    move/from16 v24, v1

    .line 941
    .local v24, "layoutSizeChanged":Z
    if-nez v19, :cond_d7

    if-nez v16, :cond_d7

    if-nez v20, :cond_d7

    if-nez v17, :cond_d7

    iget-boolean v1, v8, Landroid/view/SurfaceView;->mUseAlpha:Z

    if-eqz v1, :cond_d1

    if-nez v18, :cond_d7

    :cond_d1
    if-nez v21, :cond_d7

    if-nez v23, :cond_d7

    if-eqz v24, :cond_3f0

    .line 944
    :cond_d7
    iget-object v1, v8, Landroid/view/SurfaceView;->mLocation:[I

    invoke-virtual {v8, v1}, Landroid/view/SurfaceView;->getLocationInWindow([I)V

    .line 956
    :try_start_dc
    iget-boolean v1, v8, Landroid/view/SurfaceView;->mRequestedVisible:Z

    iput-boolean v1, v8, Landroid/view/SurfaceView;->mVisible:Z

    move/from16 v25, v1

    .line 957
    .local v25, "visible":Z
    iget-object v1, v8, Landroid/view/SurfaceView;->mLocation:[I

    aget v1, v1, v15

    iput v1, v8, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    .line 958
    iget-object v2, v8, Landroid/view/SurfaceView;->mLocation:[I

    aget v2, v2, v14

    iput v2, v8, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    .line 959
    iput v11, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    .line 960
    iput v12, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    .line 961
    iget v2, v8, Landroid/view/SurfaceView;->mRequestedFormat:I

    iput v2, v8, Landroid/view/SurfaceView;->mFormat:I

    .line 962
    iget-boolean v2, v8, Landroid/view/SurfaceView;->mWindowVisibility:Z

    iput-boolean v2, v8, Landroid/view/SurfaceView;->mLastWindowVisibility:Z

    .line 964
    iget-object v2, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iput v1, v2, Landroid/graphics/Rect;->left:I

    .line 965
    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 966
    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mWindowSpaceLeft:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 967
    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mWindowSpaceTop:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 968
    if-eqz v10, :cond_121

    .line 969
    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {v10, v1}, Landroid/content/res/CompatibilityInfo$Translator;->translateRectInAppWindowToScreen(Landroid/graphics/Rect;)V

    .line 972
    :cond_121
    iget-object v1, v9, Landroid/view/ViewRootImpl;->mWindowAttributes:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, v1, Landroid/view/WindowManager$LayoutParams;->surfaceInsets:Landroid/graphics/Rect;

    move-object v7, v1

    .line 973
    .local v7, "surfaceInsets":Landroid/graphics/Rect;
    iget-object v1, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v2, v7, Landroid/graphics/Rect;->left:I

    iget v3, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 975
    if-eqz v19, :cond_1cc

    .line 976
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iput-object v1, v8, Landroid/view/SurfaceView;->mDeferredDestroySurfaceControl:Landroid/view/SurfaceControl;

    .line 978
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->updateOpaqueFlag()V

    .line 994
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SurfaceView - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/view/ViewRootImpl;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 996
    .local v1, "name":Ljava/lang/String;
    new-instance v2, Landroid/view/SurfaceControl$Builder;

    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    invoke-direct {v2, v3}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    .line 997
    invoke-virtual {v2, v1}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 998
    invoke-virtual {v2, v8}, Landroid/view/SurfaceControl$Builder;->setLocalOwnerView(Landroid/view/View;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget v3, v8, Landroid/view/SurfaceView;->mSurfaceFlags:I

    and-int/lit16 v3, v3, 0x400

    if-eqz v3, :cond_168

    move v3, v14

    goto :goto_169

    :cond_168
    move v3, v15

    .line 999
    :goto_169
    invoke-virtual {v2, v3}, Landroid/view/SurfaceControl$Builder;->setOpaque(Z)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget v3, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v4, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    .line 1000
    invoke-virtual {v2, v3, v4}, Landroid/view/SurfaceControl$Builder;->setBufferSize(II)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget v3, v8, Landroid/view/SurfaceView;->mFormat:I

    .line 1001
    invoke-virtual {v2, v3}, Landroid/view/SurfaceControl$Builder;->setFormat(I)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1002
    invoke-virtual {v9}, Landroid/view/ViewRootImpl;->getBoundsLayer()Landroid/view/SurfaceControl;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget v3, v8, Landroid/view/SurfaceView;->mSurfaceFlags:I

    .line 1003
    invoke-virtual {v2, v3}, Landroid/view/SurfaceControl$Builder;->setFlags(I)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1004
    invoke-virtual {v2, v0}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1005
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v2

    iput-object v2, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 1006
    new-instance v2, Landroid/view/SurfaceControl$Builder;

    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceSession:Landroid/view/SurfaceSession;

    invoke-direct {v2, v3}, Landroid/view/SurfaceControl$Builder;-><init>(Landroid/view/SurfaceSession;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Background for -"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1007
    invoke-virtual {v2, v3}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1008
    invoke-virtual {v2, v8}, Landroid/view/SurfaceControl$Builder;->setLocalOwnerView(Landroid/view/View;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1009
    invoke-virtual {v2, v14}, Landroid/view/SurfaceControl$Builder;->setOpaque(Z)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1010
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Builder;->setColorLayer()Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 1011
    invoke-virtual {v2, v3}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 1012
    invoke-virtual {v2, v0}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    .line 1013
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, v8, Landroid/view/SurfaceView;->mBackgroundControl:Landroid/view/SurfaceControl;

    .end local v1    # "name":Ljava/lang/String;
    goto :goto_1d1

    .line 1015
    :cond_1cc
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-nez v0, :cond_1d1

    .line 1016
    return-void

    .line 1015
    :cond_1d1
    :goto_1d1
    nop

    .line 1019
    const/16 v26, 0x0

    .line 1021
    .local v26, "realSizeChanged":Z
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_1d9
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_1d9} :catch_3e8

    .line 1023
    if-nez v25, :cond_1dd

    move v0, v14

    goto :goto_1de

    :cond_1dd
    move v0, v15

    :goto_1de
    :try_start_1de
    iput-boolean v0, v8, Landroid/view/SurfaceView;->mDrawingStopped:Z
    :try_end_1e0
    .catchall {:try_start_1de .. :try_end_1e0} :catchall_3de

    .line 1033
    if-nez v19, :cond_1f2

    :try_start_1e2
    iget v0, v8, Landroid/view/SurfaceView;->mParentSurfaceGenerationId:I

    iget-object v1, v9, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    .line 1034
    invoke-virtual {v1}, Landroid/view/Surface;->getGenerationId()I

    move-result v1
    :try_end_1ea
    .catchall {:try_start_1e2 .. :try_end_1ea} :catchall_1ed

    if-ne v0, v1, :cond_1f7

    goto :goto_1f2

    .line 1116
    :catchall_1ed
    move-exception v0

    move-object/from16 v27, v7

    goto/16 :goto_3e1

    .line 1035
    :cond_1f2
    :goto_1f2
    :try_start_1f2
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v8, v0}, Landroid/view/SurfaceView;->updateRelativeZ(Landroid/view/SurfaceControl$Transaction;)V

    .line 1037
    :cond_1f7
    iget-object v0, v9, Landroid/view/ViewRootImpl;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->getGenerationId()I

    move-result v0

    iput v0, v8, Landroid/view/SurfaceView;->mParentSurfaceGenerationId:I

    .line 1039
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mViewVisibility:Z
    :try_end_201
    .catchall {:try_start_1f2 .. :try_end_201} :catchall_3de

    if-eqz v0, :cond_20b

    .line 1040
    :try_start_203
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;
    :try_end_20a
    .catchall {:try_start_203 .. :try_end_20a} :catchall_1ed

    goto :goto_212

    .line 1042
    :cond_20b
    :try_start_20b
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Transaction;->hide(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1045
    :goto_212
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;
    :try_end_214
    .catchall {:try_start_20b .. :try_end_214} :catchall_3de

    if-eqz v0, :cond_21d

    .line 1046
    :try_start_216
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfacePackage:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-direct {v8, v0, v1}, Landroid/view/SurfaceView;->reparentSurfacePackage(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControlViewHost$SurfacePackage;)V
    :try_end_21d
    .catchall {:try_start_216 .. :try_end_21d} :catchall_1ed

    .line 1049
    :cond_21d
    :try_start_21d
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v8, v0}, Landroid/view/SurfaceView;->updateBackgroundVisibility(Landroid/view/SurfaceControl$Transaction;)V

    .line 1050
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v8, v0}, Landroid/view/SurfaceView;->updateBackgroundColor(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 1051
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mUseAlpha:Z
    :try_end_229
    .catchall {:try_start_21d .. :try_end_229} :catchall_3de

    if-eqz v0, :cond_234

    .line 1052
    :try_start_22b
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, v13}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1053
    iput v13, v8, Landroid/view/SurfaceView;->mSurfaceAlpha:F

    .line 1064
    :cond_234
    if-nez v20, :cond_256

    if-nez v19, :cond_256

    iget-boolean v0, v8, Landroid/view/SurfaceView;->mRtHandlingPositionUpdates:Z

    if-nez v0, :cond_23d

    goto :goto_256

    .line 1081
    :cond_23d
    if-nez v24, :cond_247

    if-nez v23, :cond_247

    if-eqz v17, :cond_244

    goto :goto_247

    :cond_244
    move-object/from16 v27, v7

    goto :goto_29e

    .line 1082
    :cond_247
    :goto_247
    invoke-virtual {v9}, Landroid/view/ViewRootImpl;->useBLAST()Z

    move-result v0

    if-eqz v0, :cond_253

    .line 1083
    invoke-virtual {v9}, Landroid/view/ViewRootImpl;->setUseBLASTSyncTransaction()V
    :try_end_250
    .catchall {:try_start_22b .. :try_end_250} :catchall_1ed

    move-object/from16 v27, v7

    goto :goto_29e

    .line 1082
    :cond_253
    move-object/from16 v27, v7

    goto :goto_29e

    .line 1065
    :cond_256
    :goto_256
    :try_start_256
    iget-object v2, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1068
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v1, v1

    div-float v6, v0, v1

    iget-object v0, v8, Landroid/view/SurfaceView;->mScreenRect:Landroid/graphics/Rect;

    .line 1069
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I
    :try_end_277
    .catchall {:try_start_256 .. :try_end_277} :catchall_3de

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 1065
    move-object/from16 v1, p0

    move-object/from16 v27, v7

    .end local v7    # "surfaceInsets":Landroid/graphics/Rect;
    .local v27, "surfaceInsets":Landroid/graphics/Rect;
    move v7, v0

    :try_start_27e
    invoke-virtual/range {v1 .. v7}, Landroid/view/SurfaceView;->onSetSurfacePositionAndScaleRT(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;IIFF)V

    .line 1075
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mClipSurfaceToBounds:Z

    if-eqz v0, :cond_293

    iget-object v0, v8, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_293

    .line 1076
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget-object v2, v8, Landroid/view/SurfaceView;->mClipBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    goto :goto_29e

    .line 1078
    :cond_293
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v3, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1085
    :goto_29e
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v2, v8, Landroid/view/SurfaceView;->mCornerRadius:F

    invoke-virtual {v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setCornerRadius(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1086
    if-eqz v20, :cond_2b6

    if-nez v19, :cond_2b6

    .line 1087
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iget v3, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/SurfaceControl$Transaction;->setBufferSize(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1091
    :cond_2b6
    iget-object v0, v8, Landroid/view/SurfaceView;->mTmpTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1092
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->updateScreenMatrixForEmbeddedHierarchy()V

    .line 1094
    if-nez v20, :cond_2c2

    if-eqz v19, :cond_2c4

    .line 1095
    :cond_2c2
    const/16 v22, 0x1

    .line 1098
    :cond_2c4
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iput v15, v0, Landroid/graphics/Rect;->left:I

    .line 1099
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iput v15, v0, Landroid/graphics/Rect;->top:I

    .line 1100
    if-nez v10, :cond_2db

    .line 1101
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 1102
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v1, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    goto :goto_2f3

    .line 1104
    :cond_2db
    iget v0, v10, Landroid/content/res/CompatibilityInfo$Translator;->applicationInvertedScale:F

    .line 1105
    .local v0, "appInvertedScale":F
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 1106
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v2, v8, Landroid/view/SurfaceView;->mSurfaceHeight:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 1109
    .end local v0    # "appInvertedScale":F
    :goto_2f3
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    .line 1110
    .local v0, "surfaceWidth":I
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceFrame:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    .line 1111
    .local v1, "surfaceHeight":I
    iget v2, v8, Landroid/view/SurfaceView;->mLastSurfaceWidth:I

    if-ne v2, v0, :cond_306

    iget v2, v8, Landroid/view/SurfaceView;->mLastSurfaceHeight:I

    if-eq v2, v1, :cond_304

    goto :goto_306

    :cond_304
    move v2, v15

    goto :goto_307

    :cond_306
    :goto_306
    move v2, v14

    :goto_307
    move/from16 v26, v2

    .line 1113
    iput v0, v8, Landroid/view/SurfaceView;->mLastSurfaceWidth:I

    .line 1114
    iput v1, v8, Landroid/view/SurfaceView;->mLastSurfaceHeight:I
    :try_end_30d
    .catchall {:try_start_27e .. :try_end_30d} :catchall_3dc

    .line 1116
    .end local v0    # "surfaceWidth":I
    .end local v1    # "surfaceHeight":I
    :try_start_30d
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_312
    .catch Ljava/lang/Exception; {:try_start_30d .. :try_end_312} :catch_3e8

    .line 1117
    nop

    .line 1120
    if-eqz v25, :cond_31e

    :try_start_315
    iget-boolean v0, v8, Landroid/view/SurfaceView;->mDrawFinished:Z

    if-nez v0, :cond_31e

    move v0, v14

    goto :goto_31f

    .line 1184
    :catchall_31b
    move-exception v0

    goto/16 :goto_3cd

    .line 1120
    :cond_31e
    move v0, v15

    :goto_31f
    or-int v22, v22, v0

    .line 1122
    const/4 v0, 0x0

    .line 1124
    .local v0, "callbacks":[Landroid/view/SurfaceHolder$Callback;
    move/from16 v1, v19

    .line 1125
    .local v1, "surfaceChanged":Z
    iget-boolean v2, v8, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    if-eqz v2, :cond_333

    if-nez v1, :cond_32e

    if-nez v25, :cond_333

    if-eqz v17, :cond_333

    .line 1126
    :cond_32e
    iput-boolean v15, v8, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    .line 1127
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->notifySurfaceDestroyed()V

    .line 1130
    :cond_333
    if-eqz v19, :cond_33c

    .line 1131
    iget-object v2, v8, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v2, v3}, Landroid/view/Surface;->copyFrom(Landroid/view/SurfaceControl;)V

    .line 1134
    :cond_33c
    if-eqz v20, :cond_353

    invoke-virtual/range {p0 .. p0}, Landroid/view/SurfaceView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v3, 0x1a

    if-ge v2, v3, :cond_353

    .line 1141
    iget-object v2, v8, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v2, v3}, Landroid/view/Surface;->createFrom(Landroid/view/SurfaceControl;)V

    .line 1144
    :cond_353
    if-eqz v25, :cond_3bf

    iget-object v2, v8, Landroid/view/SurfaceView;->mSurface:Landroid/view/Surface;

    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-eqz v2, :cond_3bf

    .line 1145
    iget-boolean v2, v8, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    if-nez v2, :cond_37e

    if-nez v1, :cond_365

    if-eqz v17, :cond_37e

    .line 1146
    :cond_365
    iput-boolean v14, v8, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    .line 1147
    iput-boolean v14, v8, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 1150
    if-nez v0, :cond_370

    .line 1151
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v2

    move-object v0, v2

    .line 1153
    :cond_370
    array-length v2, v0

    move v3, v15

    :goto_372
    if-ge v3, v2, :cond_37e

    aget-object v4, v0, v3

    .line 1154
    .local v4, "c":Landroid/view/SurfaceHolder$Callback;
    iget-object v5, v8, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v4, v5}, Landroid/view/SurfaceHolder$Callback;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 1153
    .end local v4    # "c":Landroid/view/SurfaceHolder$Callback;
    add-int/lit8 v3, v3, 0x1

    goto :goto_372

    .line 1157
    :cond_37e
    if-nez v19, :cond_388

    if-nez v16, :cond_388

    if-nez v20, :cond_388

    if-nez v17, :cond_388

    if-eqz v26, :cond_39f

    .line 1162
    :cond_388
    if-nez v0, :cond_38f

    .line 1163
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v2

    move-object v0, v2

    .line 1165
    :cond_38f
    array-length v2, v0

    move v3, v15

    :goto_391
    if-ge v3, v2, :cond_39f

    aget-object v4, v0, v3

    .line 1166
    .restart local v4    # "c":Landroid/view/SurfaceHolder$Callback;
    iget-object v5, v8, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    iget v6, v8, Landroid/view/SurfaceView;->mFormat:I

    invoke-interface {v4, v5, v6, v11, v12}, Landroid/view/SurfaceHolder$Callback;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 1165
    .end local v4    # "c":Landroid/view/SurfaceHolder$Callback;
    add-int/lit8 v3, v3, 0x1

    goto :goto_391

    .line 1169
    :cond_39f
    if-eqz v22, :cond_3bf

    .line 1172
    if-nez v0, :cond_3a8

    .line 1173
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->getSurfaceCallbacks()[Landroid/view/SurfaceHolder$Callback;

    move-result-object v2

    move-object v0, v2

    .line 1176
    :cond_3a8
    iget v2, v8, Landroid/view/SurfaceView;->mPendingReportDraws:I

    add-int/2addr v2, v14

    iput v2, v8, Landroid/view/SurfaceView;->mPendingReportDraws:I

    .line 1177
    invoke-virtual {v9}, Landroid/view/ViewRootImpl;->drawPending()V

    .line 1178
    new-instance v2, Lcom/android/internal/view/SurfaceCallbackHelper;

    new-instance v3, Landroid/view/-$$Lambda$SurfaceView$SyyzxOgxKwZMRgiiTGcRYbOU5JY;

    invoke-direct {v3, v8}, Landroid/view/-$$Lambda$SurfaceView$SyyzxOgxKwZMRgiiTGcRYbOU5JY;-><init>(Landroid/view/SurfaceView;)V

    invoke-direct {v2, v3}, Lcom/android/internal/view/SurfaceCallbackHelper;-><init>(Ljava/lang/Runnable;)V

    .line 1180
    .local v2, "sch":Lcom/android/internal/view/SurfaceCallbackHelper;
    iget-object v3, v8, Landroid/view/SurfaceView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-virtual {v2, v3, v0}, Lcom/android/internal/view/SurfaceCallbackHelper;->dispatchSurfaceRedrawNeededAsync(Landroid/view/SurfaceHolder;[Landroid/view/SurfaceHolder$Callback;)V
    :try_end_3bf
    .catchall {:try_start_315 .. :try_end_3bf} :catchall_31b

    .line 1184
    .end local v0    # "callbacks":[Landroid/view/SurfaceHolder$Callback;
    .end local v1    # "surfaceChanged":Z
    .end local v2    # "sch":Lcom/android/internal/view/SurfaceCallbackHelper;
    :cond_3bf
    :try_start_3bf
    iput-boolean v15, v8, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 1185
    iget-object v0, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_3cc

    iget-boolean v0, v8, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    if-nez v0, :cond_3cc

    .line 1186
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->releaseSurfaces()V

    .line 1191
    .end local v25    # "visible":Z
    .end local v26    # "realSizeChanged":Z
    .end local v27    # "surfaceInsets":Landroid/graphics/Rect;
    :cond_3cc
    goto :goto_3f0

    .line 1184
    .restart local v25    # "visible":Z
    .restart local v26    # "realSizeChanged":Z
    .restart local v27    # "surfaceInsets":Landroid/graphics/Rect;
    :goto_3cd
    iput-boolean v15, v8, Landroid/view/SurfaceView;->mIsCreating:Z

    .line 1185
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v1, :cond_3da

    iget-boolean v1, v8, Landroid/view/SurfaceView;->mSurfaceCreated:Z

    if-nez v1, :cond_3da

    .line 1186
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->releaseSurfaces()V

    .line 1188
    :cond_3da
    nop

    .end local v9    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v10    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v11    # "myWidth":I
    .end local v12    # "myHeight":I
    .end local v13    # "alpha":F
    .end local v16    # "formatChanged":Z
    .end local v17    # "visibleChanged":Z
    .end local v18    # "alphaChanged":Z
    .end local v19    # "creating":Z
    .end local v20    # "sizeChanged":Z
    .end local v21    # "windowVisibleChanged":Z
    .end local v22    # "redrawNeeded":Z
    .end local v23    # "positionChanged":Z
    .end local v24    # "layoutSizeChanged":Z
    .end local p0    # "this":Landroid/view/SurfaceView;
    throw v0

    .line 1116
    .restart local v9    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v10    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v11    # "myWidth":I
    .restart local v12    # "myHeight":I
    .restart local v13    # "alpha":F
    .restart local v16    # "formatChanged":Z
    .restart local v17    # "visibleChanged":Z
    .restart local v18    # "alphaChanged":Z
    .restart local v19    # "creating":Z
    .restart local v20    # "sizeChanged":Z
    .restart local v21    # "windowVisibleChanged":Z
    .restart local v22    # "redrawNeeded":Z
    .restart local v23    # "positionChanged":Z
    .restart local v24    # "layoutSizeChanged":Z
    .restart local p0    # "this":Landroid/view/SurfaceView;
    :catchall_3dc
    move-exception v0

    goto :goto_3e1

    .end local v27    # "surfaceInsets":Landroid/graphics/Rect;
    .restart local v7    # "surfaceInsets":Landroid/graphics/Rect;
    :catchall_3de
    move-exception v0

    move-object/from16 v27, v7

    .end local v7    # "surfaceInsets":Landroid/graphics/Rect;
    .restart local v27    # "surfaceInsets":Landroid/graphics/Rect;
    :goto_3e1
    iget-object v1, v8, Landroid/view/SurfaceView;->mSurfaceLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1117
    nop

    .end local v9    # "viewRoot":Landroid/view/ViewRootImpl;
    .end local v10    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v11    # "myWidth":I
    .end local v12    # "myHeight":I
    .end local v13    # "alpha":F
    .end local v16    # "formatChanged":Z
    .end local v17    # "visibleChanged":Z
    .end local v18    # "alphaChanged":Z
    .end local v19    # "creating":Z
    .end local v20    # "sizeChanged":Z
    .end local v21    # "windowVisibleChanged":Z
    .end local v22    # "redrawNeeded":Z
    .end local v23    # "positionChanged":Z
    .end local v24    # "layoutSizeChanged":Z
    .end local p0    # "this":Landroid/view/SurfaceView;
    throw v0
    :try_end_3e8
    .catch Ljava/lang/Exception; {:try_start_3bf .. :try_end_3e8} :catch_3e8

    .line 1189
    .end local v25    # "visible":Z
    .end local v26    # "realSizeChanged":Z
    .end local v27    # "surfaceInsets":Landroid/graphics/Rect;
    .restart local v9    # "viewRoot":Landroid/view/ViewRootImpl;
    .restart local v10    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .restart local v11    # "myWidth":I
    .restart local v12    # "myHeight":I
    .restart local v13    # "alpha":F
    .restart local v16    # "formatChanged":Z
    .restart local v17    # "visibleChanged":Z
    .restart local v18    # "alphaChanged":Z
    .restart local v19    # "creating":Z
    .restart local v20    # "sizeChanged":Z
    .restart local v21    # "windowVisibleChanged":Z
    .restart local v22    # "redrawNeeded":Z
    .restart local v23    # "positionChanged":Z
    .restart local v24    # "layoutSizeChanged":Z
    .restart local p0    # "this":Landroid/view/SurfaceView;
    :catch_3e8
    move-exception v0

    .line 1190
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "SurfaceView"

    const-string v2, "Exception configuring surface"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1197
    .end local v0    # "ex":Ljava/lang/Exception;
    :cond_3f0
    :goto_3f0
    return-void

    .line 910
    .end local v10    # "translator":Landroid/content/res/CompatibilityInfo$Translator;
    .end local v11    # "myWidth":I
    .end local v12    # "myHeight":I
    .end local v13    # "alpha":F
    .end local v16    # "formatChanged":Z
    .end local v17    # "visibleChanged":Z
    .end local v18    # "alphaChanged":Z
    .end local v19    # "creating":Z
    .end local v20    # "sizeChanged":Z
    .end local v21    # "windowVisibleChanged":Z
    .end local v22    # "redrawNeeded":Z
    .end local v23    # "positionChanged":Z
    .end local v24    # "layoutSizeChanged":Z
    :cond_3f1
    :goto_3f1
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->notifySurfaceDestroyed()V

    .line 911
    invoke-direct/range {p0 .. p0}, Landroid/view/SurfaceView;->releaseSurfaces()V

    .line 912
    return-void
.end method
