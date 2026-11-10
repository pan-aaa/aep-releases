.class Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;
.super Ljava/lang/Object;
.source "ICarLanServiceHelper.java"

# interfaces
.implements Lhozonauto/carlan/ICarLanServiceHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/ICarLanServiceHelper$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lhozonauto/carlan/ICarLanServiceHelper;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 96
    iget-object v0, p0, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public basicTypes(IJZFDLjava/lang/String;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 108
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 109
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    :try_start_8
    const-string v0, "hozonauto.carlan.ICarLanServiceHelper"

    .line 111
    invoke-virtual {v1, v0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    move v0, p1

    .line 112
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    move-wide v5, p2

    .line 113
    invoke-virtual {v1, v5, v6}, Landroid/os/Parcel;->writeLong(J)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p4, :cond_1b

    move v7, v3

    goto :goto_1c

    :cond_1b
    move v7, v4

    .line 114
    :goto_1c
    invoke-virtual {v1, v7}, Landroid/os/Parcel;->writeInt(I)V

    move/from16 v8, p5

    .line 115
    invoke-virtual {v1, v8}, Landroid/os/Parcel;->writeFloat(F)V

    move-wide/from16 v9, p6

    .line 116
    invoke-virtual {v1, v9, v10}, Landroid/os/Parcel;->writeDouble(D)V

    move-object/from16 v11, p8

    .line 117
    invoke-virtual {v1, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_61

    move-object v12, p0

    .line 118
    :try_start_2f
    iget-object v7, v12, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    invoke-interface {v7, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v3

    if-nez v3, :cond_55

    .line 119
    invoke-static {}, Lhozonauto/carlan/ICarLanServiceHelper$Stub;->getDefaultImpl()Lhozonauto/carlan/ICarLanServiceHelper;

    move-result-object v3

    if-eqz v3, :cond_55

    .line 120
    invoke-static {}, Lhozonauto/carlan/ICarLanServiceHelper$Stub;->getDefaultImpl()Lhozonauto/carlan/ICarLanServiceHelper;

    move-result-object v3

    move v4, p1

    move-wide v5, p2

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    invoke-interface/range {v3 .. v11}, Lhozonauto/carlan/ICarLanServiceHelper;->basicTypes(IJZFDLjava/lang/String;)V
    :try_end_4e
    .catchall {:try_start_2f .. :try_end_4e} :catchall_5f

    .line 126
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 123
    :cond_55
    :try_start_55
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_5f

    .line 126
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_5f
    move-exception v0

    goto :goto_63

    :catchall_61
    move-exception v0

    move-object v12, p0

    .line 126
    :goto_63
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 128
    throw v0
.end method
