.class public abstract Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub;
.super Landroid/os/Binder;
.source "ISystemUIAidlInterface.java"

# interfaces
.implements Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.systemuilib.ISystemUIAidlInterface"

.field static final TRANSACTION_setAdasContainerVisible:I = 0x8

.field static final TRANSACTION_setAll:I = 0x1

.field static final TRANSACTION_setCamera:I = 0x5

.field static final TRANSACTION_setExceed:I = 0x6

.field static final TRANSACTION_setSpeed:I = 0x4

.field static final TRANSACTION_setStatus:I = 0x3

.field static final TRANSACTION_setStatusAndSpeed:I = 0x2

.field static final TRANSACTION_setVisible:I = 0x7


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    .line 48
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "obj"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    .line 59
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 60
    instance-of v1, v0, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v1, :cond_13

    .line 61
    check-cast v0, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    return-object v0

    .line 63
    :cond_13
    new-instance v0, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;
    .registers 1

    .line 378
    sget-object v0, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 368
    sget-object v0, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 372
    sput-object p0, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 369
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
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "code",
            "data",
            "reply",
            "flags"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "com.hozonauto.systemuilib.ISystemUIAidlInterface"

    if-eq p1, v0, :cond_b8

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_bc

    .line 173
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 164
    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_1b

    move v0, v1

    .line 167
    :cond_1b
    invoke-interface {p0, v0}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setAdasContainerVisible(Z)V

    .line 168
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 153
    :pswitch_22
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 155
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 157
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_30

    move v0, v1

    .line 158
    :cond_30
    invoke-interface {p0, p1, v0}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setVisible(Ljava/lang/String;Z)V

    .line 159
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 142
    :pswitch_37
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_45

    move v0, v1

    .line 147
    :cond_45
    invoke-interface {p0, p1, v0}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setExceed(Ljava/lang/String;Z)V

    .line 148
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 131
    :pswitch_4c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 135
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_5a

    move v0, v1

    .line 136
    :cond_5a
    invoke-interface {p0, p1, v0}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setCamera(Ljava/lang/String;Z)V

    .line 137
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 120
    :pswitch_61
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 125
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setSpeed(Ljava/lang/String;I)V

    .line 126
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 109
    :pswitch_73
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 113
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 114
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setStatus(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 96
    :pswitch_85
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 100
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 103
    invoke-interface {p0, p1, p4, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setStatusAndSpeed(Ljava/lang/String;Ljava/lang/String;I)V

    .line 104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 81
    :pswitch_9b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 85
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 89
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_b1

    move v0, v1

    .line 90
    :cond_b1
    invoke-interface {p0, p1, p4, v2, v0}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setAll(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 91
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 76
    :cond_b8
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_bc
    .packed-switch 0x1
        :pswitch_9b
        :pswitch_85
        :pswitch_73
        :pswitch_61
        :pswitch_4c
        :pswitch_37
        :pswitch_22
        :pswitch_11
    .end packed-switch
.end method
