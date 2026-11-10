.class public Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;
.super Landroid/widget/TextView;
.source "FullScreenMaskView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;
    }
.end annotation


# instance fields
.field private mReceiver:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 20
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 30
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;->init()V

    return-void
.end method

.method private init()V
    .registers 1

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 4

    .line 39
    invoke-super {p0}, Landroid/widget/TextView;->onAttachedToWindow()V

    .line 40
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$1;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;->mReceiver:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;

    .line 41
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.hozonauto.launcher.fullscreen.change"

    .line 42
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;->mReceiver:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 54
    invoke-super {p0, p1}, Landroid/widget/TextView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 55
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f07025f

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 48
    invoke-super {p0}, Landroid/widget/TextView;->onDetachedFromWindow()V

    .line 49
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView;->mReceiver:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenMaskView$FullSceenBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
