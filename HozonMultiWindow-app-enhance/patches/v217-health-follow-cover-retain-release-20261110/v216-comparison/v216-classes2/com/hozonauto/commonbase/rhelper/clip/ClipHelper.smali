.class public Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;
.super Ljava/lang/Object;
.source "ClipHelper.java"


# instance fields
.field protected DST_OUT_MODE:Landroid/graphics/PorterDuffXfermode;

.field private final clipPaint:Landroid/graphics/Paint;

.field private final clipPath:Landroid/graphics/Path;

.field private clipPathManager:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;

.field private mClipLayout:Z

.field private mView:Landroid/view/View;

.field private final rectView:Landroid/graphics/Path;

.field private requestShapeUpdate:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    .line 23
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->DST_OUT_MODE:Landroid/graphics/PorterDuffXfermode;

    .line 24
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    .line 25
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPath:Landroid/graphics/Path;

    .line 26
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->rectView:Landroid/graphics/Path;

    .line 28
    new-instance v0, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPathManager:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;

    .line 30
    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->requestShapeUpdate:Z

    .line 36
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 37
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    const v1, -0xffff01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 38
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private calculateLayout(II)V
    .registers 10

    .line 93
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->rectView:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 94
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->rectView:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v4, v0, v2

    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float v5, v0, v2

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    if-lez p1, :cond_75

    if-lez p2, :cond_75

    .line 97
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPathManager:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->setupClipLayout(II)V

    .line 98
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 99
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPathManager:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->getClipPath()Landroid/graphics/Path;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 102
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1b

    if-le p1, p2, :cond_4e

    .line 103
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->rectView:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPath:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 107
    :cond_4e
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x15

    if-lt p1, p2, :cond_75

    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->getElevation(Landroid/view/View;)F

    move-result p1

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_75

    .line 109
    :try_start_61
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getOutlineProvider()Landroid/view/ViewOutlineProvider;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_70} :catch_71

    goto :goto_75

    :catch_71
    move-exception p1

    .line 111
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 116
    :cond_75
    :goto_75
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void
.end method


# virtual methods
.method public canClip()Z
    .registers 2

    .line 137
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->mClipLayout:Z

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 68
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->canClip()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 70
    :cond_7
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->requestShapeUpdate:Z

    if-eqz v0, :cond_19

    .line 71
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->calculateLayout(II)V

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->requestShapeUpdate:Z

    .line 74
    :cond_19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-gt v0, v1, :cond_27

    .line 75
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_2e

    .line 77
    :cond_27
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->rectView:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 80
    :goto_2e
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt p1, v1, :cond_3b

    .line 81
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_3b
    return-void
.end method

.method public getView()Landroid/view/View;
    .registers 2

    .line 128
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->mView:Landroid/view/View;

    return-object v0
.end method

.method public initClip(Landroid/view/View;ZLcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;)V
    .registers 5

    .line 51
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->mView:Landroid/view/View;

    .line 52
    iput-boolean p2, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->mClipLayout:Z

    .line 53
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->canClip()Z

    move-result p1

    if-nez p1, :cond_b

    return-void

    .line 55
    :cond_b
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 56
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 58
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->DST_OUT_MODE:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 59
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 61
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->clipPathManager:Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;

    invoke-virtual {p1, p3}, Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager;->setClipPathCreator(Lcom/hozonauto/commonbase/rhelper/clip/ClipPathManager$ClipPathCreator;)V

    .line 62
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->requestShapeUpdate()V

    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 6

    .line 87
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->canClip()Z

    move-result p2

    if-nez p2, :cond_7

    return-void

    :cond_7
    if-eqz p1, :cond_c

    .line 88
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->requestShapeUpdate()V

    :cond_c
    return-void
.end method

.method public requestShapeUpdate()V
    .registers 2

    const/4 v0, 0x1

    .line 123
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->requestShapeUpdate:Z

    .line 124
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/clip/ClipHelper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method
