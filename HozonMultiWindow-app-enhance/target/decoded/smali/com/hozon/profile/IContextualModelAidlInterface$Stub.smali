.class public abstract Lcom/hozon/profile/IContextualModelAidlInterface$Stub;
.super Landroid/os/Binder;
.source "IContextualModelAidlInterface.java"

# interfaces
.implements Lcom/hozon/profile/IContextualModelAidlInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/profile/IContextualModelAidlInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/profile/IContextualModelAidlInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozon.profile.IContextualModelAidlInterface"

.field static final TRANSACTION_basicTypes:I = 0x1

.field static final TRANSACTION_disablePattern:I = 0x3

.field static final TRANSACTION_enablePattern:I = 0x2

.field static final TRANSACTION_geModeList:I = 0x5

.field static final TRANSACTION_isCanStartRest:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozon.profile.IContextualModelAidlInterface"

    .line 47
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozon/profile/IContextualModelAidlInterface;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.hozon.profile.IContextualModelAidlInterface"

    .line 58
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 59
    instance-of v1, v0, Lcom/hozon/profile/IContextualModelAidlInterface;

    if-eqz v1, :cond_1

    .line 60
    check-cast v0, Lcom/hozon/profile/IContextualModelAidlInterface;

    return-object v0

    .line 62
    :cond_1
    new-instance v0, Lcom/hozon/profile/IContextualModelAidlInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozon/profile/IContextualModelAidlInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozon/profile/IContextualModelAidlInterface;
    .locals 1

    .line 291
    sget-object v0, Lcom/hozon/profile/IContextualModelAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozon/profile/IContextualModelAidlInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozon/profile/IContextualModelAidlInterface;)Z
    .locals 1

    .line 281
    sget-object v0, Lcom/hozon/profile/IContextualModelAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozon/profile/IContextualModelAidlInterface;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 285
    sput-object p0, Lcom/hozon/profile/IContextualModelAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozon/profile/IContextualModelAidlInterface;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 282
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
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "com.hozon.profile.IContextualModelAidlInterface"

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

    .line 139
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 75
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 131
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 132
    invoke-interface {p0}, Lcom/hozon/profile/IContextualModelAidlInterface;->geModeList()[I

    move-result-object p1

    .line 133
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 134
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeIntArray([I)V

    return v0

    .line 123
    :cond_2
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    invoke-interface {p0}, Lcom/hozon/profile/IContextualModelAidlInterface;->isCanStartRest()I

    move-result p1

    .line 125
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 126
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 111
    :cond_3
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 115
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 116
    invoke-interface {p0, p1, p2}, Lcom/hozon/profile/IContextualModelAidlInterface;->disablePattern(ILjava/lang/String;)I

    move-result p1

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 118
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 99
    :cond_4
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 103
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 104
    invoke-interface {p0, p1, p2}, Lcom/hozon/profile/IContextualModelAidlInterface;->enablePattern(ILjava/lang/String;)I

    move-result p1

    .line 105
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 106
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 80
    :cond_5
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 84
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_6

    move v5, v0

    goto :goto_0

    :cond_6
    const/4 p1, 0x0

    move v5, p1

    .line 88
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v6

    .line 90
    invoke-virtual {p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v7

    .line 92
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    move-object v1, p0

    .line 93
    invoke-interface/range {v1 .. v9}, Lcom/hozon/profile/IContextualModelAidlInterface;->basicTypes(IJZFDLjava/lang/String;)V

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
