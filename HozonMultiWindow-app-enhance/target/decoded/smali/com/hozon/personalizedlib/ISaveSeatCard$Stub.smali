.class public abstract Lcom/hozon/personalizedlib/ISaveSeatCard$Stub;
.super Landroid/os/Binder;
.source "ISaveSeatCard.java"

# interfaces
.implements Lcom/hozon/personalizedlib/ISaveSeatCard;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/personalizedlib/ISaveSeatCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/personalizedlib/ISaveSeatCard$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozon.personalizedlib.ISaveSeatCard"

.field static final TRANSACTION_dimiss:I = 0x3

.field static final TRANSACTION_registerCallBack:I = 0x1

.field static final TRANSACTION_saveSittingPosition:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozon.personalizedlib.ISaveSeatCard"

    .line 35
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozon/personalizedlib/ISaveSeatCard;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.hozon.personalizedlib.ISaveSeatCard"

    .line 46
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 47
    instance-of v1, v0, Lcom/hozon/personalizedlib/ISaveSeatCard;

    if-eqz v1, :cond_1

    .line 48
    check-cast v0, Lcom/hozon/personalizedlib/ISaveSeatCard;

    return-object v0

    .line 50
    :cond_1
    new-instance v0, Lcom/hozon/personalizedlib/ISaveSeatCard$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozon/personalizedlib/ISaveSeatCard$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozon/personalizedlib/ISaveSeatCard;
    .locals 1

    .line 189
    sget-object v0, Lcom/hozon/personalizedlib/ISaveSeatCard$Stub$Proxy;->sDefaultImpl:Lcom/hozon/personalizedlib/ISaveSeatCard;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozon/personalizedlib/ISaveSeatCard;)Z
    .locals 1

    .line 179
    sget-object v0, Lcom/hozon/personalizedlib/ISaveSeatCard$Stub$Proxy;->sDefaultImpl:Lcom/hozon/personalizedlib/ISaveSeatCard;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 183
    sput-object p0, Lcom/hozon/personalizedlib/ISaveSeatCard$Stub$Proxy;->sDefaultImpl:Lcom/hozon/personalizedlib/ISaveSeatCard;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 180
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

    const-string v1, "com.hozon.personalizedlib.ISaveSeatCard"

    if-eq p1, v0, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 93
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 63
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 86
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 87
    invoke-interface {p0}, Lcom/hozon/personalizedlib/ISaveSeatCard;->dimiss()V

    .line 88
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 77
    :cond_2
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-interface {p0, p1}, Lcom/hozon/personalizedlib/ISaveSeatCard;->saveSittingPosition(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 68
    :cond_3
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/personalizedlib/ISaveSeatCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozon/personalizedlib/ISaveSeatCallback;

    move-result-object p1

    .line 71
    invoke-interface {p0, p1}, Lcom/hozon/personalizedlib/ISaveSeatCard;->registerCallBack(Lcom/hozon/personalizedlib/ISaveSeatCallback;)V

    .line 72
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
