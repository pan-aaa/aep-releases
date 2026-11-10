.class public abstract Lme/jessyan/rxerrorhandler/handler/ErrorHandleSubscriberOfFlowable;
.super Ljava/lang/Object;
.source "ErrorHandleSubscriberOfFlowable.java"

# interfaces
.implements Lorg/reactivestreams/Subscriber;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/reactivestreams/Subscriber<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mHandlerFactory:Lme/jessyan/rxerrorhandler/handler/ErrorHandlerFactory;


# direct methods
.method public constructor <init>(Lme/jessyan/rxerrorhandler/core/RxErrorHandler;)V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-virtual {p1}, Lme/jessyan/rxerrorhandler/core/RxErrorHandler;->getHandlerFactory()Lme/jessyan/rxerrorhandler/handler/ErrorHandlerFactory;

    move-result-object p1

    iput-object p1, p0, Lme/jessyan/rxerrorhandler/handler/ErrorHandleSubscriberOfFlowable;->mHandlerFactory:Lme/jessyan/rxerrorhandler/handler/ErrorHandlerFactory;

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3
    .param p1    # Ljava/lang/Throwable;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 51
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 54
    iget-object v0, p0, Lme/jessyan/rxerrorhandler/handler/ErrorHandleSubscriberOfFlowable;->mHandlerFactory:Lme/jessyan/rxerrorhandler/handler/ErrorHandlerFactory;

    invoke-virtual {v0, p1}, Lme/jessyan/rxerrorhandler/handler/ErrorHandlerFactory;->handleError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onSubscribe(Lorg/reactivestreams/Subscription;)V
    .registers 2

    return-void
.end method
