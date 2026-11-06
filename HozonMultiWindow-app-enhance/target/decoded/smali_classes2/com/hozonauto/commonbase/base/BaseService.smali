.class public abstract Lcom/hozonauto/commonbase/base/BaseService;
.super Landroid/app/Service;
.source "BaseService.java"


# instance fields
.field protected mCompositeDisposable:Lio/reactivex/disposables/CompositeDisposable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 35
    const-class v0, Lcom/hozonauto/commonbase/base/BaseService;

    return-void
.end method


# virtual methods
.method public abstract init()V
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 46
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 47
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseService;->useEventBus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-static {}, Lcom/hozonauto/commonbase/integration/EventBusManager;->getInstance()Lcom/hozonauto/commonbase/integration/EventBusManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/integration/EventBusManager;->register(Ljava/lang/Object;)V

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseService;->init()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 55
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 56
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseService;->useEventBus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    invoke-static {}, Lcom/hozonauto/commonbase/integration/EventBusManager;->getInstance()Lcom/hozonauto/commonbase/integration/EventBusManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/integration/EventBusManager;->unregister(Ljava/lang/Object;)V

    .line 59
    :cond_0
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/base/BaseService;->unDispose()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/hozonauto/commonbase/base/BaseService;->mCompositeDisposable:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method protected unDispose()V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/hozonauto/commonbase/base/BaseService;->mCompositeDisposable:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    :cond_0
    return-void
.end method

.method public useEventBus()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
