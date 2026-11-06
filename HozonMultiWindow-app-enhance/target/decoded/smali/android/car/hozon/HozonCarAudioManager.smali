.class public final Landroid/car/hozon/HozonCarAudioManager;
.super Landroid/car/media/CarAudioManager;
.source "HozonCarAudioManager.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/media/CarAudioManager;-><init>(Landroid/car/Car;Landroid/os/IBinder;)V

    .line 44
    invoke-virtual {p1}, Landroid/car/Car;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroid/car/hozon/HozonCarAudioManager;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public disableFMSound()V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 178
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->disableFMSound()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "disableFMSound failed"

    .line 180
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 181
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public enableFMSound()V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 164
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->enableFMSound()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "enableFMSound failed"

    .line 166
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getAVASMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 600
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getAVASMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getAVASMode failed"

    .line 602
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 603
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getBestListeningSeatArea()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 535
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getBestListeningSeatArea()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getBestListeningSeatArea failed"

    .line 537
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 538
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getDuckEnable(I)Z
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 795
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkDuckTypeValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 797
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->getDuckEnable(I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string v0, "getDuckEnable failed"

    .line 799
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 800
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 803
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDuckEnable invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public getESEMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 462
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getESEMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getESEMode failed"

    .line 464
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 465
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getGroupDefaultVolume(I)I
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 656
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->getGroupDefaultVolume(I)I

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "getGroupDefaultVolume failed"

    .line 658
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 659
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getHWControlMediaVolState()Z
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 861
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getHWControlMediaVolState()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getHWControlMediaVolState failed"

    .line 863
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 864
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getHozonEqMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 548
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getHozonEqMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getHozonEqMode failed"

    .line 550
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 551
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getKTVMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 587
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getKTVMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getKTVMode failed"

    .line 589
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 590
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getLastAVASMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 613
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getLastAVASMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getLastAVASMode failed"

    .line 615
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 616
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getLastESEMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 481
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getLastESEMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getLastESEMode failed"

    .line 483
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 484
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getNavigationMixModeOnCallLocked()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 900
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getNavigationMixModeOnCallLocked()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getNavigationMixModeOnCallLocked failed"

    .line 902
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 903
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getPersonalAVAS()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 697
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getPersonalAVAS()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getPersonalAVAS failed"

    .line 699
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 700
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getPkgsAndUserIdForCurrentFocusHolders()[Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 150
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getPkgsAndUserIdForCurrentFocusHolders()[Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getPkgsAndUserIdForCurrentFocusHolders failed"

    .line 152
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getPkgsForCurrentFocusHolder()[Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    const/4 v0, 0x0

    .line 119
    invoke-virtual {p0, v0}, Landroid/car/hozon/HozonCarAudioManager;->getPkgsForCurrentFocusHolder(I)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPkgsForCurrentFocusHolder(I)[Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 134
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->getPkgsForCurrentFocusHolder(I)[Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "getPkgForCurrentFocusHolder failed"

    .line 136
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 137
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getSoundEffectMode()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 561
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getSoundEffectMode()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getSoundEffectMode failed"

    .line 563
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 564
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getSoundWavesMode()I
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 417
    invoke-virtual {p0}, Landroid/car/hozon/HozonCarAudioManager;->getESEMode()I

    move-result v0

    return v0
.end method

.method public getSpeedGainLevel()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 574
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->getSpeedGainLevel()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getSpeedGainLevel failed"

    .line 576
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 577
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getSuggestedGroupId()I
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 368
    invoke-virtual {p0, v0}, Landroid/car/hozon/HozonCarAudioManager;->getSuggestedGroupId(I)I

    move-result v0

    return v0
.end method

.method public getSuggestedGroupId(I)I
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 377
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->getSuggestedGroupId(I)I

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "getSuggestedGroupId failed"

    .line 379
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public isMicMuteForType(I)Z
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 324
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->isMicMuteForType(I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "isMicMuteForType failed"

    .line 326
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 327
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public isSportESEEnabled()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 522
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->isSportESEEnabled()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "isSportESEEnabled failed"

    .line 524
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 525
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public isVolumeGroupMuted(I)Z
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    const/4 v0, 0x0

    .line 223
    invoke-virtual {p0, v0, p1}, Landroid/car/hozon/HozonCarAudioManager;->isVolumeGroupMuted(II)Z

    move-result p1

    return p1
.end method

.method public isVolumeGroupMuted(II)Z
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 237
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/car/media/ICarAudio;->isVolumeGroupMuted(II)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string p2, "CAR.L"

    const-string v0, "getMuteForGroupId failed"

    .line 239
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2
.end method

.method public resetAudioSettings()V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 917
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0}, Landroid/car/media/ICarAudio;->resetAudioSettings()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "resetAudioSettings failed"

    .line 919
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 920
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public setAVASMode(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 289
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setAVASMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setAVASMode failed"

    .line 291
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 292
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setBMTLevel(II)V
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 59
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkBMTValid(I)Z

    .line 61
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/car/media/ICarAudio;->setBMTLevel(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "CAR.L"

    const-string v0, "setBMTLevel failed"

    .line 63
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2
.end method

.method public setBestListeningSeatArea(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 273
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setBestListeningSeatArea(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setBestListeningSeatArea failed"

    .line 275
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 276
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setDuckEnable(IZ)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 778
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkDuckTypeValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 780
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/car/media/ICarAudio;->setDuckEnable(IZ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "setDuckEnable failed"

    .line 782
    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 783
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2

    .line 786
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setDuckEnable invaild value "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setDynamicDuckCoeffRatio(F)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 821
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkDuckCoeffValid(F)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 823
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setDynamicDuckCoeffRatio(F)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "setDynamicDuckCoeffRatio failed"

    .line 825
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 826
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 829
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDynamicDuckCoeffRatio invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setESEMode(I)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 436
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkESEModeValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 439
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setESEMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "setESEMode failed"

    .line 441
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 445
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setESEMode invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setEnableSportESE(Z)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 503
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setEnableSportESE(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setEnableSportESE failed"

    .line 505
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 506
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setGroupDefaultVolume(II)V
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 635
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/car/media/ICarAudio;->setGroupDefaultVolume(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "CAR.L"

    const-string v0, "setGroupDefaultVolume failed"

    .line 637
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 638
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2
.end method

.method public setHWControlMediaVolState(Z)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 848
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setHWControlMediaVolState(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setHWControlMediaVolState failed"

    .line 850
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 851
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setHozonEqMode(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 340
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setHozonEqMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setHozonEqMode failed"

    .line 342
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 343
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setKTVMode(Z)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 356
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setKTVMode(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setKTVMode failed"

    .line 358
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 359
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setMicMuteForType(IZ)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 306
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    iget-object v1, p0, Landroid/car/hozon/HozonCarAudioManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    .line 307
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    .line 306
    invoke-interface {v0, p1, p2, v1, v2}, Landroid/car/media/ICarAudio;->setMicMuteForType(IZLjava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "CAR.L"

    const-string v0, "setMicMuteForType failed"

    .line 309
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 310
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2
.end method

.method public setMicRecordTypeState(IZ)V
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 723
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/car/media/ICarAudio;->setMicRecordTypeState(IZ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "CAR.L"

    const-string v0, "setMicRecordTypeState failed"

    .line 725
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 726
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2
.end method

.method public setNavigationMixModeOnCallLocked(I)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 882
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkNavigationMixModeValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 884
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setNavigationMixModeOnCallLocked(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "setNavigationMixModeOnCallLocked failed"

    .line 886
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 887
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 890
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setNavigationMixModeOnCallLocked invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setPersonalAVAS(I)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 679
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkPersonalAvasValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 681
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setPersonalAVAS(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "setPersonalAVAS failed"

    .line 683
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 684
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 687
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPersonalAVAS invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setSoundEffectMode(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 102
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkSoundStageValid(I)Z

    .line 104
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setSoundEffectMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setSoundEffectMode failed"

    .line 106
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setSoundWavesMode(I)V
    .locals 0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 401
    invoke-virtual {p0, p1}, Landroid/car/hozon/HozonCarAudioManager;->setESEMode(I)V

    return-void
.end method

.method public setSpeedGainLevel(I)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 252
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkSpeedGainLevelValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 254
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setSpeedGainLevel(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "setSpeedGainLevel failed"

    .line 256
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 257
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 260
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSpeedGainLevel invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setTrdSoundEQMode(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 79
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkGeqModeValid(I)Z

    .line 81
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setTrdSoundEQMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setTrdSoundEQMode failed"

    .line 83
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setVolumeGroupMute(IIZI)V
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 208
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/car/media/ICarAudio;->setVolumeGroupMute(IIZI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "CAR.L"

    const-string p3, "setMuteForGroupId failed"

    .line 210
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    new-instance p2, Landroid/car/CarNotConnectedException;

    invoke-direct {p2, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw p2
.end method

.method public setVolumeGroupMute(IZI)V
    .locals 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    const/4 v0, 0x0

    .line 193
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/car/hozon/HozonCarAudioManager;->setVolumeGroupMute(IIZI)V

    return-void
.end method

.method public setWelcomeSoundMode(I)V
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 748
    invoke-static {p1}, Landroid/car/hozon/HozonCarAudioConstants;->checkWelcomeModeValid(I)Z

    move-result v0

    const-string v1, "CAR.L"

    if-eqz v0, :cond_0

    .line 750
    :try_start_0
    invoke-virtual {p0}, Landroid/car/media/CarAudioManager;->getService()Landroid/car/media/ICarAudio;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/media/ICarAudio;->setWelcomeSoundMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "setWelcomeSoundMode failed"

    .line 752
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 753
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 756
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWelcomeSoundMode invaild value "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
