.class public abstract Lcom/hozonauto/commonbase/base/BaseFragment;
.super Landroidx/fragment/app/Fragment;
.source "BaseFragment.java"

# interfaces
.implements Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V::",
        "Landroidx/viewbinding/ViewBinding;",
        "VM:",
        "Lcom/hozonauto/commonbase/mvvm/BaseViewModel;",
        ">",
        "Landroidx/fragment/app/Fragment;",
        "Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;"
    }
.end annotation


# instance fields
.field protected final TAG:Ljava/lang/String;

.field private mCache:Lcom/hozonauto/commonbase/integration/cache/Cache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/integration/cache/Cache<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 47
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ALA_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v1, Lcom/hozonauto/commonbase/base/BaseFragment;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseFragment;->TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected initViewBinding()V
    .registers 1

    .line 99
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseFragment;->initViewMode()Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    return-void
.end method

.method protected initViewMode()Lcom/hozonauto/commonbase/mvvm/BaseViewModel;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVM;"
        }
    .end annotation

    .line 104
    const-class v0, Lcom/hozonauto/commonbase/base/BaseFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 105
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v1, :cond_16

    .line 106
    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Class;

    goto :goto_18

    .line 109
    :cond_16
    const-class v0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    .line 111
    :goto_18
    invoke-static {p0}, Landroidx/lifecycle/ViewModelProviders;->of(Landroidx/fragment/app/Fragment;)Landroidx/lifecycle/ViewModelProvider;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    return-object v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .registers 2

    .line 72
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseFragment;->TAG:Ljava/lang/String;

    const-string v1, "runflow initView  create fragment: "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-interface {p0, p1, p2, p3}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->initView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDetach()V
    .registers 1

    .line 117
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 86
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 88
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseFragment;->initViewBinding()V

    .line 90
    invoke-interface {p0}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->initData()V

    .line 92
    invoke-interface {p0}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->initViewState()V

    return-void
.end method

.method public declared-synchronized provideCache()Lcom/hozonauto/commonbase/integration/cache/Cache;
    .registers 3
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/integration/cache/Cache<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 63
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseFragment;->mCache:Lcom/hozonauto/commonbase/integration/cache/Cache;

    if-nez v0, :cond_19

    .line 65
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ArmsUtils;->obtainAppComponentFromContext(Landroid/content/Context;)Lcom/hozonauto/commonbase/di/component/AppComponent;

    move-result-object v0

    invoke-interface {v0}, Lcom/hozonauto/commonbase/di/component/AppComponent;->cacheFactory()Lcom/hozonauto/commonbase/integration/cache/Cache$Factory;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/commonbase/integration/cache/CacheType;->FRAGMENT_CACHE:Lcom/hozonauto/commonbase/integration/cache/CacheType;

    invoke-interface {v0, v1}, Lcom/hozonauto/commonbase/integration/cache/Cache$Factory;->build(Lcom/hozonauto/commonbase/integration/cache/CacheType;)Lcom/hozonauto/commonbase/integration/cache/Cache;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseFragment;->mCache:Lcom/hozonauto/commonbase/integration/cache/Cache;

    .line 67
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseFragment;->mCache:Lcom/hozonauto/commonbase/integration/cache/Cache;
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    monitor-exit p0

    return-object v0

    :catchall_1d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public useEventBus()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
