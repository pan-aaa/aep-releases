.class public abstract Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;
.super Landroid/os/Binder;
.source "IAutoSimilarWidgetViewService.java"

# interfaces
.implements Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

.field static final TRANSACTION_addSurface:I = 0x1

.field static final TRANSACTION_dispatchTouchEvent:I = 0x3

.field static final TRANSACTION_removeSurface:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

    .line 35
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

    .line 46
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 47
    instance-of v1, v0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    if-eqz v1, :cond_13

    .line 48
    check-cast v0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    return-object v0

    .line 50
    :cond_13
    new-instance v0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;
    .registers 1

    .line 228
    sget-object v0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;)Z
    .registers 2

    .line 218
    sget-object v0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 222
    sput-object p0, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 219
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
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "com.hozonauto.maplibs.multiscreen.IAutoSimilarWidgetViewService"

    if-eq p1, v1, :cond_4d

    const/4 v3, 0x2

    if-eq p1, v3, :cond_3b

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1a

    const v0, 0x5f4e5446

    if-eq p1, v0, :cond_16

    .line 113
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 63
    :cond_16
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 97
    :cond_1a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 99
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object p1

    .line 101
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_34

    .line 102
    sget-object p4, Landroid/view/MotionEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Landroid/view/MotionEvent;

    .line 107
    :cond_34
    invoke-interface {p0, p1, v0}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->dispatchTouchEvent(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;Landroid/view/MotionEvent;)V

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 88
    :cond_3b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object p1

    .line 91
    invoke-interface {p0, p1}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->removeSurface(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V

    .line 92
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 68
    :cond_4d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 72
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_66

    .line 75
    sget-object v0, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    .line 81
    :cond_66
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object p2

    .line 82
    invoke-interface {p0, p1, p4, v0, p2}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->addSurface(IILandroid/view/Surface;Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V

    .line 83
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1
.end method
