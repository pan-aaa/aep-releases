.class public abstract Lcom/bytedance/auto/sceneengine/IActionListener$Stub;
.super Landroid/os/Binder;
.source "IActionListener.java"

# interfaces
.implements Lcom/bytedance/auto/sceneengine/IActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/auto/sceneengine/IActionListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/auto/sceneengine/IActionListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.bytedance.auto.sceneengine.IActionListener"

.field static final TRANSACTION_onAction:I = 0x2

.field static final TRANSACTION_onError:I = 0x5

.field static final TRANSACTION_onFinish:I = 0x3

.field static final TRANSACTION_onInterrupted:I = 0x4

.field static final TRANSACTION_onStart:I = 0x1

.field static final TRANSACTION_onWarning:I = 0x6


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.bytedance.auto.sceneengine.IActionListener"

    .line 55
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/bytedance/auto/sceneengine/IActionListener;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.bytedance.auto.sceneengine.IActionListener"

    .line 66
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 67
    instance-of v1, v0, Lcom/bytedance/auto/sceneengine/IActionListener;

    if-eqz v1, :cond_1

    .line 68
    check-cast v0, Lcom/bytedance/auto/sceneengine/IActionListener;

    return-object v0

    .line 70
    :cond_1
    new-instance v0, Lcom/bytedance/auto/sceneengine/IActionListener$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/bytedance/auto/sceneengine/IActionListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/bytedance/auto/sceneengine/IActionListener;
    .locals 1

    .line 340
    sget-object v0, Lcom/bytedance/auto/sceneengine/IActionListener$Stub$Proxy;->sDefaultImpl:Lcom/bytedance/auto/sceneengine/IActionListener;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/bytedance/auto/sceneengine/IActionListener;)Z
    .locals 1

    .line 330
    sget-object v0, Lcom/bytedance/auto/sceneengine/IActionListener$Stub$Proxy;->sDefaultImpl:Lcom/bytedance/auto/sceneengine/IActionListener;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 334
    sput-object p0, Lcom/bytedance/auto/sceneengine/IActionListener$Stub$Proxy;->sDefaultImpl:Lcom/bytedance/auto/sceneengine/IActionListener;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 331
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

    const v2, 0x5f4e5446

    const/4 v7, 0x1

    const-string v3, "com.bytedance.auto.sceneengine.IActionListener"

    if-eq p1, v2, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 162
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 147
    :pswitch_0
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 151
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 153
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 155
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    move-object v0, p0

    move v1, v2

    move-object v2, v3

    move-wide v3, v4

    move-wide v5, v8

    .line 156
    invoke-interface/range {v0 .. v6}, Lcom/bytedance/auto/sceneengine/IActionListener;->onWarning(ILjava/lang/String;JJ)V

    .line 157
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v7

    .line 132
    :pswitch_1
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    .line 140
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    move-object v0, p0

    move v1, v2

    move-object v2, v3

    move-wide v3, v4

    move-wide v5, v8

    .line 141
    invoke-interface/range {v0 .. v6}, Lcom/bytedance/auto/sceneengine/IActionListener;->onError(ILjava/lang/String;JJ)V

    .line 142
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v7

    .line 121
    :pswitch_2
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 123
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 125
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 126
    invoke-interface {p0, v2, v3, v0}, Lcom/bytedance/auto/sceneengine/IActionListener;->onInterrupted(JLjava/lang/String;)V

    .line 127
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v7

    .line 110
    :pswitch_3
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 114
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 115
    invoke-interface {p0, v2, v3, v0}, Lcom/bytedance/auto/sceneengine/IActionListener;->onFinish(JLjava/lang/String;)V

    .line 116
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v7

    .line 99
    :pswitch_4
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 103
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 104
    invoke-interface {p0, v2, v3, v0, v1}, Lcom/bytedance/auto/sceneengine/IActionListener;->onAction(JJ)V

    .line 105
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v7

    .line 88
    :pswitch_5
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 92
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-interface {p0, v2, v3, v0}, Lcom/bytedance/auto/sceneengine/IActionListener;->onStart(JLjava/lang/String;)V

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v7

    .line 83
    :cond_0
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v7

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
