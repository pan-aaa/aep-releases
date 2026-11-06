.class public interface abstract Lcom/hozon/local/ILocalServiceCallBack;
.super Ljava/lang/Object;
.source "ILocalServiceCallBack.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/local/ILocalServiceCallBack$Stub;,
        Lcom/hozon/local/ILocalServiceCallBack$Default;
    }
.end annotation


# virtual methods
.method public abstract setActions(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lremote/Action;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
