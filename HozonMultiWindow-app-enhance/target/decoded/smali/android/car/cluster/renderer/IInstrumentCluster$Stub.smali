.class public abstract Landroid/car/cluster/renderer/IInstrumentCluster$Stub;
.super Landroid/os/Binder;
.source "IInstrumentCluster.java"

# interfaces
.implements Landroid/car/cluster/renderer/IInstrumentCluster;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/cluster/renderer/IInstrumentCluster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/cluster/renderer/IInstrumentCluster$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.cluster.renderer.IInstrumentCluster"

.field static final TRANSACTION_getNavigationService:I = 0x1

.field static final TRANSACTION_onKeyEvent:I = 0x3

.field static final TRANSACTION_setNavigationContextOwner:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "android.car.cluster.renderer.IInstrumentCluster"

    .line 50
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/cluster/renderer/IInstrumentCluster;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "android.car.cluster.renderer.IInstrumentCluster"

    .line 61
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 62
    instance-of v1, v0, Landroid/car/cluster/renderer/IInstrumentCluster;

    if-eqz v1, :cond_1

    .line 63
    check-cast v0, Landroid/car/cluster/renderer/IInstrumentCluster;

    return-object v0

    .line 65
    :cond_1
    new-instance v0, Landroid/car/cluster/renderer/IInstrumentCluster$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/car/cluster/renderer/IInstrumentCluster$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Landroid/car/cluster/renderer/IInstrumentCluster;
    .locals 1

    .line 223
    sget-object v0, Landroid/car/cluster/renderer/IInstrumentCluster$Stub$Proxy;->sDefaultImpl:Landroid/car/cluster/renderer/IInstrumentCluster;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/cluster/renderer/IInstrumentCluster;)Z
    .locals 1

    .line 213
    sget-object v0, Landroid/car/cluster/renderer/IInstrumentCluster$Stub$Proxy;->sDefaultImpl:Landroid/car/cluster/renderer/IInstrumentCluster;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 217
    sput-object p0, Landroid/car/cluster/renderer/IInstrumentCluster$Stub$Proxy;->sDefaultImpl:Landroid/car/cluster/renderer/IInstrumentCluster;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 214
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "android.car.cluster.renderer.IInstrumentCluster"

    if-eq p1, v1, :cond_4

    const/4 v3, 0x2

    if-eq p1, v3, :cond_3

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1

    const v0, 0x5f4e5446

    if-eq p1, v0, :cond_0

    .line 114
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 78
    :cond_0
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 101
    :cond_1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 103
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2

    .line 104
    sget-object p1, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/view/KeyEvent;

    .line 109
    :cond_2
    invoke-interface {p0, v0}, Landroid/car/cluster/renderer/IInstrumentCluster;->onKeyEvent(Landroid/view/KeyEvent;)V

    return v1

    .line 91
    :cond_3
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 95
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 96
    invoke-interface {p0, p1, p2}, Landroid/car/cluster/renderer/IInstrumentCluster;->setNavigationContextOwner(II)V

    return v1

    .line 83
    :cond_4
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 84
    invoke-interface {p0}, Landroid/car/cluster/renderer/IInstrumentCluster;->getNavigationService()Landroid/car/cluster/renderer/IInstrumentClusterNavigation;

    move-result-object p1

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_5

    .line 86
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_5
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1
.end method
