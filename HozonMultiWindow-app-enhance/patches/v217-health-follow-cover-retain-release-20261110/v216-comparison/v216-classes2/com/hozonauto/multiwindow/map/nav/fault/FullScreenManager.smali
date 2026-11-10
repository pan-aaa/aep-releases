.class public Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
.super Ljava/lang/Object;
.source "FullScreenManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$FullScreenManagerHolder;
    }
.end annotation


# instance fields
.field private bigCardIndexContentObserver:Landroid/database/ContentObserver;

.field private final bigCardIndexUrl:Landroid/net/Uri;

.field private final broadcastReceiver:Landroid/content/BroadcastReceiver;

.field private contentObserver:Landroid/database/ContentObserver;

.field private final handler:Landroid/os/Handler;

.field private isAPAShow:Z

.field private isAVMShow:Z

.field private isFloatCoverLeftShow:Z

.field private isFullScreen:Z

.field private isGearP:Z

.field private isShowing:Z

.field private final layoutParams:Landroid/view/WindowManager$LayoutParams;

.field private mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

.field private mIsSplit:Z

.field private mPackageName:Ljava/lang/String;

.field private final mWindowManager:Landroid/view/WindowManager;

.field private final multiWindowUrl:Landroid/net/Uri;

.field private final seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

.field private sizeBigCardContentObserver:Landroid/database/ContentObserver;

.field private final sizeBigUrl:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .registers 9

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    .line 55
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isGearP:Z

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAVMShow:Z

    .line 62
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAPAShow:Z

    .line 63
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFloatCoverLeftShow:Z

    .line 64
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    const-string v0, "primaryShowing"

    .line 66
    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->multiWindowUrl:Landroid/net/Uri;

    const-string v0, "sizeSizeBig"

    .line 67
    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigUrl:Landroid/net/Uri;

    const-string v0, "bigCardIndex"

    .line 68
    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexUrl:Landroid/net/Uri;

    .line 93
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->handler:Landroid/os/Handler;

    .line 224
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$6;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 82
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mWindowManager:Landroid/view/WindowManager;

    .line 83
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    .line 84
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060f0b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const/4 v3, -0x2

    const/16 v5, 0x807

    const/16 v6, 0x308

    const/4 v7, -0x3

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800035

    .line 88
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 89
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f061018

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 90
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "Seat Belt"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAVMShow:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/os/Handler;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$102(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAVMShow:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/net/Uri;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->multiWindowUrl:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAPAShow:Z

    return p0
.end method

.method static synthetic access$202(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAPAShow:Z

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFloatCoverLeftShow:Z

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFloatCoverLeftShow:Z

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    return p0
.end method

.method static synthetic access$702(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Z)Z
    .registers 2

    .line 38
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    return p1
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager$LayoutParams;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)Landroid/view/WindowManager;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mWindowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method private getBigCardIndexContentObserver()Landroid/database/ContentObserver;
    .registers 4

    .line 211
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexContentObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_14

    .line 212
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$5;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$5;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexContentObserver:Landroid/database/ContentObserver;

    .line 221
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexContentObserver:Landroid/database/ContentObserver;

    return-object v0
.end method

.method private getContentObserver()Landroid/database/ContentObserver;
    .registers 4

    .line 180
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->contentObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_14

    .line 181
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->contentObserver:Landroid/database/ContentObserver;

    .line 193
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->contentObserver:Landroid/database/ContentObserver;

    return-object v0
.end method

.method public static getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;
    .registers 1

    .line 74
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$FullScreenManagerHolder;->access$000()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object v0

    return-object v0
.end method

.method private getSizeBigCardContentObserver()Landroid/database/ContentObserver;
    .registers 4

    .line 197
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigCardContentObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_14

    .line 198
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$4;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigCardContentObserver:Landroid/database/ContentObserver;

    .line 207
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigCardContentObserver:Landroid/database/ContentObserver;

    return-object v0
.end method


# virtual methods
.method public addListener()V
    .registers 5

    .line 155
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;)V

    invoke-static {v0}, Landroid/os/SystemProperties;->addChangeCallback(Ljava/lang/Runnable;)V

    .line 168
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "hozon.intent.action.APA_STATUS"

    .line 169
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "avm.intent.action.AVM_FLOAT_COVER_LEFT"

    .line 170
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 171
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 173
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->setFullScreenSeatBeltState(ZLjava/lang/String;)V

    .line 174
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->multiWindowUrl:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getContentObserver()Landroid/database/ContentObserver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 175
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigUrl:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getSizeBigCardContentObserver()Landroid/database/ContentObserver;

    move-result-object v2

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 176
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexUrl:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getBigCardIndexContentObserver()Landroid/database/ContentObserver;

    move-result-object v2

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public isLauncherFullScreen()V
    .registers 6

    .line 310
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    const-string v1, "undefined"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_37

    .line 312
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v2, "ON"

    const-string v3, "hozon.car.ihuscreen.split.state"

    invoke-static {v0, v3, v2}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "SELF"

    .line 313
    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "com.hozonauto.launcher"

    if-eqz v3, :cond_26

    .line 314
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    .line 315
    iput-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    goto :goto_37

    .line 317
    :cond_26
    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    .line 318
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_33

    goto :goto_35

    :cond_33
    const-string v4, ""

    :goto_35
    iput-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    .line 321
    :cond_37
    :goto_37
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x1

    const-string v3, "primaryShowing"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 323
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_52

    if-nez v0, :cond_4f

    move v1, v2

    .line 324
    :cond_4f
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    goto :goto_5b

    :cond_52
    if-nez v0, :cond_59

    .line 326
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isGearP:Z

    if-nez v3, :cond_59

    move v1, v2

    :cond_59
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    .line 328
    :goto_5b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FullScreenManager--isLauncherFullScreen isFullScreen:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " ,disPlayState = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ,isGearP = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isGearP:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SeatBeltFullScreenManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isNotFastened()Z
    .registers 5

    .line 298
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 299
    :cond_6
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 300
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-eq v0, v2, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-eq v0, v3, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 301
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    if-eq v0, v2, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    if-eq v0, v3, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 302
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-eq v0, v2, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-eq v0, v3, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 303
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-eq v0, v2, :cond_56

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v3, :cond_57

    :cond_56
    move v1, v2

    :cond_57
    return v1
.end method

.method public onDestroy()V
    .registers 4

    .line 333
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->contentObserver:Landroid/database/ContentObserver;

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 334
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->contentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 335
    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->contentObserver:Landroid/database/ContentObserver;

    .line 337
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigCardContentObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_27

    .line 338
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigCardContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 339
    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->sizeBigCardContentObserver:Landroid/database/ContentObserver;

    .line 341
    :cond_27
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexContentObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_3a

    .line 342
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 343
    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->bigCardIndexContentObserver:Landroid/database/ContentObserver;

    :cond_3a
    return-void
.end method

.method public setFullScreenSeatBeltState(ZLjava/lang/String;)V
    .registers 5

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFullScreenSeatBeltState--isSplit:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " packageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SeatBeltFullScreenManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    .line 255
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_28

    const-string p2, "com.hozonauto.launcher"

    :cond_28
    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    .line 256
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isLauncherFullScreen()V

    .line 258
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    if-eqz p1, :cond_4f

    .line 259
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->updateSeatBeltState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 260
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    if-nez p1, :cond_69

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isNotFastened()Z

    move-result p1

    if-eqz p1, :cond_69

    const/4 p1, 0x1

    .line 261
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    .line 262
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mWindowManager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_69

    .line 265
    :cond_4f
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    if-eqz p1, :cond_69

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAVMShow:Z

    if-nez p1, :cond_69

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAPAShow:Z

    if-nez p1, :cond_69

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFloatCoverLeftShow:Z

    if-nez p1, :cond_69

    const/4 p1, 0x0

    .line 266
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    .line 267
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mWindowManager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-interface {p1, p2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_69
    :goto_69
    return-void
.end method

.method public updateGearStatus(Z)V
    .registers 3

    .line 273
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isGearP:Z

    .line 274
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mIsSplit:Z

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mPackageName:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->setFullScreenSeatBeltState(ZLjava/lang/String;)V

    return-void
.end method

.method public updateSeatBeltInfo(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 4

    .line 278
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 279
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "updateSeatBeltInfo--isAPAShow:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAPAShow:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " isAVMShow:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAVMShow:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " isFloatCoverLeftShow:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFloatCoverLeftShow:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SeatBeltFullScreenManager"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->updateSeatBeltState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 281
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    if-eqz p1, :cond_4a

    .line 282
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isNotFastened()Z

    move-result p1

    if-nez p1, :cond_6c

    const/4 p1, 0x0

    .line 283
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    .line 284
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    goto :goto_6c

    .line 287
    :cond_4a
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isNotFastened()Z

    move-result p1

    if-eqz p1, :cond_6c

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAPAShow:Z

    if-nez p1, :cond_60

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isAVMShow:Z

    if-nez p1, :cond_60

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFloatCoverLeftShow:Z

    if-nez p1, :cond_60

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isFullScreen:Z

    if-eqz p1, :cond_6c

    :cond_60
    const/4 p1, 0x1

    .line 288
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->isShowing:Z

    .line 289
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->mWindowManager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->seatBeltView:Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6c
    :goto_6c
    return-void
.end method
