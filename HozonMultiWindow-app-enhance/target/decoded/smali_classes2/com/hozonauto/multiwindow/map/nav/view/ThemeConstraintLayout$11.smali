.class Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;
.super Ljava/lang/Object;
.source "ThemeConstraintLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->animteChangeSize()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V
    .locals 0

    .line 688
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    const-string p1, "zzy"

    const-string v0, "onAnimationEnd2,SRSize=11"

    .line 698
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "muitiWindowSrSize"

    const-string v1, "11"

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 700
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;-><init>(ZZ)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    # sr_position_009_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;->sPositionEnd()V
    # sr_position_009_end
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    const-string p1, "zzy"

    const-string v0, "onAnimationStart2,SRSize=10"

    .line 691
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "muitiWindowSrSize"

    const-string v1, "10"

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 693
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;-><init>(ZZ)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method private sPositionEnd()V
    .locals 2
    :try_start_position
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;
    invoke-static {v0, v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->animationEnd(Ljava/lang/Object;Landroid/view/View;)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method
