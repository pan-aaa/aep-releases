.class Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;
.super Ljava/lang/Object;
.source "HandlerCenterView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V
    .registers 2

    .line 426
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 429
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    if-nez v0, :cond_7

    return-void

    :cond_7
    const v1, 0x7f09014a

    .line 430
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_13

    return-void

    :cond_13
    const/4 v1, 0x0

    .line 432
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1d

    return-void

    .line 434
    :cond_1d
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-nez v0, :cond_26

    return-void

    .line 436
    :cond_26
    invoke-virtual {v0}, Landroid/view/SurfaceView;->setUseAlpha()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 437
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setAlpha(F)V

    return-void
.end method
