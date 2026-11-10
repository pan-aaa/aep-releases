.class public Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "FragmentLifecycleForRxLifecycle.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method

.method private obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/Fragment;",
            ")",
            "Lio/reactivex/subjects/Subject<",
            "Lcom/trello/rxlifecycle4/android/FragmentEvent;",
            ">;"
        }
    .end annotation

    .line 119
    check-cast p1, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    invoke-interface {p1}, Lcom/hozonauto/commonbase/integration/lifecycle/Lifecycleable;->provideLifecycleSubject()Lio/reactivex/subjects/Subject;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .registers 4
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

    .line 50
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 51
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->ATTACH:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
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

    .line 57
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 58
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->CREATE:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 106
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 107
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 113
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 114
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->DETACH:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentPaused(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 85
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 86
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->PAUSE:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentResumed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 78
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 79
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->RESUME:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentStarted(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 71
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 72
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->START:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentStopped(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 92
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 93
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->STOP:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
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

    .line 64
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 65
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->CREATE_VIEW:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public onFragmentViewDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .registers 3

    .line 99
    instance-of p1, p2, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleable;

    if-eqz p1, :cond_d

    .line 100
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/integration/lifecycle/FragmentLifecycleForRxLifecycle;->obtainSubject(Landroidx/fragment/app/Fragment;)Lio/reactivex/subjects/Subject;

    move-result-object p1

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->DESTROY_VIEW:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-interface {p1, p2}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method
