.class public final Landroid/car/media/CarPlayerManager;
.super Landroid/car/CarManagerBase;
.source "CarPlayerManager.java"


# static fields
.field public static final ACTION_ALH_MUSIC_STATUS_CHANGED:Ljava/lang/String; = "android.car.intent.action._ALH_MUSIC_STATUS_CHANGED"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALH_MUSIC_PAUSE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALH_MUSIC_PLAY:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_0:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_1:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_2:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_3:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_4:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_5:I = 0x5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final ALM_COLOR_PROFILE_ID_6:I = 0x6
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final EXTRA_ALH_MUSIC_STATUS:Ljava/lang/String; = "android.car.intent.extra.ALH_MUSIC_STATUS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FFT_BYTE_SIZE:I = 0x200


# instance fields
.field private final mService:Landroid/car/media/ICarPlayer;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 21
    invoke-static {p2}, Landroid/car/media/ICarPlayer$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/media/ICarPlayer;

    move-result-object p1

    iput-object p1, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    return-void
.end method


# virtual methods
.method public getBrightness()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 211
    :try_start_0
    iget-object v0, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    invoke-interface {v0}, Landroid/car/media/ICarPlayer;->getBrightness()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getBrightness failed"

    .line 213
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 214
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getColorProfileId()I
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 177
    :try_start_0
    iget-object v0, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    invoke-interface {v0}, Landroid/car/media/ICarPlayer;->getColorProfileId()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getColorProfileId failed"

    .line 179
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getFft()[B
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 143
    :try_start_0
    iget-object v0, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    invoke-interface {v0}, Landroid/car/media/ICarPlayer;->getFft()[B

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "getFft failed"

    .line 145
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public isPlayingMusic()Z
    .locals 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 228
    :try_start_0
    iget-object v0, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    invoke-interface {v0}, Landroid/car/media/ICarPlayer;->isPlayingMusic()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "CAR.L"

    const-string v2, "isPlayingMusic failed"

    .line 230
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 231
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public onCarDisconnected()V
    .locals 0

    return-void
.end method

.method public releaseVisualizer()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "CAR.L"

    const-string v1, "CarPlayerManager releaseVisualizer API has been deprecated. Do not use."

    .line 131
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setBrightness(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 194
    :try_start_0
    iget-object v0, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    invoke-interface {v0, p1}, Landroid/car/media/ICarPlayer;->setBrightness(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setBrightness failed"

    .line 196
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 197
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setColorProfileId(I)V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 160
    :try_start_0
    iget-object v0, p0, Landroid/car/media/CarPlayerManager;->mService:Landroid/car/media/ICarPlayer;

    invoke-interface {v0, p1}, Landroid/car/media/ICarPlayer;->setColorProfileId(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "CAR.L"

    const-string v1, "setColorProfileId failed"

    .line 162
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, p1}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setupVisualizer(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string p1, "CAR.L"

    const-string v0, "CarPlayerManager setupVisualizer API has been deprecated. Do not use."

    .line 123
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
