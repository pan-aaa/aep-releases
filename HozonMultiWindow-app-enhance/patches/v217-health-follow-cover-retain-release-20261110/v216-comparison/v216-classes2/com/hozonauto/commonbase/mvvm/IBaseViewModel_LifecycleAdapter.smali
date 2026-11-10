.class public Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;
.super Ljava/lang/Object;
.source "IBaseViewModel_LifecycleAdapter.java"

# interfaces
.implements Landroidx/lifecycle/GeneratedAdapter;


# instance fields
.field final mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;)V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    return-void
.end method


# virtual methods
.method public callMethods(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;ZLandroidx/lifecycle/MethodCallsLogger;)V
    .registers 7

    const/4 v0, 0x1

    if-eqz p4, :cond_5

    move v1, v0

    goto :goto_6

    :cond_5
    const/4 v1, 0x0

    :goto_6
    if-eqz p3, :cond_19

    if-eqz v1, :cond_13

    const/4 p3, 0x4

    const-string v0, "onAny"

    .line 21
    invoke-virtual {p4, v0, p3}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p3

    if-eqz p3, :cond_18

    .line 22
    :cond_13
    iget-object p3, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p3, p1, p2}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onAny(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V

    :cond_18
    return-void

    .line 26
    :cond_19
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_2d

    if-eqz v1, :cond_27

    const-string p1, "onCreate"

    .line 27
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 28
    :cond_27
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onCreate()V

    :cond_2c
    return-void

    .line 32
    :cond_2d
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_41

    if-eqz v1, :cond_3b

    const-string p1, "onDestroy"

    .line 33
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 34
    :cond_3b
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onDestroy()V

    :cond_40
    return-void

    .line 38
    :cond_41
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_55

    if-eqz v1, :cond_4f

    const-string p1, "onStart"

    .line 39
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_54

    .line 40
    :cond_4f
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onStart()V

    :cond_54
    return-void

    .line 44
    :cond_55
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_69

    if-eqz v1, :cond_63

    const-string p1, "onStop"

    .line 45
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 46
    :cond_63
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onStop()V

    :cond_68
    return-void

    .line 50
    :cond_69
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_7d

    if-eqz v1, :cond_77

    const-string p1, "onResume"

    .line 51
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_7c

    .line 52
    :cond_77
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onResume()V

    :cond_7c
    return-void

    .line 56
    :cond_7d
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_PAUSE:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_90

    if-eqz v1, :cond_8b

    const-string p1, "onPause"

    .line 57
    invoke-virtual {p4, p1, v0}, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_90

    .line 58
    :cond_8b
    iget-object p1, p0, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel_LifecycleAdapter;->mReceiver:Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseViewModel;->onPause()V

    :cond_90
    return-void
.end method
