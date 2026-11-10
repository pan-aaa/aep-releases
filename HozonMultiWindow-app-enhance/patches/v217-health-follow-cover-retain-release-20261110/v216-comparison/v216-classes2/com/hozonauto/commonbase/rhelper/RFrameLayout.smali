.class public Lcom/hozonauto/commonbase/rhelper/RFrameLayout;
.super Landroid/widget/FrameLayout;
.source "RFrameLayout.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/FrameLayout;",
        "Ljava/lang/Object<",
        "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
        "Lcom/hozonauto/commonbase/rhelper/RFrameLayout;",
        ">;>;"
    }
.end annotation


# instance fields
.field private mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
            "Lcom/hozonauto/commonbase/rhelper/RFrameLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/rhelper/RFrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/RFrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    new-instance p3, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-direct {p3, p1, p0, p2}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/util/AttributeSet;)V

    iput-object p3, p0, Lcom/hozonauto/commonbase/rhelper/RFrameLayout;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    return-void
.end method


# virtual methods
.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 41
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 42
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RFrameLayout;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 17
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 17
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getHelper()Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
            "Lcom/hozonauto/commonbase/rhelper/RFrameLayout;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RFrameLayout;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 17
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .line 47
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 48
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RFrameLayout;->mHelper:Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->onLayout(ZIIII)V

    return-void
.end method
