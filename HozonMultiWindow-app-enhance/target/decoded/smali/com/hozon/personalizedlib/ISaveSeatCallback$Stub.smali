.class public abstract Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub;
.super Landroid/os/Binder;
.source "ISaveSeatCallback.java"

# interfaces
.implements Lcom/hozon/personalizedlib/ISaveSeatCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/personalizedlib/ISaveSeatCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozon.personalizedlib.ISaveSeatCallback"

.field static final TRANSACTION_failed:I = 0x5

.field static final TRANSACTION_show:I = 0x1

.field static final TRANSACTION_showCopilot:I = 0x3

.field static final TRANSACTION_showMaster:I = 0x2

.field static final TRANSACTION_succeed:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozon.personalizedlib.ISaveSeatCallback"

    .line 39
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozon/personalizedlib/ISaveSeatCallback;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.hozon.personalizedlib.ISaveSeatCallback"

    .line 50
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 51
    instance-of v1, v0, Lcom/hozon/personalizedlib/ISaveSeatCallback;

    if-eqz v1, :cond_1

    .line 52
    check-cast v0, Lcom/hozon/personalizedlib/ISaveSeatCallback;

    return-object v0

    .line 54
    :cond_1
    new-instance v0, Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozon/personalizedlib/ISaveSeatCallback;
    .locals 1

    .line 252
    sget-object v0, Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub$Proxy;->sDefaultImpl:Lcom/hozon/personalizedlib/ISaveSeatCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozon/personalizedlib/ISaveSeatCallback;)Z
    .locals 1

    .line 242
    sget-object v0, Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub$Proxy;->sDefaultImpl:Lcom/hozon/personalizedlib/ISaveSeatCallback;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 246
    sput-object p0, Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub$Proxy;->sDefaultImpl:Lcom/hozon/personalizedlib/ISaveSeatCallback;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 243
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

    const-string v1, "com.hozon.personalizedlib.ISaveSeatCallback"

    if-eq p1, v0, :cond_5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4

    const/4 v2, 0x3

    if-eq p1, v2, :cond_3

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2

    const/4 v2, 0x5

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 117
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 67
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 110
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 111
    invoke-interface {p0}, Lcom/hozon/personalizedlib/ISaveSeatCallback;->failed()V

    .line 112
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 103
    :cond_2
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 104
    invoke-interface {p0}, Lcom/hozon/personalizedlib/ISaveSeatCallback;->succeed()V

    .line 105
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 92
    :cond_3
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 97
    invoke-interface {p0, p1, p2}, Lcom/hozon/personalizedlib/ISaveSeatCallback;->showCopilot(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 81
    :cond_4
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 85
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 86
    invoke-interface {p0, p1, p2}, Lcom/hozon/personalizedlib/ISaveSeatCallback;->showMaster(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 72
    :cond_5
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 75
    invoke-interface {p0, p1}, Lcom/hozon/personalizedlib/ISaveSeatCallback;->show(I)V

    .line 76
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
