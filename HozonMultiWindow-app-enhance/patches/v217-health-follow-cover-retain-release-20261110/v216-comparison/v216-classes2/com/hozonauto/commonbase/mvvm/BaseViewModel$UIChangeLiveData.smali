.class public final Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;
.super Lcom/hozonauto/commonbase/event/SingleLiveEvent;
.source "BaseViewModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/mvvm/BaseViewModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "UIChangeLiveData"
.end annotation


# instance fields
.field private finishEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private hideLoadMoreEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private hideLoadingEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private onBackPressedEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private showLoadMoreEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private showLoadingEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private startActivityEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hozonauto/commonbase/mvvm/BaseViewModel;)V
    .registers 2

    .line 109
    invoke-direct {p0}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;-><init>()V

    return-void
.end method

.method private createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "TT;>;)",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "TT;>;"
        }
    .end annotation

    if-nez p1, :cond_7

    .line 148
    new-instance p1, Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p1}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;-><init>()V

    :cond_7
    return-object p1
.end method


# virtual methods
.method public getFinishEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->finishEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->finishEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public getHideLoadMoreEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->hideLoadMoreEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->hideLoadMoreEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public getHideLoadingEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->hideLoadingEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->hideLoadingEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public getOnBackPressedEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->onBackPressedEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->onBackPressedEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public getShowLoadMoreEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->showLoadMoreEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->showLoadMoreEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public getShowLoadingEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->showLoadingEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->showLoadingEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public getStartActivityEvent()Lcom/hozonauto/commonbase/event/SingleLiveEvent;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hozonauto/commonbase/event/SingleLiveEvent<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->startActivityEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->createLiveData(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/mvvm/BaseViewModel$UIChangeLiveData;->startActivityEvent:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    return-object v0
.end method

.method public observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
    .registers 3

    .line 155
    invoke-super {p0, p1, p2}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method
