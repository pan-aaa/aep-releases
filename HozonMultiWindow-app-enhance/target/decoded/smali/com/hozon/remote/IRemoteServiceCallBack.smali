.class public interface abstract Lcom/hozon/remote/IRemoteServiceCallBack;
.super Ljava/lang/Object;
.source "IRemoteServiceCallBack.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/remote/IRemoteServiceCallBack$Stub;,
        Lcom/hozon/remote/IRemoteServiceCallBack$Default;
    }
.end annotation


# virtual methods
.method public abstract init(Ljava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lremote/Action;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract registerLocalCallback(Lcom/hozon/local/ILocalServiceCallBack;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
