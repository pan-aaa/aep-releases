.class public Lcom/hozonauto/commonbase/integration/FragmentLifecycle;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "FragmentLifecycle.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method

.method private fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;
    .registers 3

    .line 154
    instance-of v0, p1, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    if-eqz v0, :cond_17

    .line 155
    check-cast p1, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->getCacheFromFragment(Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;)Lcom/hozonauto/commonbase/integration/cache/Cache;

    move-result-object p1

    const-string v0, "FRAGMENT_DELEGATE"

    .line 156
    invoke-static {v0}, Lcom/hozonauto/commonbase/integration/cache/IntelligentCache;->getKeyOfKeep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/hozonauto/commonbase/integration/cache/Cache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    return-object p1

    :cond_17
    const/4 p1, 0x0

    return-object p1
.end method

.method private getCacheFromFragment(Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;)Lcom/hozonauto/commonbase/integration/cache/Cache;
    .registers 5
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;",
            ")",
            "Lcom/hozonauto/commonbase/integration/cache/Cache<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 163
    invoke-interface {p1}, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;->provideCache()Lcom/hozonauto/commonbase/integration/cache/Cache;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 164
    const-class v1, Lcom/hozonauto/commonbase/integration/cache/Cache;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "%s cannot be null on Fragment"

    invoke-static {p1, v1, v0}, Lcom/hozonauto/commonbase/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method public onFragmentActivityCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .registers 4
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 83
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 85
    invoke-interface {p1, p3}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onActivityCreate(Landroid/os/Bundle;)V

    :cond_9
    return-void
.end method

.method public onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .registers 6
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 52
    instance-of v0, p2, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    if-eqz v0, :cond_29

    .line 53
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 54
    invoke-interface {v0}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->isAdded()Z

    move-result v1

    if-nez v1, :cond_26

    .line 55
    :cond_10
    move-object v0, p2

    check-cast v0, Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->getCacheFromFragment(Lcom/hozonauto/commonbase/mvvm/IBaseFragmentView;)Lcom/hozonauto/commonbase/integration/cache/Cache;

    move-result-object v0

    .line 56
    new-instance v1, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;

    invoke-direct {v1, p1, p2}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegateImpl;-><init>(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    const-string p1, "FRAGMENT_DELEGATE"

    .line 59
    invoke-static {p1}, Lcom/hozonauto/commonbase/integration/cache/IntelligentCache;->getKeyOfKeep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Lcom/hozonauto/commonbase/integration/cache/Cache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 61
    :cond_26
    invoke-interface {v0, p3}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onAttach(Landroid/content/Context;)V

    :cond_29
    return-void
.end method

.method public onFragmentCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .registers 4
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 69
    invoke-interface {p1, p3}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onCreate(Landroid/os/Bundle;)V

    :cond_9
    return-void
.end method

.method public onFragmentDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 139
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 141
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onDestroy()V

    :cond_9
    return-void
.end method

.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 147
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 149
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onDetach()V

    :cond_9
    return-void
.end method

.method public onFragmentPaused(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 107
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 109
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onPause()V

    :cond_9
    return-void
.end method

.method public onFragmentResumed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 99
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 101
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onResume()V

    :cond_9
    return-void
.end method

.method public onFragmentSaveInstanceState(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .registers 4
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 123
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 125
    invoke-interface {p1, p3}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onSaveInstanceState(Landroid/os/Bundle;)V

    :cond_9
    return-void
.end method

.method public onFragmentStarted(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 91
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 93
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onStart()V

    :cond_9
    return-void
.end method

.method public onFragmentStopped(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 115
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 117
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onStop()V

    :cond_9
    return-void
.end method

.method public onFragmentViewCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V
    .registers 5
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 75
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 77
    invoke-interface {p1, p3, p4}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onCreateView(Landroid/view/View;Landroid/os/Bundle;)V

    :cond_9
    return-void
.end method

.method public onFragmentViewDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3
    .param p1    # Landroidx/fragment/app/FragmentManager;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/fragment/app/Fragment;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 131
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/FragmentLifecycle;->fetchFragmentDelegate(Landroidx/fragment/app/Fragment;)Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 133
    invoke-interface {p1}, Lcom/hozonauto/commonbase/base/delegate/FragmentDelegate;->onDestroyView()V

    :cond_9
    return-void
.end method
