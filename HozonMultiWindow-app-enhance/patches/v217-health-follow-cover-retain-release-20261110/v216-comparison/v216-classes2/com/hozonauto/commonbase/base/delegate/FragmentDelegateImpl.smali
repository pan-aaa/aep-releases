.class public Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;
.super Ljava/lang/Object;
.source "FragmentDelegateImpl.java"

# interfaces
.implements Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;


# instance fields
.field private iFragment:Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

.field private mFragment:Landroidx/fragment/app/Fragment;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p2, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->mFragment:Landroidx/fragment/app/Fragment;

    .line 45
    check-cast p2, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    iput-object p2, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->iFragment:Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    return-void
.end method


# virtual methods
.method public isAdded()Z
    .registers 2

    .line 121
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->mFragment:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public onActivityCreate(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 55
    iget-object p1, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->iFragment:Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->useEventBus()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 57
    invoke-static {}, Lcom/hozonauto/commonbase/integration/EventBusManager;->getInstance()Lcom/hozonauto/commonbase/integration/EventBusManager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->mFragment:Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/integration/EventBusManager;->register(Ljava/lang/Object;)V

    .line 59
    :cond_11
    iget-object p1, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->iFragment:Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->mFragment:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ArmsUtils;->obtainAppComponentFromContext(Landroid/content/Context;)Lcom/hozonauto/commonbase/di/component/AppComponent;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->setupFragmentComponent(Lcom/hozonauto/commonbase/di/component/AppComponent;)V

    return-void
.end method

.method public onCreateView(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->iFragment:Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    if-eqz v0, :cond_13

    invoke-interface {v0}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->useEventBus()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 104
    invoke-static {}, Lcom/hozonauto/commonbase/integration/EventBusManager;->getInstance()Lcom/hozonauto/commonbase/integration/EventBusManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->mFragment:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/integration/EventBusManager;->unregister(Ljava/lang/Object;)V

    :cond_13
    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->mFragment:Landroidx/fragment/app/Fragment;

    .line 108
    iput-object v0, p0, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;->iFragment:Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    return-void
.end method

.method public onDestroyView()V
    .registers 1

    return-void
.end method

.method public onDetach()V
    .registers 1

    return-void
.end method

.method public onPause()V
    .registers 1

    return-void
.end method

.method public onResume()V
    .registers 1

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public onStart()V
    .registers 1

    return-void
.end method

.method public onStop()V
    .registers 1

    return-void
.end method
