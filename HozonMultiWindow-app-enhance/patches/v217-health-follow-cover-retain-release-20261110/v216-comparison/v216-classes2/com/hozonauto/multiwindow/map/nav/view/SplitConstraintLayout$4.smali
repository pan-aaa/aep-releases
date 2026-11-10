.class Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;
.super Ljava/lang/Object;
.source "SplitConstraintLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 2

    .line 266
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 269
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->startCardAnimDown(Landroid/view/View;)V

    .line 270
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    .line 271
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragStartAction:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 272
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    const-string v2, "positionX"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 273
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    const-string v2, "positionY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 275
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/multiwindow/MainActivity;->splitDragStart(FF)V

    .line 277
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v3, v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v0, v2, v3, v1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragStart(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    return-void
.end method
