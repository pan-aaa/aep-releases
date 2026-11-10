.class public abstract Lcom/hozonauto/panoramic/IAidlInterface$Stub;
.super Landroid/os/Binder;
.source "IAidlInterface.java"

# interfaces
.implements Lcom/hozonauto/panoramic/IAidlInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/panoramic/IAidlInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/panoramic/IAidlInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.panoramic.IAidlInterface"

.field static final TRANSACTION_closeApp:I = 0x3

.field static final TRANSACTION_directParkingIn:I = 0x7

.field static final TRANSACTION_directParkingOptional:I = 0x9

.field static final TRANSACTION_directParkingOut:I = 0x8

.field static final TRANSACTION_directParkingRemember:I = 0xa

.field static final TRANSACTION_getApaStatus:I = 0x5

.field static final TRANSACTION_openApp:I = 0x2

.field static final TRANSACTION_openAppExtra:I = 0x1

.field static final TRANSACTION_registerCallback:I = 0xb

.field static final TRANSACTION_selectParkingSlot:I = 0x6

.field static final TRANSACTION_startApaFunction:I = 0x4

.field static final TRANSACTION_unregisterCallback:I = 0xc


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 85
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.panoramic.IAidlInterface"

    .line 86
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/panoramic/IAidlInterface;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.panoramic.IAidlInterface"

    .line 97
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 98
    instance-of v1, v0, Lcom/hozonauto/panoramic/IAidlInterface;

    if-eqz v1, :cond_13

    .line 99
    check-cast v0, Lcom/hozonauto/panoramic/IAidlInterface;

    return-object v0

    .line 101
    :cond_13
    new-instance v0, Lcom/hozonauto/panoramic/IAidlInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/panoramic/IAidlInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/panoramic/IAidlInterface;
    .registers 1

    .line 583
    sget-object v0, Lcom/hozonauto/panoramic/IAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/panoramic/IAidlInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/panoramic/IAidlInterface;)Z
    .registers 2

    .line 573
    sget-object v0, Lcom/hozonauto/panoramic/IAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/panoramic/IAidlInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 577
    sput-object p0, Lcom/hozonauto/panoramic/IAidlInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/panoramic/IAidlInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 574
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

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "com.hozonauto.panoramic.IAidlInterface"

    if-eq p1, v0, :cond_111

    packed-switch p1, :pswitch_data_116

    .line 264
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 251
    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 253
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 255
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 257
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/hozonauto/panoramic/IAidlCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/panoramic/IAidlCallback;

    move-result-object p2

    .line 258
    invoke-interface {p0, p1, p4, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->unregisterCallback(IILcom/hozonauto/panoramic/IAidlCallback;)V

    .line 259
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 238
    :pswitch_2a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 240
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 242
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 244
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/hozonauto/panoramic/IAidlCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/panoramic/IAidlCallback;

    move-result-object p2

    .line 245
    invoke-interface {p0, p1, p4, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->registerCallback(IILcom/hozonauto/panoramic/IAidlCallback;)V

    .line 246
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 227
    :pswitch_44
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 229
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 231
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 232
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->directParkingRemember(II)V

    .line 233
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 216
    :pswitch_56
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 218
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 220
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 221
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->directParkingOptional(II)V

    .line 222
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 205
    :pswitch_68
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 209
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 210
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->directParkingOut(II)V

    .line 211
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 194
    :pswitch_7a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 196
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 198
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 199
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->directParkingIn(II)V

    .line 200
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 181
    :pswitch_8c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 183
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 185
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 187
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 188
    invoke-interface {p0, p1, p4, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->selectParkingSlot(III)V

    .line 189
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 169
    :pswitch_a2
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 171
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 173
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 174
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->getApaStatus(II)I

    move-result p1

    .line 175
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 176
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 156
    :pswitch_b8
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 160
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 162
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 163
    invoke-interface {p0, p1, p4, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->startApaFunction(III)V

    .line 164
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 145
    :pswitch_ce
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 147
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 149
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 150
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->closeApp(II)V

    .line 151
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 134
    :pswitch_e0
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 138
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 139
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->openApp(II)V

    .line 140
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 119
    :pswitch_f2
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 123
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 125
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 127
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_109

    move p2, v1

    goto :goto_10a

    :cond_109
    const/4 p2, 0x0

    .line 128
    :goto_10a
    invoke-interface {p0, p1, p4, v0, p2}, Lcom/hozonauto/panoramic/IAidlInterface;->openAppExtra(IIIZ)V

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 114
    :cond_111
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_116
    .packed-switch 0x1
        :pswitch_f2
        :pswitch_e0
        :pswitch_ce
        :pswitch_b8
        :pswitch_a2
        :pswitch_8c
        :pswitch_7a
        :pswitch_68
        :pswitch_56
        :pswitch_44
        :pswitch_2a
        :pswitch_10
    .end packed-switch
.end method
