.class public interface abstract Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;
.super Ljava/lang/Object;
.source "IBaseFragmentView.java"


# virtual methods
.method public abstract initData()V
.end method

.method public abstract initView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract initViewState()V
.end method

.method public abstract provideCache()Lcom/hozonauto/commonbase/integration/cache/Cache;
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
.end method

.method public abstract setupFragmentComponent(Lcom/hozonauto/commonbase/di/component/AppComponent;)V
    .param p1    # Lcom/hozonauto/commonbase/di/component/AppComponent;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract useEventBus()Z
.end method
