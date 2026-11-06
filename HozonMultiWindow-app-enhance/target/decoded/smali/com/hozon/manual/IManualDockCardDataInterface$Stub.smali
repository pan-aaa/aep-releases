.class public abstract Lcom/hozon/manual/IManualDockCardDataInterface$Stub;
.super Landroid/os/Binder;
.source "IManualDockCardDataInterface.java"

# interfaces
.implements Lcom/hozon/manual/IManualDockCardDataInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/manual/IManualDockCardDataInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/manual/IManualDockCardDataInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozon.manual.IManualDockCardDataInterface"

.field static final TRANSACTION_pullDataFromManual:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozon.manual.IManualDockCardDataInterface"

    .line 27
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozon/manual/IManualDockCardDataInterface;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.hozon.manual.IManualDockCardDataInterface"

    .line 38
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 39
    instance-of v1, v0, Lcom/hozon/manual/IManualDockCardDataInterface;

    if-eqz v1, :cond_1

    .line 40
    check-cast v0, Lcom/hozon/manual/IManualDockCardDataInterface;

    return-object v0

    .line 42
    :cond_1
    new-instance v0, Lcom/hozon/manual/IManualDockCardDataInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozon/manual/IManualDockCardDataInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozon/manual/IManualDockCardDataInterface;
    .locals 1

    .line 124
    sget-object v0, Lcom/hozon/manual/IManualDockCardDataInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozon/manual/IManualDockCardDataInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozon/manual/IManualDockCardDataInterface;)Z
    .locals 1

    .line 114
    sget-object v0, Lcom/hozon/manual/IManualDockCardDataInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozon/manual/IManualDockCardDataInterface;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 118
    sput-object p0, Lcom/hozon/manual/IManualDockCardDataInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozon/manual/IManualDockCardDataInterface;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 115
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

    const-string v1, "com.hozon.manual.IManualDockCardDataInterface"

    if-eq p1, v0, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 69
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 55
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 60
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 63
    invoke-interface {p0, p1}, Lcom/hozon/manual/IManualDockCardDataInterface;->pullDataFromManual(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
