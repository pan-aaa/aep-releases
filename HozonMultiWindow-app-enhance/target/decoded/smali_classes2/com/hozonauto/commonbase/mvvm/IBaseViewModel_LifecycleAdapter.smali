.class public Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;
.super Ljava/lang/Object;
.source "IBaseViewModel_LifecycleAdapter.java"

# interfaces
.implements Landroidx/lifecycle/GeneratedAdapter;


# instance fields
.field final mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    return-void
.end method


# virtual methods
.method public callMethods(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;ZLandroidx/lifecycle/MethodCallsLogger;)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p4, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz p3, :cond_3

    if-eqz v1, :cond_1

    const/4 p3, 0x4

    const-string v0, "onAny"

    .line 21
    invoke-virtual {p4, v0, p3}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 22
    :cond_1
    iget-object p3, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p3, p1, p2}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onAny(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V

    :cond_2
    return-void

    .line 26
    :cond_3
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_6

    if-eqz v1, :cond_4

    const-string p1, "onCreate"

    .line 27
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 28
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onCreate()V

    :cond_5
    return-void

    .line 32
    :cond_6
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_9

    if-eqz v1, :cond_7

    const-string p1, "onDestroy"

    .line 33
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 34
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onDestroy()V

    :cond_8
    return-void

    .line 38
    :cond_9
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_c

    if-eqz v1, :cond_a

    const-string p1, "onStart"

    .line 39
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 40
    :cond_a
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onStart()V

    :cond_b
    return-void

    .line 44
    :cond_c
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_f

    if-eqz v1, :cond_d

    const-string p1, "onStop"

    .line 45
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 46
    :cond_d
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onStop()V

    :cond_e
    return-void

    .line 50
    :cond_f
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_12

    if-eqz v1, :cond_10

    const-string p1, "onResume"

    .line 51
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 52
    :cond_10
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onResume()V

    :cond_11
    return-void

    .line 56
    :cond_12
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_PAUSE:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_14

    if-eqz v1, :cond_13

    const-string p1, "onPause"

    .line 57
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 58
    :cond_13
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onPause()V

    :cond_14
    return-void
.end method
