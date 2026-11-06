.class public abstract Lcom/bytedance/auto/sceneengine/ISceneManager$Stub;
.super Landroid/os/Binder;
.source "ISceneManager.java"

# interfaces
.implements Lcom/bytedance/auto/sceneengine/ISceneManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/auto/sceneengine/ISceneManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/auto/sceneengine/ISceneManager$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.bytedance.auto.sceneengine.ISceneManager"

.field static final TRANSACTION_cancelTriggered:I = 0x8

.field static final TRANSACTION_cancelTriggeredScene:I = 0x7

.field static final TRANSACTION_getRunningSceneId:I = 0xa

.field static final TRANSACTION_getSceneReportDetail:I = 0xf

.field static final TRANSACTION_getScenes:I = 0x1

.field static final TRANSACTION_interruptRunning:I = 0x6

.field static final TRANSACTION_loadScenes:I = 0x2

.field static final TRANSACTION_registerActionListener:I = 0xb

.field static final TRANSACTION_requestData:I = 0xd

.field static final TRANSACTION_revertSceneAction:I = 0x9

.field static final TRANSACTION_runScene:I = 0x4

.field static final TRANSACTION_startScene:I = 0x3

.field static final TRANSACTION_stopScene:I = 0x5

.field static final TRANSACTION_unregisterActionListener:I = 0xc

.field static final TRANSACTION_uploadData:I = 0xe


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 207
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.bytedance.auto.sceneengine.ISceneManager"

    .line 208
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/bytedance/auto/sceneengine/ISceneManager;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.bytedance.auto.sceneengine.ISceneManager"

    .line 219
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 220
    instance-of v1, v0, Lcom/bytedance/auto/sceneengine/ISceneManager;

    if-eqz v1, :cond_1

    .line 221
    check-cast v0, Lcom/bytedance/auto/sceneengine/ISceneManager;

    return-object v0

    .line 223
    :cond_1
    new-instance v0, Lcom/bytedance/auto/sceneengine/ISceneManager$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/bytedance/auto/sceneengine/ISceneManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/bytedance/auto/sceneengine/ISceneManager;
    .locals 1

    .line 946
    sget-object v0, Lcom/bytedance/auto/sceneengine/ISceneManager$Stub$Proxy;->sDefaultImpl:Lcom/bytedance/auto/sceneengine/ISceneManager;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/bytedance/auto/sceneengine/ISceneManager;)Z
    .locals 1

    .line 936
    sget-object v0, Lcom/bytedance/auto/sceneengine/ISceneManager$Stub$Proxy;->sDefaultImpl:Lcom/bytedance/auto/sceneengine/ISceneManager;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 940
    sput-object p0, Lcom/bytedance/auto/sceneengine/ISceneManager$Stub$Proxy;->sDefaultImpl:Lcom/bytedance/auto/sceneengine/ISceneManager;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 937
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
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "com.bytedance.auto.sceneengine.ISceneManager"

    if-eq p1, v0, :cond_2

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    .line 431
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 421
    :pswitch_0
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 423
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 424
    invoke-interface {p0, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->getSceneReportDetail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 425
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 426
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 409
    :pswitch_1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 411
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 413
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 414
    invoke-interface {p0, p1, p2}, Lcom/bytedance/auto/sceneengine/ISceneManager;->uploadData(ILjava/lang/String;)I

    move-result p1

    .line 415
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 416
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 397
    :pswitch_2
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 399
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 401
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 402
    invoke-interface {p0, p1, p2}, Lcom/bytedance/auto/sceneengine/ISceneManager;->requestData(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 403
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 404
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 387
    :pswitch_3
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 389
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/auto/sceneengine/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/bytedance/auto/sceneengine/IActionListener;

    move-result-object p1

    .line 390
    invoke-interface {p0, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->unregisterActionListener(Lcom/bytedance/auto/sceneengine/IActionListener;)I

    move-result p1

    .line 391
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 392
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 377
    :pswitch_4
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 379
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/auto/sceneengine/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/bytedance/auto/sceneengine/IActionListener;

    move-result-object p1

    .line 380
    invoke-interface {p0, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->registerActionListener(Lcom/bytedance/auto/sceneengine/IActionListener;)I

    move-result p1

    .line 381
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 382
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 369
    :pswitch_5
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 370
    invoke-interface {p0}, Lcom/bytedance/auto/sceneengine/ISceneManager;->getRunningSceneId()J

    move-result-wide p1

    .line 371
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 372
    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    return v1

    .line 355
    :pswitch_6
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 357
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 359
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 361
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 362
    invoke-interface {p0, v2, v3, p1, p2}, Lcom/bytedance/auto/sceneengine/ISceneManager;->revertSceneAction(JLjava/lang/String;I)I

    move-result p1

    .line 363
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 364
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 341
    :pswitch_7
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 343
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 345
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 347
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 348
    invoke-interface {p0, v2, v3, p1, p2}, Lcom/bytedance/auto/sceneengine/ISceneManager;->cancelTriggered(JLjava/lang/String;I)I

    move-result p1

    .line 349
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 350
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 329
    :pswitch_8
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 331
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 333
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 334
    invoke-interface {p0, v2, v3, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->cancelTriggeredScene(JLjava/lang/String;)I

    move-result p1

    .line 335
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 336
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 315
    :pswitch_9
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 317
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 319
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 321
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 322
    invoke-interface {p0, v2, v3, p1, p2}, Lcom/bytedance/auto/sceneengine/ISceneManager;->interruptRunning(JLjava/lang/String;I)I

    move-result p1

    .line 323
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 324
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 303
    :pswitch_a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 305
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 307
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 308
    invoke-interface {p0, v2, v3, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->stopScene(JLjava/lang/String;)I

    move-result p1

    .line 309
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 310
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 287
    :pswitch_b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 289
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 291
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 293
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/auto/sceneengine/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/bytedance/auto/sceneengine/IActionListener;

    move-result-object v6

    .line 295
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    move-object v2, p0

    .line 296
    invoke-interface/range {v2 .. v7}, Lcom/bytedance/auto/sceneengine/ISceneManager;->runScene(JLjava/lang/String;Lcom/bytedance/auto/sceneengine/IActionListener;I)I

    move-result p1

    .line 297
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 273
    :pswitch_c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 277
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 279
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/auto/sceneengine/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/bytedance/auto/sceneengine/IActionListener;

    move-result-object p2

    .line 280
    invoke-interface {p0, v2, v3, p1, p2}, Lcom/bytedance/auto/sceneengine/ISceneManager;->startScene(JLjava/lang/String;Lcom/bytedance/auto/sceneengine/IActionListener;)I

    move-result p1

    .line 281
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 282
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 257
    :pswitch_d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 259
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 260
    invoke-interface {p0, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->loadScenes(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    .line 261
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_0

    .line 263
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 264
    invoke-virtual {p1, p3, v1}, Landroid/os/ParcelFileDescriptor;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 267
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_0
    return v1

    .line 241
    :pswitch_e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 243
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 244
    invoke-interface {p0, p1}, Lcom/bytedance/auto/sceneengine/ISceneManager;->getScenes(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    .line 245
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_1

    .line 247
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 248
    invoke-virtual {p1, p3, v1}, Landroid/os/ParcelFileDescriptor;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    .line 251
    :cond_1
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1
    return v1

    .line 236
    :cond_2
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
