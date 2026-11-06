.class public interface abstract Lcom/hozon/manual/IManualDockCardDataInterface;
.super Ljava/lang/Object;
.source "IManualDockCardDataInterface.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/manual/IManualDockCardDataInterface$Stub;,
        Lcom/hozon/manual/IManualDockCardDataInterface$Default;
    }
.end annotation


# virtual methods
.method public abstract pullDataFromManual(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
