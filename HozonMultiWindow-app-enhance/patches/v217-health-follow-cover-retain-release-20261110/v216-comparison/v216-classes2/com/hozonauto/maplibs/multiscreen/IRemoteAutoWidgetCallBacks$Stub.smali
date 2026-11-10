.class public abstract Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;
.super Landroid/os/Binder;
.source "IRemoteAutoWidgetCallBacks.java"

# interfaces
.implements Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.maplibs.multiscreen.IRemoteAutoWidgetCallBacks"

.field static final TRANSACTION_onConnectFailed:I = 0x2

.field static final TRANSACTION_onConnectSuccess:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.maplibs.multiscreen.IRemoteAutoWidgetCallBacks"

    .line 30
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.maplibs.multiscreen.IRemoteAutoWidgetCallBacks"

    .line 41
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 42
    instance-of v1, v0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    if-eqz v1, :cond_13

    .line 43
    check-cast v0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    return-object v0

    .line 45
    :cond_13
    new-instance v0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;
    .registers 1

    .line 153
    sget-object v0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)Z
    .registers 2

    .line 143
    sget-object v0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 147
    sput-object p0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 144
    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "com.hozonauto.maplibs.multiscreen.IRemoteAutoWidgetCallBacks"

    if-eq p1, v0, :cond_24

    const/4 v2, 0x2

    if-eq p1, v2, :cond_16

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_12

    .line 79
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 58
    :cond_12
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 70
    :cond_16
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 73
    invoke-interface {p0, p1}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;->onConnectFailed(I)V

    .line 74
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 63
    :cond_24
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 64
    invoke-interface {p0}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;->onConnectSuccess()V

    .line 65
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
