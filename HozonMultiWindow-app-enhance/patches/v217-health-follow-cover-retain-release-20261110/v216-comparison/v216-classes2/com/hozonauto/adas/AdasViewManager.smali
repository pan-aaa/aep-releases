.class public Lcom/hozonauto/adas/AdasViewManager;
.super Ljava/lang/Object;
.source "AdasViewManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/AdasViewManager$AdasViewManagerHolder;
    }
.end annotation


# instance fields
.field private accDistanceLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field private accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

.field private isNaviStatus:Z

.field private mNavLaneRoot:Landroid/view/ViewGroup;

.field private mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/adas/AdasViewManager;
    .registers 1

    .line 48
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager$AdasViewManagerHolder;->access$000()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object v0

    return-object v0
.end method

.method private initWindowManager()V
    .registers 8

    .line 174
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_12

    .line 175
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->windowManager:Landroid/view/WindowManager;

    .line 178
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_2c

    .line 179
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x1a0

    const/16 v3, 0x1a0

    const/16 v4, 0x7e1

    const v5, 0x40728

    const/4 v6, -0x3

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x11

    .line 187
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    :cond_2c
    return-void
.end method

.method private removeAccDistanceView()V
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->windowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isShown()Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "NavLaneViewManager"

    const-string v1, "removeErrorView windowManager != null accView != null accView.isShown()"

    .line 161
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 163
    iput-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    .line 164
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    :cond_26
    return-void
.end method


# virtual methods
.method public accDistanceViewRelease(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 170
    invoke-direct {p0}, Lcom/hozonauto/adas/AdasViewManager;->removeAccDistanceView()V

    return-void
.end method

.method public isNaviStatus()Z
    .registers 2

    .line 97
    iget-boolean v0, p0, Lcom/hozonauto/adas/AdasViewManager;->isNaviStatus:Z

    return v0
.end method

.method public isNeedShowAccDistanceWindow()Z
    .registers 2

    .line 195
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onStop()V
    .registers 2

    .line 100
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    if-eqz v0, :cond_7

    .line 101
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasView;->onStop()V

    :cond_7
    return-void
.end method

.method public removeNavLaneView(Landroid/view/View;)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    if-eqz v0, :cond_16

    if-nez p1, :cond_7

    goto :goto_16

    .line 67
    :cond_7
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_16

    if-eq v0, p1, :cond_16

    .line 69
    iget-object p1, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_16
    :goto_16
    return-void
.end method

.method public setAdasViewRoot(Landroid/view/ViewGroup;)V
    .registers 4

    if-nez p1, :cond_a

    const-string p1, "NavLaneViewManager"

    const-string v0, "setNavLaneRoot navLaneRoot is null"

    .line 80
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 83
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    if-nez v0, :cond_19

    .line 84
    new-instance v0, Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/AdasView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    .line 86
    :cond_19
    iput-object p1, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneRoot:Landroid/view/ViewGroup;

    .line 87
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/AdasViewManager;->removeNavLaneView(Landroid/view/View;)V

    .line 88
    iget-object p1, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneRoot:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public showAccDistanceViewAsWindowManagerModel(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 5

    .line 147
    invoke-direct {p0}, Lcom/hozonauto/adas/AdasViewManager;->initWindowManager()V

    .line 148
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    if-nez v0, :cond_28

    .line 149
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 150
    new-instance v0, Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/adas/view/AccDistanceWindowView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    .line 151
    iget-object v1, p0, Lcom/hozonauto/adas/AdasViewManager;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v0, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    goto :goto_2f

    .line 154
    :cond_28
    iget-object v1, p0, Lcom/hozonauto/adas/AdasViewManager;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v0, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    :goto_2f
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->accDistanceWindowView:Lcom/hozonauto/adas/view/AccDistanceWindowView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method public showAdasFaultDetailDialog()V
    .registers 2

    .line 141
    iget-object v0, p0, Lcom/hozonauto/adas/AdasViewManager;->mNavLaneView:Lcom/hozonauto/adas/view/AdasView;

    if-eqz v0, :cond_7

    .line 142
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AdasView;->showAdasFaultDetailDialog()V

    :cond_7
    return-void
.end method
