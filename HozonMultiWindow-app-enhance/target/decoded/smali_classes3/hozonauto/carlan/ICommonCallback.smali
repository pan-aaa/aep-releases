.class public interface abstract Lhozonauto/carlan/ICommonCallback;
.super Ljava/lang/Object;
.source "ICommonCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ICommonCallback$Stub;,
        Lhozonauto/carlan/ICommonCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract onMessageChanged(Lhozonauto/carlan/CommonMessage;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
