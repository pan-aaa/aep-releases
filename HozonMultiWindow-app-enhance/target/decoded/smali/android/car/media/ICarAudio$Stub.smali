.class public abstract Landroid/car/media/ICarAudio$Stub;
.super Landroid/os/Binder;
.source "ICarAudio.java"

# interfaces
.implements Landroid/car/media/ICarAudio;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/media/ICarAudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/media/ICarAudio$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.media.ICarAudio"

.field static final TRANSACTION_clearZoneIdForUid:I = 0x11

.field static final TRANSACTION_createAudioPatch:I = 0x9

.field static final TRANSACTION_disableFMSound:I = 0x1d

.field static final TRANSACTION_enableFMSound:I = 0x1c

.field static final TRANSACTION_getAVASMode:I = 0x34

.field static final TRANSACTION_getAudioZoneIds:I = 0xe

.field static final TRANSACTION_getBestListeningSeatArea:I = 0x2f

.field static final TRANSACTION_getDuckEnable:I = 0x3e

.field static final TRANSACTION_getESEMode:I = 0x2b

.field static final TRANSACTION_getExternalSources:I = 0x8

.field static final TRANSACTION_getGroupDefaultVolume:I = 0x37

.field static final TRANSACTION_getGroupMaxVolume:I = 0x3

.field static final TRANSACTION_getGroupMinVolume:I = 0x4

.field static final TRANSACTION_getGroupVolume:I = 0x5

.field static final TRANSACTION_getHWControlMediaVolState:I = 0x41

.field static final TRANSACTION_getHozonEqMode:I = 0x30

.field static final TRANSACTION_getInputDevicesForZoneId:I = 0x13

.field static final TRANSACTION_getKTVMode:I = 0x33

.field static final TRANSACTION_getLastAVASMode:I = 0x35

.field static final TRANSACTION_getLastESEMode:I = 0x2c

.field static final TRANSACTION_getNavigationMixModeOnCallLocked:I = 0x43

.field static final TRANSACTION_getOutputDeviceAddressForUsage:I = 0x12

.field static final TRANSACTION_getPersonalAVAS:I = 0x39

.field static final TRANSACTION_getPkgsAndUserIdForCurrentFocusHolders:I = 0x18

.field static final TRANSACTION_getPkgsAndUserIdForCurrentFocusHoldersByZoneId:I = 0x17

.field static final TRANSACTION_getPkgsForCurrentFocusHolder:I = 0x16

.field static final TRANSACTION_getSoundEffectMode:I = 0x31

.field static final TRANSACTION_getSoundWavesMode:I = 0x29

.field static final TRANSACTION_getSpeedGainLevel:I = 0x32

.field static final TRANSACTION_getSuggestedGroupId:I = 0x27

.field static final TRANSACTION_getUsagesForVolumeGroupId:I = 0xd

.field static final TRANSACTION_getVolumeGroupCount:I = 0xb

.field static final TRANSACTION_getVolumeGroupIdForUsage:I = 0xc

.field static final TRANSACTION_getZoneIdForUid:I = 0xf

.field static final TRANSACTION_isDynamicRoutingEnabled:I = 0x1

.field static final TRANSACTION_isMicMuteForType:I = 0x24

.field static final TRANSACTION_isSportESEEnabled:I = 0x2e

.field static final TRANSACTION_isVolumeGroupMuted:I = 0x1f

.field static final TRANSACTION_registerVolumeCallback:I = 0x14

.field static final TRANSACTION_releaseAudioPatch:I = 0xa

.field static final TRANSACTION_resetAudioSettings:I = 0x3b

.field static final TRANSACTION_setAVASMode:I = 0x22

.field static final TRANSACTION_setBMTLevel:I = 0x19

.field static final TRANSACTION_setBalanceTowardRight:I = 0x7

.field static final TRANSACTION_setBestListeningSeatArea:I = 0x21

.field static final TRANSACTION_setDuckEnable:I = 0x3d

.field static final TRANSACTION_setDynamicDuckCoeffRatio:I = 0x3f

.field static final TRANSACTION_setESEMode:I = 0x2a

.field static final TRANSACTION_setEnableSportESE:I = 0x2d

.field static final TRANSACTION_setFadeTowardFront:I = 0x6

.field static final TRANSACTION_setGroupDefaultVolume:I = 0x36

.field static final TRANSACTION_setGroupVolume:I = 0x2

.field static final TRANSACTION_setHWControlMediaVolState:I = 0x40

.field static final TRANSACTION_setHozonEqMode:I = 0x25

.field static final TRANSACTION_setKTVMode:I = 0x26

.field static final TRANSACTION_setMicMuteForType:I = 0x23

.field static final TRANSACTION_setMicRecordTypeState:I = 0x3a

.field static final TRANSACTION_setNavigationMixModeOnCallLocked:I = 0x42

.field static final TRANSACTION_setPersonalAVAS:I = 0x38

.field static final TRANSACTION_setSoundEffectMode:I = 0x1b

.field static final TRANSACTION_setSoundWavesMode:I = 0x28

.field static final TRANSACTION_setSpeedGainLevel:I = 0x1e

.field static final TRANSACTION_setTrdSoundEQMode:I = 0x1a

.field static final TRANSACTION_setVolumeGroupMute:I = 0x20

.field static final TRANSACTION_setWelcomeSoundMode:I = 0x3c

.field static final TRANSACTION_setZoneIdForUid:I = 0x10

.field static final TRANSACTION_unregisterVolumeCallback:I = 0x15


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 276
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "android.car.media.ICarAudio"

    .line 277
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/media/ICarAudio;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "android.car.media.ICarAudio"

    .line 288
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 289
    instance-of v1, v0, Landroid/car/media/ICarAudio;

    if-eqz v1, :cond_1

    .line 290
    check-cast v0, Landroid/car/media/ICarAudio;

    return-object v0

    .line 292
    :cond_1
    new-instance v0, Landroid/car/media/ICarAudio$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/car/media/ICarAudio$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Landroid/car/media/ICarAudio;
    .locals 1

    .line 2438
    sget-object v0, Landroid/car/media/ICarAudio$Stub$Proxy;->sDefaultImpl:Landroid/car/media/ICarAudio;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/media/ICarAudio;)Z
    .locals 1

    .line 2428
    sget-object v0, Landroid/car/media/ICarAudio$Stub$Proxy;->sDefaultImpl:Landroid/car/media/ICarAudio;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 2432
    sput-object p0, Landroid/car/media/ICarAudio$Stub$Proxy;->sDefaultImpl:Landroid/car/media/ICarAudio;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 2429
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
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "android.car.media.ICarAudio"

    if-eq p1, v0, :cond_9

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    .line 965
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 957
    :pswitch_0
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 958
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getNavigationMixModeOnCallLocked()I

    move-result p1

    .line 959
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 960
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 948
    :pswitch_1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 950
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 951
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setNavigationMixModeOnCallLocked(I)V

    .line 952
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 940
    :pswitch_2
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 941
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getHWControlMediaVolState()Z

    move-result p1

    .line 942
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 943
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 931
    :pswitch_3
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 933
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_0

    move v0, v1

    .line 934
    :cond_0
    invoke-interface {p0, v0}, Landroid/car/media/ICarAudio;->setHWControlMediaVolState(Z)V

    .line 935
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 922
    :pswitch_4
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 924
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 925
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setDynamicDuckCoeffRatio(F)V

    .line 926
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 912
    :pswitch_5
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 914
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 915
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getDuckEnable(I)Z

    move-result p1

    .line 916
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 917
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 901
    :pswitch_6
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 903
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 905
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_1

    move v0, v1

    .line 906
    :cond_1
    invoke-interface {p0, p1, v0}, Landroid/car/media/ICarAudio;->setDuckEnable(IZ)V

    .line 907
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 892
    :pswitch_7
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 894
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 895
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setWelcomeSoundMode(I)V

    .line 896
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 885
    :pswitch_8
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 886
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->resetAudioSettings()V

    .line 887
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 874
    :pswitch_9
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 876
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 878
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_2

    move v0, v1

    .line 879
    :cond_2
    invoke-interface {p0, p1, v0}, Landroid/car/media/ICarAudio;->setMicRecordTypeState(IZ)V

    .line 880
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 866
    :pswitch_a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 867
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getPersonalAVAS()I

    move-result p1

    .line 868
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 869
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 857
    :pswitch_b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 859
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 860
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setPersonalAVAS(I)V

    .line 861
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 847
    :pswitch_c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 849
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 850
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getGroupDefaultVolume(I)I

    move-result p1

    .line 851
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 852
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 836
    :pswitch_d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 838
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 840
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 841
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->setGroupDefaultVolume(II)V

    .line 842
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 828
    :pswitch_e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 829
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getLastAVASMode()I

    move-result p1

    .line 830
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 831
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 820
    :pswitch_f
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 821
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getAVASMode()I

    move-result p1

    .line 822
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 823
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 812
    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 813
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getKTVMode()I

    move-result p1

    .line 814
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 815
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 804
    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 805
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getSpeedGainLevel()I

    move-result p1

    .line 806
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 807
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 796
    :pswitch_12
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 797
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getSoundEffectMode()I

    move-result p1

    .line 798
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 799
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 788
    :pswitch_13
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 789
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getHozonEqMode()I

    move-result p1

    .line 790
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 791
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 780
    :pswitch_14
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 781
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getBestListeningSeatArea()I

    move-result p1

    .line 782
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 783
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 772
    :pswitch_15
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 773
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->isSportESEEnabled()I

    move-result p1

    .line 774
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 775
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 763
    :pswitch_16
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 765
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_3

    move v0, v1

    .line 766
    :cond_3
    invoke-interface {p0, v0}, Landroid/car/media/ICarAudio;->setEnableSportESE(Z)V

    .line 767
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 755
    :pswitch_17
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 756
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getLastESEMode()I

    move-result p1

    .line 757
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 758
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 747
    :pswitch_18
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 748
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getESEMode()I

    move-result p1

    .line 749
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 750
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 738
    :pswitch_19
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 740
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 741
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setESEMode(I)V

    .line 742
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 730
    :pswitch_1a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 731
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getSoundWavesMode()I

    move-result p1

    .line 732
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 733
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 721
    :pswitch_1b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 723
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 724
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setSoundWavesMode(I)V

    .line 725
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 711
    :pswitch_1c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 713
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 714
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getSuggestedGroupId(I)I

    move-result p1

    .line 715
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 716
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 702
    :pswitch_1d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 704
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_4

    move v0, v1

    .line 705
    :cond_4
    invoke-interface {p0, v0}, Landroid/car/media/ICarAudio;->setKTVMode(Z)V

    .line 706
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 693
    :pswitch_1e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 695
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 696
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setHozonEqMode(I)V

    .line 697
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 683
    :pswitch_1f
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 685
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 686
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->isMicMuteForType(I)Z

    move-result p1

    .line 687
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 688
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 668
    :pswitch_20
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 670
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 672
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_5

    move v0, v1

    .line 674
    :cond_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 676
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 677
    invoke-interface {p0, p1, v0, p4, p2}, Landroid/car/media/ICarAudio;->setMicMuteForType(IZLjava/lang/String;I)V

    .line 678
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 659
    :pswitch_21
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 661
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 662
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setAVASMode(I)V

    .line 663
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 650
    :pswitch_22
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 652
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 653
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setBestListeningSeatArea(I)V

    .line 654
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 635
    :pswitch_23
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 637
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 639
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 641
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_6

    move v0, v1

    .line 643
    :cond_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 644
    invoke-interface {p0, p1, p4, v0, p2}, Landroid/car/media/ICarAudio;->setVolumeGroupMute(IIZI)V

    .line 645
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 623
    :pswitch_24
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 625
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 627
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 628
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->isVolumeGroupMuted(II)Z

    move-result p1

    .line 629
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 630
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 614
    :pswitch_25
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 616
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 617
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setSpeedGainLevel(I)V

    .line 618
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 607
    :pswitch_26
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 608
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->disableFMSound()V

    .line 609
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 600
    :pswitch_27
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 601
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->enableFMSound()V

    .line 602
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 591
    :pswitch_28
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 593
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 594
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setSoundEffectMode(I)V

    .line 595
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 582
    :pswitch_29
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 584
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 585
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setTrdSoundEQMode(I)V

    .line 586
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 571
    :pswitch_2a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 573
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 575
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 576
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->setBMTLevel(II)V

    .line 577
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 563
    :pswitch_2b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 564
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getPkgsAndUserIdForCurrentFocusHolders()[Ljava/lang/String;

    move-result-object p1

    .line 565
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 566
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    return v1

    .line 553
    :pswitch_2c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 555
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 556
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getPkgsAndUserIdForCurrentFocusHoldersByZoneId(I)[Ljava/lang/String;

    move-result-object p1

    .line 557
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 558
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    return v1

    .line 543
    :pswitch_2d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 545
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 546
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getPkgsForCurrentFocusHolder(I)[Ljava/lang/String;

    move-result-object p1

    .line 547
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 548
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    return v1

    .line 534
    :pswitch_2e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 536
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 537
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->unregisterVolumeCallback(Landroid/os/IBinder;)V

    .line 538
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 525
    :pswitch_2f
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 527
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 528
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->registerVolumeCallback(Landroid/os/IBinder;)V

    .line 529
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 515
    :pswitch_30
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 517
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 518
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getInputDevicesForZoneId(I)Ljava/util/List;

    move-result-object p1

    .line 519
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 520
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return v1

    .line 503
    :pswitch_31
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 505
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 507
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 508
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->getOutputDeviceAddressForUsage(II)Ljava/lang/String;

    move-result-object p1

    .line 509
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 510
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 493
    :pswitch_32
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 495
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 496
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->clearZoneIdForUid(I)Z

    move-result p1

    .line 497
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 498
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 481
    :pswitch_33
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 483
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 485
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 486
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->setZoneIdForUid(II)Z

    move-result p1

    .line 487
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 488
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 471
    :pswitch_34
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 473
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 474
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getZoneIdForUid(I)I

    move-result p1

    .line 475
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 476
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 463
    :pswitch_35
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 464
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getAudioZoneIds()[I

    move-result-object p1

    .line 465
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 466
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeIntArray([I)V

    return v1

    .line 451
    :pswitch_36
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 453
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 455
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 456
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->getUsagesForVolumeGroupId(II)[I

    move-result-object p1

    .line 457
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 458
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeIntArray([I)V

    return v1

    .line 439
    :pswitch_37
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 441
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 443
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 444
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->getVolumeGroupIdForUsage(II)I

    move-result p1

    .line 445
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 446
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 429
    :pswitch_38
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 431
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 432
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->getVolumeGroupCount(I)I

    move-result p1

    .line 433
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 434
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 415
    :pswitch_39
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 417
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_7

    .line 418
    sget-object p1, Landroid/car/media/CarAudioPatchHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/media/CarAudioPatchHandle;

    goto :goto_0

    :cond_7
    const/4 p1, 0x0

    .line 423
    :goto_0
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->releaseAudioPatch(Landroid/car/media/CarAudioPatchHandle;)V

    .line 424
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 395
    :pswitch_3a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 397
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 399
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 401
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 402
    invoke-interface {p0, p1, p4, p2}, Landroid/car/media/ICarAudio;->createAudioPatch(Ljava/lang/String;II)Landroid/car/media/CarAudioPatchHandle;

    move-result-object p1

    .line 403
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_8

    .line 405
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 406
    invoke-virtual {p1, p3, v1}, Landroid/car/media/CarAudioPatchHandle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    .line 409
    :cond_8
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1
    return v1

    .line 387
    :pswitch_3b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 388
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->getExternalSources()[Ljava/lang/String;

    move-result-object p1

    .line 389
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 390
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    return v1

    .line 378
    :pswitch_3c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 380
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 381
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setBalanceTowardRight(F)V

    .line 382
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 369
    :pswitch_3d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 371
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 372
    invoke-interface {p0, p1}, Landroid/car/media/ICarAudio;->setFadeTowardFront(F)V

    .line 373
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 357
    :pswitch_3e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 359
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 361
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 362
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->getGroupVolume(II)I

    move-result p1

    .line 363
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 364
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 345
    :pswitch_3f
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 347
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 349
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 350
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->getGroupMinVolume(II)I

    move-result p1

    .line 351
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 352
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 333
    :pswitch_40
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 335
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 337
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 338
    invoke-interface {p0, p1, p2}, Landroid/car/media/ICarAudio;->getGroupMaxVolume(II)I

    move-result p1

    .line 339
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 340
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 318
    :pswitch_41
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 320
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 322
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 324
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 326
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 327
    invoke-interface {p0, p1, p4, v0, p2}, Landroid/car/media/ICarAudio;->setGroupVolume(IIII)V

    .line 328
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 310
    :pswitch_42
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 311
    invoke-interface {p0}, Landroid/car/media/ICarAudio;->isDynamicRoutingEnabled()Z

    move-result p1

    .line 312
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 313
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 305
    :cond_9
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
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
