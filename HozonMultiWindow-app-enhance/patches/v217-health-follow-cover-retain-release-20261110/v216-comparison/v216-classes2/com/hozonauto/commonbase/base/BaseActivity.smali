.class public abstract Lcom/hozonauto/commonbase/base/BaseActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "BaseActivity.java"

# interfaces
.implements Lcom/hozonauto/commonbase/mvvm/IBaseView;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V::",
        "Landroidx/viewbinding/ViewBinding;",
        "VM:",
        "Lcom/hozonauto/commonbase/mvvm/BaseViewModel;",
        ">",
        "Landroidx/fragment/app/FragmentActivity;",
        "Lcom/hozonauto/commonbase/mvvm/IBaseView;"
    }
.end annotation


# instance fields
.field protected final TAG:Ljava/lang/String;

.field protected mBinding:Landroidx/viewbinding/ViewBinding;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field protected mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TVM;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    .line 51
    const-class v0, Lcom/hozonauto/commonbase/base/BaseActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method private initViewDataBinding(Landroid/os/Bundle;)V
    .registers 2

    .line 93
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/commonbase/base/BaseActivity;->onCreateViewBinding(Landroid/view/LayoutInflater;)Landroidx/viewbinding/ViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mBinding:Landroidx/viewbinding/ViewBinding;

    .line 94
    invoke-interface {p1}, Landroidx/viewbinding/ViewBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 95
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseActivity;->initStatusBar()V

    .line 96
    invoke-direct {p0}, Lcom/hozonauto/commonbase/base/BaseActivity;->initViewMode()Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    return-void
.end method

.method private initViewMode()Lcom/hozonauto/commonbase/mvvm/BaseViewModel;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVM;"
        }
    .end annotation

    .line 105
    const-class v0, Lcom/hozonauto/commonbase/base/BaseActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 106
    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v1, :cond_16

    .line 107
    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Class;

    goto :goto_18

    .line 110
    :cond_16
    const-class v0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    .line 112
    :goto_18
    invoke-static {p0}, Landroidx/lifecycle/ViewModelProviders;->of(Landroidx/fragment/app/FragmentActivity;)Landroidx/lifecycle/ViewModelProvider;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    return-object v0
.end method


# virtual methods
.method protected hideLoadMore()V
    .registers 1

    return-void
.end method

.method protected hideLoading()V
    .registers 1

    return-void
.end method

.method protected initStatusBar()V
    .registers 3

    const v0, 0x1010433

    const/4 v1, 0x0

    .line 100
    invoke-static {p0, v0, v1}, Lcom/hozonauto/commonbase/utils/StatusBarUtil;->setColor(Landroid/app/Activity;II)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 74
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 76
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-interface {p0}, Lcom/hozonauto/commonbase/mvvm/IBaseView;->initParam()V

    .line 80
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/base/BaseActivity;->initViewDataBinding(Landroid/os/Bundle;)V

    .line 82
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseActivity;->registorUIChangeLiveDataCallBack()V

    .line 84
    invoke-interface {p0}, Lcom/hozonauto/commonbase/mvvm/IBaseView;->initData()V

    .line 86
    invoke-interface {p0}, Lcom/hozonauto/commonbase/mvvm/IBaseView;->initViewObservable()V

    return-void
.end method

.method protected abstract onCreateViewBinding(Landroid/view/LayoutInflater;)Landroidx/viewbinding/ViewBinding;
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/LayoutInflater;",
            ")TV;"
        }
    .end annotation
.end method

.method protected registorUIChangeLiveDataCallBack()V
    .registers 3

    .line 118
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getShowLoadingEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$1;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 124
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getShowLoadMoreEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$2;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 131
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getHideLoadingEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$3;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$3;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 137
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getHideLoadMoreEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$4;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$4;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 144
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getStartActivityEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$5;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$5;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 153
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getFinishEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$6;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$6;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 160
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseActivity;->mViewModel:Lcom/hozonauto/commonbase/mvvm/BaseViewModel;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel;->getBaseLiveData()Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->getOnBackPressedEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/base/BaseActivity$7;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/base/BaseActivity$7;-><init>(Lcom/hozonauto/commonbase/base/BaseActivity;)V

    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method protected showLoadMore(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method protected showLoading(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public startActivity(Ljava/lang/Class;Landroid/os/Bundle;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 187
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p2, :cond_a

    .line 189
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 191
    :cond_a
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
