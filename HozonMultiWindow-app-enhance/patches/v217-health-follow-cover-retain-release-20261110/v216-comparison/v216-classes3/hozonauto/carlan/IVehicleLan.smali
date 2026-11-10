.class public interface abstract Lhozonauto/carlan/IVehicleLan;
.super Ljava/lang/Object;
.source "IVehicleLan.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IVehicleLan$Stub;,
        Lhozonauto/carlan/IVehicleLan$Default;
    }
.end annotation


# virtual methods
.method public abstract getVehicleLanService(Ljava/lang/String;)Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
