.class public abstract Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;
.super Landroid/os/Binder;
.source "ISplitScreenService.java"

# interfaces
.implements Lcom/hozonauto/splitscreenservice/ISplitScreenService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/splitscreenservice/ISplitScreenService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.splitscreenservice.ISplitScreenService"

.field static final TRANSACTION_splitDragEnd:I = 0x2

.field static final TRANSACTION_splitDragStart:I = 0x1

.field static final TRANSACTION_splitDragging:I = 0x3


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.splitscreenservice.ISplitScreenService"

    .line 37
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/splitscreenservice/ISplitScreenService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.splitscreenservice.ISplitScreenService"

    .line 48
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 49
    instance-of v1, v0, Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    if-eqz v1, :cond_13

    .line 50
    check-cast v0, Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    return-object v0

    .line 52
    :cond_13
    new-instance v0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/splitscreenservice/ISplitScreenService;
    .registers 1

    .line 205
    sget-object v0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/splitscreenservice/ISplitScreenService;)Z
    .registers 2

    .line 195
    sget-object v0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 199
    sput-object p0, Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 196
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

    const/4 v0, 0x1

    const-string v1, "com.hozonauto.splitscreenservice.ISplitScreenService"

    if-eq p1, v0, :cond_3d

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2b

    const/4 v2, 0x3

    if-eq p1, v2, :cond_19

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_15

    .line 103
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 65
    :cond_15
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 92
    :cond_19
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    .line 97
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragging(FF)V

    .line 98
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 81
    :cond_2b
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 85
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    .line 86
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragEnd(FF)V

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 70
    :cond_3d
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    .line 75
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragStart(FF)V

    .line 76
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
