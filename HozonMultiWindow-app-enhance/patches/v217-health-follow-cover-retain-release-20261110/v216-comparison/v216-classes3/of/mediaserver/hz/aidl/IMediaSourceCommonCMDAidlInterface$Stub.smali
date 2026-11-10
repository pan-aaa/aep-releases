.class public abstract Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;
.super Landroid/os/Binder;
.source "IMediaSourceCommonCMDAidlInterface.java"

# interfaces
.implements Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

.field static final TRANSACTION_collect:I = 0x9

.field static final TRANSACTION_get30SongsPerDay:I = 0x14

.field static final TRANSACTION_getMediaInfo:I = 0x11

.field static final TRANSACTION_getMediaSourceState:I = 0xe

.field static final TRANSACTION_getRepeatMode:I = 0x12

.field static final TRANSACTION_openMusicActivity:I = 0x17

.field static final TRANSACTION_openMusicPage:I = 0x10

.field static final TRANSACTION_pause:I = 0x5

.field static final TRANSACTION_play:I = 0x6

.field static final TRANSACTION_play30SongsPerDay:I = 0x15

.field static final TRANSACTION_playById:I = 0xf

.field static final TRANSACTION_playCollected:I = 0xb

.field static final TRANSACTION_playCustomFreq:I = 0xc

.field static final TRANSACTION_registerMediaSourceCommonCMDListener:I = 0x1

.field static final TRANSACTION_setFavState:I = 0x13

.field static final TRANSACTION_setMediaSource:I = 0xd

.field static final TRANSACTION_setNewMediaSource:I = 0x16

.field static final TRANSACTION_setRepeatMode:I = 0x8

.field static final TRANSACTION_skipToNext:I = 0x4

.field static final TRANSACTION_skipToPosition:I = 0x7

.field static final TRANSACTION_skipToPrevious:I = 0x3

.field static final TRANSACTION_unCollect:I = 0xa

.field static final TRANSACTION_unregisterMediaSourceCommonCMDListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 143
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 144
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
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
    const-string v0, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 155
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 156
    instance-of v1, v0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v1, :cond_13

    .line 157
    check-cast v0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    return-object v0

    .line 159
    :cond_13
    new-instance v0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
    .registers 1

    .line 1027
    sget-object v0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 1017
    sget-object v0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 1021
    sput-object p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 1018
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
    .registers 9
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

    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    if-eq p1, v0, :cond_1df

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_1e4

    .line 444
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 431
    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 433
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 435
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 437
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 438
    invoke-interface {p0, p1, p4, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->openMusicActivity(III)V

    .line 439
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 420
    :pswitch_27
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 422
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 424
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 425
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setNewMediaSource(II)V

    .line 426
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 409
    :pswitch_39
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 411
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 413
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 414
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->play30SongsPerDay(II)V

    .line 415
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 397
    :pswitch_4b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 399
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 401
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 402
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->get30SongsPerDay(II)Ljava/util/List;

    move-result-object p1

    .line 403
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 404
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return v1

    .line 384
    :pswitch_61
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 386
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 388
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 390
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_73

    move v0, v1

    .line 391
    :cond_73
    invoke-interface {p0, p1, p4, v0}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setFavState(IIZ)V

    .line 392
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 372
    :pswitch_7a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 374
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 376
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 377
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getRepeatMode(II)I

    move-result p1

    .line 378
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 379
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 354
    :pswitch_90
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 356
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 358
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 359
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;

    move-result-object p1

    .line 360
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_ab

    .line 362
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 363
    invoke-virtual {p1, p3, v1}, Lof/mediaserver/hz/HzMediaInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_ae

    .line 366
    :cond_ab
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_ae
    return v1

    .line 343
    :pswitch_af
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 345
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 347
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 348
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->openMusicPage(II)V

    .line 349
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 330
    :pswitch_c1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 332
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 334
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 336
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p2

    .line 337
    invoke-interface {p0, p1, p4, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->playById(IILjava/util/List;)V

    .line 338
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 318
    :pswitch_d7
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 320
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 322
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 323
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I

    move-result p1

    .line 324
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 325
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 309
    :pswitch_ed
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 311
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 312
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V

    .line 313
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 295
    :pswitch_fb
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 297
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 299
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 301
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 302
    invoke-interface {p0, p1, p4, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->playCustomFreq(IILjava/lang/String;)I

    move-result p1

    .line 303
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 304
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 283
    :pswitch_115
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 285
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 287
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 288
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->playCollected(II)I

    move-result p1

    .line 289
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 290
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 274
    :pswitch_12b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 276
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 277
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->unCollect(I)V

    .line 278
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 265
    :pswitch_139
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 267
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 268
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->collect(I)V

    .line 269
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 252
    :pswitch_147
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 254
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 256
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 258
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 259
    invoke-interface {p0, p1, p4, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setRepeatMode(III)V

    .line 260
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 239
    :pswitch_15d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 243
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 245
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 246
    invoke-interface {p0, p1, p4, v2, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPosition(IIJ)V

    .line 247
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 228
    :pswitch_173
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 230
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 232
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 233
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->play(II)V

    .line 234
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 217
    :pswitch_185
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 219
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 221
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 222
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->pause(II)V

    .line 223
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 206
    :pswitch_197
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 208
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 210
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 211
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToNext(II)V

    .line 212
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 195
    :pswitch_1a9
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 197
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 199
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 200
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPrevious(II)V

    .line 201
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 186
    :pswitch_1bb
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 188
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

    move-result-object p1

    .line 189
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->unregisterMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V

    .line 190
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 177
    :pswitch_1cd
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 179
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

    move-result-object p1

    .line 180
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->registerMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V

    .line 181
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 172
    :cond_1df
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_1e4
    .packed-switch 0x1
        :pswitch_1cd
        :pswitch_1bb
        :pswitch_1a9
        :pswitch_197
        :pswitch_185
        :pswitch_173
        :pswitch_15d
        :pswitch_147
        :pswitch_139
        :pswitch_12b
        :pswitch_115
        :pswitch_fb
        :pswitch_ed
        :pswitch_d7
        :pswitch_c1
        :pswitch_af
        :pswitch_90
        :pswitch_7a
        :pswitch_61
        :pswitch_4b
        :pswitch_39
        :pswitch_27
        :pswitch_11
    .end packed-switch
.end method
