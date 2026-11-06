.class public interface abstract Lhozonauto/carlan/ITest;
.super Ljava/lang/Object;
.source "ITest.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ITest$Stub;,
        Lhozonauto/carlan/ITest$Default;
    }
.end annotation


# virtual methods
.method public abstract startLanService(Landroid/os/IBinder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract stopLanService(Landroid/os/IBinder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
