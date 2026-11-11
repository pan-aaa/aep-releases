.class public Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
.super Ljava/lang/Object;
.source "MediaStatusManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;,
        Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$Holder;
    }
.end annotation


# instance fields
.field private volatile audioConnected:Z

.field private final canNewSongRunnable:Ljava/lang/Runnable;

.field private executorService:Ljava/util/concurrent/ExecutorService;

.field private isAudioBound:Z

.field private isMediaBound:Z

.field private isPlayedForSource:I

.field private final mAudioServiceConnection:Landroid/content/ServiceConnection;

.field private mBtConnectState:I

.field private mBtReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private volatile mCurrentPlaySource:I

.field private final mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private final mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

.field private mIAudioSourceInfoInterface:Lof/mediaserver/hz/IAudioSourceInfoInterface;

.field private mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

.field private final mIMediaSourceCommonCMDCallback:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

.field private final mMediaServerConnection:Landroid/content/ServiceConnection;

.field private mMediaServicelInterface:Lof/mediaserver/hz/MediaServicelInterface;

.field private mUsbConnectState:I

.field private volatile mediaConnected:Z

.field private netEaseRepeatMode:I

.field private qqRepeatMode:I

.field private receiver:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;

.field private usbRepeatMode:I


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isAudioBound:Z

    .line 59
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isMediaBound:Z

    .line 60
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->audioConnected:Z

    .line 61
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->receiver:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;

    const/4 v0, 0x5

    .line 68
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    const/4 v0, -0x1

    .line 69
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isPlayedForSource:I

    const/16 v0, 0xa

    .line 71
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    const/16 v0, 0x14

    .line 73
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    const/4 v0, 0x2

    .line 78
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    .line 79
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    .line 80
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    .line 204
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtReceiver:Landroid/content/BroadcastReceiver;

    .line 327
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mAudioServiceConnection:Landroid/content/ServiceConnection;

    .line 351
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mMediaServerConnection:Landroid/content/ServiceConnection;

    .line 375
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 490
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    .line 681
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$6;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$6;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDCallback:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

    .line 706
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$DyTDAZhca9R9Z4UllU40ADly7Pw;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$DyTDAZhca9R9Z4UllU40ADly7Pw;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;

    const-string v0, "MediaStatusManager"

    const-string v1, "new MediaStatusManager"

    .line 93
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;)V
    .registers 2

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;-><init>()V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->unBindMediaServer()V

    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    return p0
.end method

.method static synthetic access$1102(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    return p1
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncUsbRepeatMode()V

    return-void
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    return p0
.end method

.method static synthetic access$1302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    return p1
.end method

.method static synthetic access$1400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoInterface;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceInfoInterface:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/IAudioSourceInfoInterface;)Lof/mediaserver/hz/IAudioSourceInfoInterface;
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceInfoInterface:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/MediaServicelInterface;)Lof/mediaserver/hz/MediaServicelInterface;
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mMediaServicelInterface:Lof/mediaserver/hz/MediaServicelInterface;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDCallback:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Landroid/os/IBinder$DeathRecipient;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->onMediaServiceConnected()V

    return-void
.end method

.method static synthetic access$2100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Ljava/lang/Runnable;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isPlayedForSource:I

    return p0
.end method

.method static synthetic access$2202(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isPlayedForSource:I

    return p1
.end method

.method static synthetic access$2300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Ljava/lang/Runnable;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaInfoChanged(IZ)V

    return-void
.end method

.method static synthetic access$2500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    return p0
.end method

.method static synthetic access$2502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    return p1
.end method

.method static synthetic access$2600(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    return p0
.end method

.method static synthetic access$2602(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    return p1
.end method

.method static synthetic access$2700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    return p0
.end method

.method static synthetic access$2702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)I
    .registers 2

    .line 49
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isAudioBound:Z

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isAudioBound:Z

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->bindAudioServer()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->audioConnected:Z

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->audioConnected:Z

    return p1
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->unBindAudioServer()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isMediaBound:Z

    return p0
.end method

.method static synthetic access$702(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isMediaBound:Z

    return p1
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->bindMediaServer()V

    return-void
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    return p0
.end method

.method static synthetic access$902(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    return p1
.end method

.method private bindAudioServer()V
    .registers 5

    .line 276
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 277
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "of.mediaserver.hz"

    const-string v3, "of.mediaserver.hz.service.MediaService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 278
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mAudioServiceConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 279
    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isAudioBound:Z

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bindAudioServer: mAudioServiceConnection = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mAudioServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private bindMediaServer()V
    .registers 5

    .line 284
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "of.mediaserver.hz.service.MediaService.commonControl"

    .line 285
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 286
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "of.mediaserver.hz"

    const-string v3, "of.mediaserver.hz.service.MediaService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 287
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mMediaServerConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 288
    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isMediaBound:Z

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bindMediaServer: mMediaServerConnection = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mMediaServerConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
    .registers 1

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$Holder;->access$100()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$mediaInfoChanged$6(ZI)V
    .registers 2

    if-eqz p0, :cond_9

    .line 700
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setNewSongAudioSource(I)V

    .line 702
    :cond_9
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaInfoChanged(I)V

    return-void
.end method

.method static synthetic lambda$new$7()V
    .registers 2

    .line 706
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setNewSongAudioSource(I)V

    return-void
.end method

.method static synthetic lambda$null$0()V
    .registers 2

    .line 403
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaInfoChanged(I)V

    return-void
.end method

.method static synthetic lambda$null$1()V
    .registers 2

    .line 408
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mediaInfoChanged(I)V

    return-void
.end method

.method static synthetic lambda$syncNetEaseRepeatMode$5(I)V
    .registers 3

    .line 486
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->repeatModeChanged(II)V

    return-void
.end method

.method static synthetic lambda$syncQQRepeatMode$4(I)V
    .registers 3

    .line 465
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->repeatModeChanged(II)V

    return-void
.end method

.method static synthetic lambda$syncUsbRepeatMode$3(I)V
    .registers 3

    .line 444
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->repeatModeChanged(II)V

    return-void
.end method

.method private mediaInfoChanged(IZ)V
    .registers 6

    if-eqz p2, :cond_e

    .line 694
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 695
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;J)V

    .line 698
    :cond_e
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;

    invoke-direct {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;-><init>(ZI)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onMediaServiceConnected()V
    .registers 2

    .line 392
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$QGnL2w0vM0dCEq7SkpLQ6SXgH4g;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$QGnL2w0vM0dCEq7SkpLQ6SXgH4g;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private registerBroadcastReceiver()V
    .registers 4

    .line 124
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$1;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->receiver:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;

    .line 125
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "of.mediaserver.hz.ACTION_MEDIA_SERVER_START"

    .line 126
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "of.mediaserver.hz.uDisk.state"

    .line 127
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 128
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->receiver:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$BindServerBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string v0, "MediaStatusManager"

    const-string v1, "registerBroadcastReceiver"

    .line 129
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.bluetooth.a2dp-sink.profile.action.CONNECTION_STATE_CHANGED"

    .line 133
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 134
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.ACL_CONNECTED"

    .line 135
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.ACL_DISCONNECTED"

    .line 136
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    .line 137
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 138
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private runOnThread(Ljava/lang/Runnable;)V
    .registers 3

    .line 875
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->executorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_b

    const/4 v0, 0x2

    .line 876
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 878
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private syncNetEaseRepeatMode()V
    .registers 5

    .line 470
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-nez v0, :cond_5

    return-void

    .line 473
    :cond_5
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    const/4 v2, 0x0

    const/16 v3, 0x8

    .line 476
    :try_start_a
    invoke-interface {v0, v2, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getRepeatMode(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_31

    const/4 v2, 0x3

    if-eq v0, v2, :cond_31

    const/4 v0, 0x2

    .line 478
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_19} :catch_1a

    goto :goto_31

    :catch_1a
    move-exception v0

    .line 481
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "syncNetEaseRepeatMode"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaStatusManager"

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    :cond_31
    :goto_31
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    if-eq v0, v1, :cond_3d

    .line 486
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$mU2Qa4A_TXd0Ny_3CpyBlpRe8P0;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$mU2Qa4A_TXd0Ny_3CpyBlpRe8P0;-><init>(I)V

    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    :cond_3d
    return-void
.end method

.method private syncQQRepeatMode()V
    .registers 5

    .line 449
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-nez v0, :cond_5

    return-void

    .line 452
    :cond_5
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    const/4 v2, 0x0

    const/4 v3, 0x5

    .line 455
    :try_start_9
    invoke-interface {v0, v2, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getRepeatMode(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_30

    const/4 v2, 0x3

    if-eq v0, v2, :cond_30

    const/4 v0, 0x2

    .line 457
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_18} :catch_19

    goto :goto_30

    :catch_19
    move-exception v0

    .line 460
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "syncQQRepeatModeException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaStatusManager"

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    :cond_30
    :goto_30
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    if-eq v0, v1, :cond_3c

    .line 465
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$7_38kNEl6jBbPhHPJ9rqEz-wwFY;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$7_38kNEl6jBbPhHPJ9rqEz-wwFY;-><init>(I)V

    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    :cond_3c
    return-void
.end method

.method private syncUsbRepeatMode()V
    .registers 5

    .line 428
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-nez v0, :cond_5

    return-void

    .line 431
    :cond_5
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 434
    :try_start_9
    invoke-interface {v0, v2, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getRepeatMode(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2f

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2f

    .line 436
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_17} :catch_18

    goto :goto_2f

    :catch_18
    move-exception v0

    .line 439
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "syncUsbRepeatModeException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MediaStatusManager"

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    :cond_2f
    :goto_2f
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    if-eq v0, v1, :cond_3b

    .line 444
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$6gFyBJDIq6vaJ27umLUK3zg2yBg;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$6gFyBJDIq6vaJ27umLUK3zg2yBg;-><init>(I)V

    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    :cond_3b
    return-void
.end method

.method private unBindAudioServer()V
    .registers 4

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unBindAudioServer: audioConnected = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->audioConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->audioConnected:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceInfoInterface:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    if-eqz v0, :cond_30

    .line 296
    :try_start_21
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    invoke-interface {v0, v2}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_unregisterAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_26} :catch_27

    goto :goto_2b

    :catch_27
    move-exception v0

    .line 298
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_2b
    const/4 v0, 0x0

    .line 300
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceInfoInterface:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    .line 301
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->audioConnected:Z

    .line 303
    :cond_30
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isAudioBound:Z

    if-eqz v0, :cond_3d

    .line 304
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mAudioServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 305
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isAudioBound:Z

    :cond_3d
    return-void
.end method

.method private unBindMediaServer()V
    .registers 4

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unBindMediaServer: mediaConnected = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_30

    .line 314
    :try_start_21
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDCallback:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;

    invoke-interface {v0, v2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->unregisterMediaSourceCommonCMDListener(Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_26} :catch_27

    goto :goto_2b

    :catch_27
    move-exception v0

    .line 316
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_2b
    const/4 v0, 0x0

    .line 318
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    .line 319
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    .line 321
    :cond_30
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isMediaBound:Z

    if-eqz v0, :cond_3d

    .line 322
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mMediaServerConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 323
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->isMediaBound:Z

    :cond_3d
    return-void
.end method


# virtual methods
.method public bindAndRegister(Landroid/content/Context;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mContext:Landroid/content/Context;

    .line 98
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->registerBroadcastReceiver()V

    .line 99
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->bindAudioServer()V

    .line 100
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->bindMediaServer()V

    return-void
.end method

.method public controlChangeFavState(I)V
    .registers 5

    .line 855
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-nez v0, :cond_19

    const-string p1, "MediaStatusManager"

    const-string v0, "controlChangeFavState mediaInfo is null"

    .line 857
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 860
    :cond_19
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v0

    .line 861
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v1

    if-nez v0, :cond_26

    const-string v2, "\u6536\u85cf"

    goto :goto_28

    :cond_26
    const-string v2, "\u53d6\u6d88\u6536\u85cf"

    :goto_28
    invoke-virtual {v1, p1, v2}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 863
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;

    invoke-direct {v1, p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public controlChangeRepeatMode(I)V
    .registers 7

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x2

    if-ne p1, v0, :cond_d

    .line 818
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    goto :goto_19

    :cond_d
    const/4 v1, 0x5

    if-ne p1, v1, :cond_13

    .line 820
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    goto :goto_19

    :cond_13
    const/16 v1, 0x8

    if-ne p1, v1, :cond_64

    .line 822
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    :goto_19
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v1, v3, :cond_22

    const-string v0, "\u968f\u673a\u64ad\u653e"

    move-object v1, v0

    move v0, v2

    goto :goto_33

    :cond_22
    if-ne v1, v2, :cond_27

    const-string v1, "\u987a\u5e8f\u64ad\u653e"

    goto :goto_33

    :cond_27
    if-ne v1, v0, :cond_2e

    const-string v0, "\u5355\u66f2\u5faa\u73af"

    move-object v1, v0

    move v0, v3

    goto :goto_33

    :cond_2e
    const-string v0, ""

    move v4, v1

    move-object v1, v0

    move v0, v4

    .line 840
    :goto_33
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "controlRepeatMode audioSource="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", newRepeatMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MediaStatusManager"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 841
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 843
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$z7xFiDPuBjcBUVPFkvtZvkSMYGU;

    invoke-direct {v1, p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$z7xFiDPuBjcBUVPFkvtZvkSMYGU;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;II)V

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    :cond_64
    return-void
.end method

.method public controlMediaNext(I)V
    .registers 4

    .line 789
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    return-void

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaNext audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 790
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v0

    const-string v1, "\u4e0b\u4e00\u9996"

    invoke-virtual {v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 791
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4Dty9g53X9bwJpQCzd1lCrtx8AM;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4Dty9g53X9bwJpQCzd1lCrtx8AM;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public controlMediaPause(I)V
    .registers 4

    .line 762
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    return-void

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaPause audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 763
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$l_5LX8uoF47gVKuYh1ZWkCpMh_w;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$l_5LX8uoF47gVKuYh1ZWkCpMh_w;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public controlMediaPlay(I)V
    .registers 5

    .line 743
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    return-void

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaPlay audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_29

    .line 744
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    if-eqz v0, :cond_36

    :cond_29
    const/4 v0, 0x2

    if-ne p1, v0, :cond_57

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    const/16 v2, 0xa

    if-eq v0, v2, :cond_36

    const/16 v2, 0xd

    if-ne v0, v2, :cond_57

    .line 746
    :cond_36
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "controlMediaPlay mBtConnectState="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mUsbConnectState="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 750
    :cond_57
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$qrKD7Q-_VxXrIilfI0aqho-PUIQ;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$qrKD7Q-_VxXrIilfI0aqho-PUIQ;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public controlMediaPosition(II)V
    .registers 5

    .line 803
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v1, 0x5

    invoke-static {p1, v1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    return-void

    :cond_b
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onSeek(II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaPosition audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 804
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;II)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public controlMediaPrev(I)V
    .registers 4

    .line 775
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    return-void

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaPrev audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 776
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v0

    const-string v1, "\u4e0a\u4e00\u9996"

    invoke-virtual {v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 777
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getBtConnectState()I
    .registers 2

    .line 104
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    return v0
.end method

.method public getCurrentRadioSource()Ljava/lang/String;
    .registers 2

    const-string v0, "fmmusic"

    return-object v0
.end method

.method public getNetEaseRepeatMode()I
    .registers 2

    .line 120
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    return v0
.end method

.method public getQQRepeatMode()I
    .registers 2

    .line 116
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    return v0
.end method

.method public getUsbConnectState()I
    .registers 2

    .line 108
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    return v0
.end method

.method public getUsbRepeatMode()I
    .registers 2

    .line 112
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    return v0
.end method

.method public synthetic lambda$controlChangeFavState$16$MediaStatusManager(IZ)V
    .registers 5

    .line 865
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_1b

    .line 866
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    if-nez p2, :cond_12

    const/4 p2, 0x1

    goto :goto_13

    :cond_12
    move p2, v1

    :goto_13
    invoke-interface {v0, v1, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setFavState(IIZ)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_16} :catch_17

    goto :goto_1b

    :catch_17
    move-exception p1

    .line 869
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public synthetic lambda$controlChangeRepeatMode$15$MediaStatusManager(II)V
    .registers 5

    .line 845
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_16

    .line 846
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setRepeatMode(III)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception p1

    .line 849
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public synthetic lambda$controlMediaNext$13$MediaStatusManager(I)V
    .registers 4

    .line 793
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_16

    .line 794
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToNext(II)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception p1

    .line 797
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public synthetic lambda$controlMediaPause$11$MediaStatusManager(I)V
    .registers 4

    .line 765
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_16

    .line 766
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->pause(II)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception p1

    .line 769
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public synthetic lambda$controlMediaPlay$10$MediaStatusManager(I)V
    .registers 4

    .line 752
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_16

    .line 753
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->play(II)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception p1

    .line 756
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public synthetic lambda$controlMediaPosition$14$MediaStatusManager(II)V
    .registers 7

    .line 806
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_17

    .line 807
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    int-to-long v2, p2

    invoke-interface {v0, v1, p1, v2, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPosition(IIJ)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_12} :catch_13

    goto :goto_17

    :catch_13
    move-exception p1

    .line 810
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_17
    :goto_17
    return-void
.end method

.method public synthetic lambda$controlMediaPrev$12$MediaStatusManager(I)V
    .registers 4

    .line 779
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_16

    .line 780
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPrevious(II)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception p1

    .line 783
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public synthetic lambda$onMediaServiceConnected$2$MediaStatusManager()V
    .registers 7

    const-string v0, "MediaStatusManager"

    .line 394
    :try_start_2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I

    move-result v1

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMediaServiceConnected mCurrentPlaySource="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v1, v2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V

    :cond_2f
    const/4 v1, 0x0

    .line 398
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    .line 399
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v3, 0x1

    invoke-interface {v2, v3, v1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I

    move-result v2

    const/16 v4, 0x14

    if-eq v2, v4, :cond_3f

    .line 401
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    .line 403
    :cond_3f
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;

    invoke-static {v3}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    .line 405
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_55

    .line 407
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    .line 408
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;

    invoke-static {v4}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    .line 410
    :cond_55
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onMediaServiceConnected btState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", usbState="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    if-ne v3, v2, :cond_78

    .line 413
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncUsbRepeatMode()V

    .line 416
    :cond_78
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncQQRepeatMode()V

    .line 417
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncNetEaseRepeatMode()V

    .line 419
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v4

    if-eqz v4, :cond_91

    invoke-interface {v2, v1, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;

    move-result-object v1

    .line 420
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    invoke-interface {v2, v1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_91} :catch_92

    :cond_91
    goto :goto_a7

    :catch_92
    move-exception v1

    .line 422
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onMediaServiceConnectedException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_a7
    return-void
.end method

.method public synthetic lambda$openMusicApp$9$MediaStatusManager(II)V
    .registers 5

    .line 732
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_16

    .line 733
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1, p2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->openMusicActivity(III)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception p1

    .line 737
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public synthetic lambda$updateCurCard$8$MediaStatusManager(I)V
    .registers 3

    .line 718
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mediaConnected:Z

    if-eqz v0, :cond_15

    .line 719
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    invoke-interface {v0, p1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_10} :catch_11

    goto :goto_15

    :catch_11
    move-exception p1

    .line 722
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_15
    :goto_15
    return-void
.end method

.method public openMusicApp(II)V
    .registers 5

    .line 728
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    return-void

    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "openMusicApp audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pageType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 729
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v0

    const-string v1, "\u6253\u5f00\u5e94\u7528"

    invoke-virtual {v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 730
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$rQWdcGmVBh49R4U8sosze7aZWwI;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$rQWdcGmVBh49R4U8sosze7aZWwI;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;II)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateCurCard(I)V
    .registers 4

    .line 714
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    .line 715
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCurCard setMediaSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 716
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$sJVvaz6CDGgJJHrP0UL7u7KMNUU;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$sJVvaz6CDGgJJHrP0UL7u7KMNUU;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method
