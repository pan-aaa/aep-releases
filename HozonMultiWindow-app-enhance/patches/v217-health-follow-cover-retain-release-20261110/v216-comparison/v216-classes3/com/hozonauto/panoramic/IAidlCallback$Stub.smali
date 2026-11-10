.class public abstract Lcom/hozonauto/panoramic/IAidlCallback$Stub;
.super Landroid/os/Binder;
.source "IAidlCallback.java"

# interfaces
.implements Lcom/hozonauto/panoramic/IAidlCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/panoramic/IAidlCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/panoramic/IAidlCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.panoramic.IAidlCallback"

.field static final TRANSACTION_onActionResult:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 64
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.panoramic.IAidlCallback"

    .line 65
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/panoramic/IAidlCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.panoramic.IAidlCallback"

    .line 76
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 77
    instance-of v1, v0, Lcom/hozonauto/panoramic/IAidlCallback;

    if-eqz v1, :cond_13

    .line 78
    check-cast v0, Lcom/hozonauto/panoramic/IAidlCallback;

    return-object v0

    .line 80
    :cond_13
    new-instance v0, Lcom/hozonauto/panoramic/IAidlCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/panoramic/IAidlCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/panoramic/IAidlCallback;
    .registers 1

    .line 212
    sget-object v0, Lcom/hozonauto/panoramic/IAidlCallback$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/panoramic/IAidlCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/panoramic/IAidlCallback;)Z
    .registers 2

    .line 202
    sget-object v0, Lcom/hozonauto/panoramic/IAidlCallback$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/panoramic/IAidlCallback;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 206
    sput-object p0, Lcom/hozonauto/panoramic/IAidlCallback$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/panoramic/IAidlCallback;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 203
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
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "com.hozonauto.panoramic.IAidlCallback"

    if-eq p1, v0, :cond_13

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_f

    .line 115
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 93
    :cond_f
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 98
    :cond_13
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 104
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 108
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    .line 109
    invoke-interface/range {v1 .. v6}, Lcom/hozonauto/panoramic/IAidlCallback;->onActionResult(IIIILjava/lang/String;)V

    .line 110
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
