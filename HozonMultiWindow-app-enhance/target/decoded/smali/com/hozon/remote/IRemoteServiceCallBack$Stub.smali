.class public abstract Lcom/hozon/remote/IRemoteServiceCallBack$Stub;
.super Landroid/os/Binder;
.source "IRemoteServiceCallBack.java"

# interfaces
.implements Lcom/hozon/remote/IRemoteServiceCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/remote/IRemoteServiceCallBack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/remote/IRemoteServiceCallBack$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozon.remote.IRemoteServiceCallBack"

.field static final TRANSACTION_init:I = 0x1

.field static final TRANSACTION_registerLocalCallback:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozon.remote.IRemoteServiceCallBack"

    .line 35
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozon/remote/IRemoteServiceCallBack;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.hozon.remote.IRemoteServiceCallBack"

    .line 46
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 47
    instance-of v1, v0, Lcom/hozon/remote/IRemoteServiceCallBack;

    if-eqz v1, :cond_1

    .line 48
    check-cast v0, Lcom/hozon/remote/IRemoteServiceCallBack;

    return-object v0

    .line 50
    :cond_1
    new-instance v0, Lcom/hozon/remote/IRemoteServiceCallBack$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozon/remote/IRemoteServiceCallBack$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozon/remote/IRemoteServiceCallBack;
    .locals 1

    .line 169
    sget-object v0, Lcom/hozon/remote/IRemoteServiceCallBack$Stub$Proxy;->sDefaultImpl:Lcom/hozon/remote/IRemoteServiceCallBack;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozon/remote/IRemoteServiceCallBack;)Z
    .locals 1

    .line 159
    sget-object v0, Lcom/hozon/remote/IRemoteServiceCallBack$Stub$Proxy;->sDefaultImpl:Lcom/hozon/remote/IRemoteServiceCallBack;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 163
    sput-object p0, Lcom/hozon/remote/IRemoteServiceCallBack$Stub$Proxy;->sDefaultImpl:Lcom/hozon/remote/IRemoteServiceCallBack;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 160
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
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "com.hozon.remote.IRemoteServiceCallBack"

    if-eq p1, v0, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 88
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 63
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 79
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/local/ILocalServiceCallBack$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozon/local/ILocalServiceCallBack;

    move-result-object p1

    .line 82
    invoke-interface {p0, p1}, Lcom/hozon/remote/IRemoteServiceCallBack;->registerLocalCallback(Lcom/hozon/local/ILocalServiceCallBack;)V

    .line 83
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 68
    :cond_2
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 71
    invoke-interface {p0, p1}, Lcom/hozon/remote/IRemoteServiceCallBack;->init(Ljava/util/List;)I

    move-result p2

    .line 72
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 73
    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return v0
.end method
