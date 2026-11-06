.class public interface abstract Lcom/hozon/personalizedlib/ISaveSeatCard;
.super Ljava/lang/Object;
.source "ISaveSeatCard.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/personalizedlib/ISaveSeatCard$Stub;,
        Lcom/hozon/personalizedlib/ISaveSeatCard$Default;
    }
.end annotation


# virtual methods
.method public abstract dimiss()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract registerCallBack(Lcom/hozon/personalizedlib/ISaveSeatCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract saveSittingPosition(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
