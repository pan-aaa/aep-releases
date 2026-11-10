.class public Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;
.super Landroid/widget/LinearLayout;
.source "GuidanceTbtFloatingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFloatingView:Landroid/view/View;

.field private mLayoutParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 29
    const-class v0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;

    .line 40
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mContext:Landroid/content/Context;

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->init()V

    return-void
.end method

.method private getFloatingLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_2a

    .line 71
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x3e8

    .line 72
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v1, -0x3

    .line 73
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const v1, 0x40328

    .line 74
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v1, 0x33

    .line 79
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, -0x190

    .line 80
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    const/16 v1, 0x50

    .line 82
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v1, -0x2

    .line 83
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 84
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 86
    :cond_2a
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method private init()V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0f031a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 46
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0f031b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 47
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0f031c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 49
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0051

    .line 50
    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/GuidanceTbtFloatingView;->mFloatingView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 27
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 27
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 27
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 27
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 101
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 107
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    return-void
.end method
