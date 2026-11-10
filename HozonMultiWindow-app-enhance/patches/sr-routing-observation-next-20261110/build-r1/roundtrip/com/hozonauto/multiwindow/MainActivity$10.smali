.class Lcom/hozonauto/multiwindow/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity;->initUnity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/MainActivity;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;)V
    .registers 2

    .line 911
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$10;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static sRouteDispatched(Ljava/lang/Runnable;I)V
    .registers 3

    :try_start_0
    invoke-static {p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->dispatched(Ljava/lang/Runnable;I)V

    return-void
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4} :catch_4

    :catch_4
    move-exception v0

    return-void
.end method

.method private static sRoutePoint(II)V
    .registers 3

    :try_start_0
    invoke-static {p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->point(II)V

    return-void
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4} :catch_4

    :catch_4
    move-exception v0

    return-void
.end method

.method private static sRouteWrap(Ljava/lang/Runnable;Ljava/lang/Object;III)Ljava/lang/Runnable;
    .registers 6

    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->wrap(Ljava/lang/Runnable;Ljava/lang/Object;III)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    move-exception v0

    return-object p0
.end method


# virtual methods
.method public synthetic lambda$onSrCardSwitch$0$MainActivity$10(Z)V
    .registers 8

    const/16 v0, 0x25

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    .line 916
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->hasFault()Z

    move-result v0

    const/16 v5, 0x14

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    .line 917
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSrCardSwitch-hasFault:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiMainActivity"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_c0

    .line 920
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z

    move-result v0

    const/16 v5, 0x15

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    const/4 v1, 0x1

    if-eqz v0, :cond_4c

    .line 921
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$10;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewHide(Z)V

    const/16 v5, 0x24

    invoke-static {v5, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    goto :goto_c0

    .line 922
    :cond_4c
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    const/16 v5, 0x16

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    if-eqz v0, :cond_c0

    .line 923
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$10;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const v3, 0x7f0902d5

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->view(Ljava/lang/Object;)V

    if-nez v0, :cond_71

    const/16 v5, 0x65

    const/4 v0, -0x1

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    return-void

    .line 926
    :cond_71
    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity$10;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean v3, v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    if-nez v3, :cond_88

    .line 927
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_88

    move v0, v1

    goto :goto_89

    :cond_88
    move v0, v4

    .line 932
    :goto_89
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSrCardSwitch index="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 933
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity$10;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    const/16 v5, 0x18

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    if-eqz p1, :cond_c0

    .line 935
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/commonbase/bean/AutoChangeCardSizeBean;

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/bean/AutoChangeCardSizeBean;-><init>(Z)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_c0
    :goto_c0
    const/16 v5, 0x66

    const/4 v0, -0x1

    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRoutePoint(II)V

    return-void
.end method

.method public onSrCardSwitch(Z)V
    .registers 6

    const/16 v0, 0x12

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    .line 915
    new-instance v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$10$GAFY3Xj_8m2ETX1xQeS7_92L4B8;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$10$GAFY3Xj_8m2ETX1xQeS7_92L4B8;-><init>(Lcom/hozonauto/multiwindow/MainActivity$10;Z)V

    const/4 v1, 0x1

    const/4 v2, -0x1

    invoke-static {v0, p0, v1, p1, v2}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRouteWrap(Ljava/lang/Runnable;Ljava/lang/Object;III)Ljava/lang/Runnable;

    move-result-object v0

    :try_start_10
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_18

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRouteDispatched(Ljava/lang/Runnable;I)V

    goto :goto_1e

    :catchall_18
    move-exception v3

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/MainActivity$10;->sRouteDispatched(Ljava/lang/Runnable;I)V

    throw v3

    :goto_1e
    const/16 v0, 0x13

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V

    return-void
.end method
