.class public abstract Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "RxAppCompatDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/appcompat/app/AppCompatDialogFragment;",
        "Ljava/lang/Object<",
        "Lcom/trello/rxlifecycle4/android/FragmentEvent;",
        ">;"
    }
.end annotation


# instance fields
.field private final lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/BehaviorSubject<",
            "Lcom/trello/rxlifecycle4/android/FragmentEvent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    .line 36
    invoke-static {}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->create()Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    move-result-object v0

    iput-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    return-void
.end method


# virtual methods
.method public onAttach(Landroid/app/Activity;)V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 62
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/app/Activity;)V

    .line 63
    iget-object p1, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v0, Lcom/trello/rxlifecycle4/android/FragmentEvent;->ATTACH:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 69
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 70
    iget-object p1, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v0, Lcom/trello/rxlifecycle4/android/FragmentEvent;->CREATE:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 119
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onDestroyView()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 111
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->DESTROY_VIEW:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 112
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDestroyView()V

    return-void
.end method

.method public onDetach()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->DETACH:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 126
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDetach()V

    return-void
.end method

.method public onPause()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->PAUSE:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 98
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 90
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 91
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->RESUME:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onStart()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 83
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    .line 84
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->START:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onStop()V
    .registers 3
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle4/android/FragmentEvent;->STOP:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 105
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    .line 76
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 77
    iget-object p1, p0, Lcom/trello/rxlifecycle4/components/support/RxAppCompatDialogFragment;->lifecycleSubject:Lio/reactivex/rxjava3/subjects/BehaviorSubject;

    sget-object p2, Lcom/trello/rxlifecycle4/android/FragmentEvent;->CREATE_VIEW:Lcom/trello/rxlifecycle4/android/FragmentEvent;

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method
