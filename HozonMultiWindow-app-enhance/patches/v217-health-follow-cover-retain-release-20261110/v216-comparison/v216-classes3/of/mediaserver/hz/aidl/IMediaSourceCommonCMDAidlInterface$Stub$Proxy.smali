.class Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;
.super Ljava/lang/Object;
.source "IMediaSourceCommonCMDAidlInterface.java"

# interfaces
.implements Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "remote"
        }
    .end annotation

    .line 452
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 453
    iput-object p1, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 457
    iget-object v0, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public collect(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "controlType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 639
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 640
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 642
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 643
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 644
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 645
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_2f

    .line 646
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->collect(I)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_39

    .line 652
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 653
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 649
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_39

    .line 652
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 653
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_39
    move-exception p1

    .line 652
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 653
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 654
    throw p1
.end method

.method public get30SongsPerDay(II)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lof/mediaserver/hz/HzMediaInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 899
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 900
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 903
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 904
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 905
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 906
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x14

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 907
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 908
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->get30SongsPerDay(II)Ljava/util/List;

    move-result-object p1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_43

    .line 914
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 915
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    .line 910
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 911
    sget-object p1, Lof/mediaserver/hz/HzMediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_3c
    .catchall {:try_start_33 .. :try_end_3c} :catchall_43

    .line 914
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 915
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_43
    move-exception p1

    .line 914
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 915
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 916
    throw p1
.end method

.method public getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 822
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 823
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 826
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 827
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 828
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 829
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x11

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 830
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 831
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;

    move-result-object p1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_4d

    .line 842
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 843
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    .line 833
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 834
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_45

    .line 835
    sget-object p1, Lof/mediaserver/hz/HzMediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lof/mediaserver/hz/HzMediaInfo;
    :try_end_44
    .catchall {:try_start_33 .. :try_end_44} :catchall_4d

    goto :goto_46

    :cond_45
    const/4 p1, 0x0

    .line 842
    :goto_46
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 843
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_4d
    move-exception p1

    .line 842
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 843
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 844
    throw p1
.end method

.method public getMediaSourceState(II)I
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sourceType",
            "controlType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 750
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 751
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 754
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 755
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 756
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 757
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 758
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 759
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I

    move-result p1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_41

    .line 765
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 766
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 761
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 762
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_41

    .line 765
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 766
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_41
    move-exception p1

    .line 765
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 766
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 767
    throw p1
.end method

.method public getRepeatMode(II)I
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 852
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 853
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 856
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 857
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 858
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 859
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x12

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 860
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 861
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getRepeatMode(II)I

    move-result p1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_41

    .line 867
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 868
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 863
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 864
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_41

    .line 867
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 868
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_41
    move-exception p1

    .line 867
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 868
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 869
    throw p1
.end method

.method public openMusicActivity(III)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource",
            "pageType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 969
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 970
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 972
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 973
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 974
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 975
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 976
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x17

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_35

    .line 977
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_35

    .line 978
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->openMusicActivity(III)V
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_3f

    .line 984
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 985
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 981
    :cond_35
    :try_start_35
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_3f

    .line 984
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 985
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3f
    move-exception p1

    .line 984
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 985
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 986
    throw p1
.end method

.method public openMusicPage(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 799
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 800
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 802
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 803
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 804
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 805
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_32

    .line 806
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 807
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->openMusicPage(II)V
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_3c

    .line 813
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 814
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 810
    :cond_32
    :try_start_32
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_3c

    .line 813
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 814
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3c
    move-exception p1

    .line 813
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 814
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 815
    throw p1
.end method

.method public pause(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 557
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 558
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 560
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 561
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 562
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 563
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 564
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 565
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->pause(II)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 571
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 572
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 568
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 571
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 572
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 571
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 572
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 573
    throw p1
.end method

.method public play(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 577
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 578
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 580
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 581
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 582
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 583
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 584
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 585
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->play(II)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 591
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 592
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 588
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 591
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 592
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 591
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 592
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 593
    throw p1
.end method

.method public play30SongsPerDay(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 923
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 924
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 926
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 927
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 928
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 929
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x15

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_32

    .line 930
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 931
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->play30SongsPerDay(II)V
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_3c

    .line 937
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 938
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 934
    :cond_32
    :try_start_32
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_3c

    .line 937
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 938
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3c
    move-exception p1

    .line 937
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 938
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 939
    throw p1
.end method

.method public playById(IILjava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource",
            "idList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 775
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 776
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 778
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 779
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 780
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 781
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 782
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0xf

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_35

    .line 783
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_35

    .line 784
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->playById(IILjava/util/List;)V
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_3f

    .line 790
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 791
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 787
    :cond_35
    :try_start_35
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_3f

    .line 790
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 791
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3f
    move-exception p1

    .line 790
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 791
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 792
    throw p1
.end method

.method public playCollected(II)I
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 677
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 678
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 681
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 682
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 683
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 684
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0xb

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 685
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 686
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->playCollected(II)I

    move-result p1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_41

    .line 692
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 693
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 688
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 689
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_41

    .line 692
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 693
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_41
    move-exception p1

    .line 692
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 693
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 694
    throw p1
.end method

.method public playCustomFreq(IILjava/lang/String;)I
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource",
            "freq"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 699
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 700
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 703
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 704
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 705
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 706
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 707
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_36

    .line 708
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 709
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->playCustomFreq(IILjava/lang/String;)I

    move-result p1
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_44

    .line 715
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 716
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 711
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 712
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_3d
    .catchall {:try_start_36 .. :try_end_3d} :catchall_44

    .line 715
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 716
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_44
    move-exception p1

    .line 715
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 716
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 717
    throw p1
.end method

.method public registerMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 479
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 480
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 482
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_14

    .line 483
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 484
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_36

    .line 485
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 486
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->registerMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_40

    .line 492
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 493
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 489
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 492
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 493
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_40
    move-exception p1

    .line 492
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 493
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 494
    throw p1
.end method

.method public setFavState(IIZ)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource",
            "favState"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 876
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 877
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 879
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 880
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 881
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x0

    if-eqz p3, :cond_18

    const/4 v3, 0x1

    goto :goto_19

    :cond_18
    move v3, v2

    .line 882
    :goto_19
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 883
    iget-object v3, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v4, 0x13

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 884
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 885
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setFavState(IIZ)V
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_44

    .line 891
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 892
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 888
    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_44

    .line 891
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 892
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_44
    move-exception p1

    .line 891
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 892
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 893
    throw p1
.end method

.method public setMediaSource(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sourceType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 725
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 726
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 728
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 729
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 730
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0xd

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 731
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_2f

    .line 732
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_39

    .line 738
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 739
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 735
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_39

    .line 738
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 739
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_39
    move-exception p1

    .line 738
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 739
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 740
    throw p1
.end method

.method public setNewMediaSource(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "sourceType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 946
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 947
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 949
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 950
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 951
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 952
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_32

    .line 953
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 954
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setNewMediaSource(II)V
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_3c

    .line 960
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 961
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 957
    :cond_32
    :try_start_32
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_3c

    .line 960
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 961
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3c
    move-exception p1

    .line 960
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 961
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 962
    throw p1
.end method

.method public setRepeatMode(III)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource",
            "repeatMode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 618
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 619
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 621
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 622
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 623
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 624
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 625
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_35

    .line 626
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_35

    .line 627
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setRepeatMode(III)V
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_3f

    .line 633
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 634
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 630
    :cond_35
    :try_start_35
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_3f

    .line 633
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 634
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3f
    move-exception p1

    .line 633
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 634
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 635
    throw p1
.end method

.method public skipToNext(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 537
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 538
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 540
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 541
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 542
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 543
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 544
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 545
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToNext(II)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 548
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 551
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 552
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 553
    throw p1
.end method

.method public skipToPosition(IIJ)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource",
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 597
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 598
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 600
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 601
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 602
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 603
    invoke-virtual {v0, p3, p4}, Landroid/os/Parcel;->writeLong(J)V

    .line 604
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_34

    .line 605
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_34

    .line 606
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3, p4}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPosition(IIJ)V
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_3e

    .line 612
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 613
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 609
    :cond_34
    :try_start_34
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_3e

    .line 612
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 613
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3e
    move-exception p1

    .line 612
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 613
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 614
    throw p1
.end method

.method public skipToPrevious(II)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "controlType",
            "audioSource"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 517
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 518
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 520
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 521
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 522
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 523
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 524
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 525
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPrevious(II)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 531
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 532
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 528
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 531
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 532
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 531
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 532
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 533
    throw p1
.end method

.method public unCollect(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "controlType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 658
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 659
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 661
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 662
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 663
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/16 v3, 0xa

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 664
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_2f

    .line 665
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->unCollect(I)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_39

    .line 671
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 672
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 668
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_39

    .line 671
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 672
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_39
    move-exception p1

    .line 671
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 672
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 673
    throw p1
.end method

.method public unregisterMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 498
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 499
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IMediaSourceCommonCMDAidlInterface"

    .line 501
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_14

    .line 502
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 503
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_36

    .line 504
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 505
    invoke-static {}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->unregisterMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_40

    .line 511
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 508
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 511
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_40
    move-exception p1

    .line 511
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 512
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 513
    throw p1
.end method
