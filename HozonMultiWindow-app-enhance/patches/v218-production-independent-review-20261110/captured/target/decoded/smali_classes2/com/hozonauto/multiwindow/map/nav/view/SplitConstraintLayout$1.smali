.class Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;
.super Ljava/lang/Object;
.source "SplitConstraintLayout.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field final synthetic val$cardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;->val$cardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageChanged(I)V
    .locals 6

    .line 74
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Z

    move-result v0

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageChanged:page:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " srSmallSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onPageChanged"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    .line 78
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;->val$cardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    .line 79
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tbtLayout.isVisible="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v1

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v2

    if-nez v0, :cond_1

    if-eq p1, v3, :cond_2

    :cond_1
    const/16 v4, 0x8

    if-ne v0, v4, :cond_3

    if-nez p1, :cond_3

    :cond_2
    move v1, v3

    :cond_3
    invoke-virtual {v2, v1, v3}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateTrafficLightNeedShow(ZZ)V

    .line 81
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;->val$cardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    const v2, 0x7f0704d7

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    if-nez v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    .line 83
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->removeHideMessage()V

    goto :goto_2

    :cond_4
    if-eqz v0, :cond_7

    if-eq p1, v3, :cond_7

    .line 85
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->removeHideMessage()V

    goto :goto_2

    .line 88
    :cond_5
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    if-nez p1, :cond_6

    move v2, v3

    goto :goto_1

    :cond_6
    move v2, v1

    :goto_1
    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateTrafficLightNeedShow(ZZ)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;->val$cardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f0704fb

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    if-eq p1, v3, :cond_7

    .line 91
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->removeHideMessage()V

    :cond_7
    :goto_2
    return-void
.end method
