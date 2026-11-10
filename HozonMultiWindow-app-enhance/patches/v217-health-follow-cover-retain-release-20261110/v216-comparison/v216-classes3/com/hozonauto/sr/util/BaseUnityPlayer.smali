.class public Lcom/hozonauto/sr/util/BaseUnityPlayer;
.super Lcom/unity3d/player/UnityPlayer;
.source "BaseUnityPlayer.java"


# instance fields
.field private final mUnityReceiver:Lcom/hozonauto/sr/util/UnityBroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V
    .registers 4

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V

    .line 18
    new-instance p2, Lcom/hozonauto/sr/util/UnityBroadcastReceiver;

    invoke-direct {p2}, Lcom/hozonauto/sr/util/UnityBroadcastReceiver;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/sr/util/BaseUnityPlayer;->mUnityReceiver:Lcom/hozonauto/sr/util/UnityBroadcastReceiver;

    .line 19
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "UNITY_DEBUG_SWITCH"

    .line 21
    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 22
    iget-object v0, p0, Lcom/hozonauto/sr/util/BaseUnityPlayer;->mUnityReceiver:Lcom/hozonauto/sr/util/UnityBroadcastReceiver;

    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 4

    const-string v0, "BaseUnityPlayer===>"

    const-string v1, "addView"

    .line 27
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 11
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 11
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 11
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public unRegisterUnityReceiver(Landroid/content/Context;)V
    .registers 4

    .line 36
    iget-object v0, p0, Lcom/hozonauto/sr/util/BaseUnityPlayer;->mUnityReceiver:Lcom/hozonauto/sr/util/UnityBroadcastReceiver;

    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    const-string v0, "BaseUnityPlayer===>"

    const-string v1, "go to unRegisterUnityReceiver"

    .line 37
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    iget-object v1, p0, Lcom/hozonauto/sr/util/BaseUnityPlayer;->mUnityReceiver:Lcom/hozonauto/sr/util/UnityBroadcastReceiver;

    invoke-virtual {p1, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const-string p1, "has unRegisterUnityReceiver"

    .line 39
    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_17
    return-void
.end method
