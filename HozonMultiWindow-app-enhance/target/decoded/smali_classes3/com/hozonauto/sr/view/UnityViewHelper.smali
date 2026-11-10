.class public Lcom/hozonauto/sr/view/UnityViewHelper;
.super Ljava/lang/Object;
.source "UnityViewHelper.java"

# interfaces
.implements Lcom/unity3d/player/IUnityPlayerLifecycleEvents;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/sr/view/UnityViewHelper$UnityViewHelperHolder;
    }
.end annotation


# static fields
.field private static final unityFilePath:Ljava/lang/String;


# instance fields
.field private isInitUnityFailed:Z

.field private mContext:Landroid/app/Activity;

.field private mUnityContainer:Landroid/widget/FrameLayout;

.field private mUnityFrameBg:Landroid/widget/FrameLayout;

.field private mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Android/data/com.hozonauto.multiwindow/files"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/sr/view/UnityViewHelper;->unityFilePath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->isInitUnityFailed:Z

    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/sr/view/UnityViewHelper;)Landroid/widget/FrameLayout;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityFrameBg:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private clipUnitySurfaceView()V
    .locals 3

    .line 156
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 157
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/sr/view/UnityViewHelper$1;

    invoke-direct {v2, p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper$1;-><init>(Lcom/hozonauto/sr/view/UnityViewHelper;Landroid/view/SurfaceView;)V

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    :cond_0
    return-void

    .line 185
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_2

    .line 187
    new-instance v1, Lcom/hozonauto/sr/view/UnityViewHelper$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/sr/view/UnityViewHelper$2;-><init>(Lcom/hozonauto/sr/view/UnityViewHelper;)V

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 v1, 0x1

    .line 199
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setClipToOutline(Z)V

    .line 200
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 201
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    const/high16 v1, 0x42000000    # 32.0f

    .line 202
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setCornerRadius(F)V

    :cond_2
    return-void
.end method

.method public static getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;
    .locals 1

    .line 62
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper$UnityViewHelperHolder;->access$000()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    return-object v0
.end method

.method private initUnity()V
    .locals 4

    .line 94
    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->isDay:Z

    const-string v0, "default"

    .line 95
    sput-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->themeType:Ljava/lang/String;

    .line 96
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "lassie"

    .line 97
    sput-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->themeType:Ljava/lang/String;

    .line 99
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->shouldLoadNightMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "0"

    .line 100
    sput-object v0, Lcom/hozon/unityplugin/UnityPlugin;->themeStr:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v0, "1"

    .line 102
    sput-object v0, Lcom/hozon/unityplugin/UnityPlugin;->themeStr:Ljava/lang/String;

    .line 104
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init  UnityPlugin.themeStr=="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/hozon/unityplugin/UnityPlugin;->themeStr:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "multiwindow-Unity"

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    sput-boolean v1, Lcom/unity3d/player/UnityPlayerConfiguration;->disablePersistentSurface:Z

    const/4 v0, 0x0

    .line 106
    sput-boolean v0, Lcom/unity3d/player/UnityPlayerConfiguration;->enableAudioVolumeHandler:Z

    const-string v0, "unityplayer go to create"

    .line 107
    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    new-instance v0, Lcom/hozonauto/sr/util/BaseUnityPlayer;

    iget-object v3, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mContext:Landroid/app/Activity;

    invoke-direct {v0, v3, p0}, Lcom/hozonauto/sr/util/BaseUnityPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V

    iput-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    .line 109
    invoke-direct {p0}, Lcom/hozonauto/sr/view/UnityViewHelper;->clipUnitySurfaceView()V

    .line 110
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityContainer:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    .line 111
    iget-object v3, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 112
    invoke-virtual {p0, v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->onWindowFocusChanged(Z)V

    :cond_2
    const-string v0, "unityplayer has created"

    .line 114
    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mContext:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    const-string v0, "initUnity"

    .line 116
    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private initView()V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/hozonauto/sr/view/UnityViewHelper;->initUnity()V

    return-void
.end method


# virtual methods
.method public hideSurfaceView()V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 121
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 123
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V
    # sr_display_035_begin
    invoke-direct {p0, v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrSurface(I)V
    # sr_display_035_end

    :cond_0
    return-void
.end method

.method public hideUnityFrameBg()V
    .locals 3

    .line 260
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityFrameBg:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 261
    new-instance v0, Lcom/hozonauto/sr/view/UnityViewHelper$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/view/UnityViewHelper$3;-><init>(Lcom/hozonauto/sr/view/UnityViewHelper;)V

    const-wide/16 v1, 0x3e8

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    :cond_0
    return-void
.end method

.method public init(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/app/Activity;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V
    # sr_display_018_begin
    .locals 1
    # sr_display_019_begin
    const/16 v0, 0xd
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_019_end
    # sr_display_018_end

    .line 68
    iput-object p3, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mContext:Landroid/app/Activity;

    .line 69
    iput-object p1, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityContainer:Landroid/widget/FrameLayout;

    .line 70
    iput-object p2, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityFrameBg:Landroid/widget/FrameLayout;

    .line 71
    invoke-virtual {p0}, Lcom/hozonauto/sr/view/UnityViewHelper;->initBase()V

    .line 72
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isSrEnable()Z

    move-result p1

    if-nez p1, :cond_0

    # sr_display_020_begin
    const/16 v0, 0xe
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_020_end
    return-void

    .line 75
    :cond_0
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->init()V

    .line 76
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object p1

    invoke-virtual {p1, p5}, Lcom/hozonauto/sr/util/SrUnityHelper;->setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V

    .line 77
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/hozonauto/sr/util/SrUnityHelper;->setCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V

    # sr_display_021_begin
    const/16 v0, 0xe
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_021_end
    return-void
.end method

.method public initBase()V
    .locals 2

    .line 81
    invoke-static {}, Lcom/hozon/unityplugin/UnityPlugin;->GetInstance()Lcom/hozon/unityplugin/UnityPlugin;

    move-result-object v0

    if-nez v0, :cond_0

    .line 82
    invoke-static {}, Lcom/hozon/unityplugin/UnityPlugin;->InitUnityPlugin()V

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityFrameBg:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 85
    invoke-static {}, Lcom/android/car/unity/unity/UnityHelper;->getInstance()Lcom/android/car/unity/unity/UnityHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/car/unity/unity/UnityHelper;->init()V

    .line 86
    invoke-direct {p0}, Lcom/hozonauto/sr/view/UnityViewHelper;->initView()V

    return-void
.end method

.method public nightModeCharge(Z)V
    .locals 2

    .line 288
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityFrameBg:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;

    invoke-direct {v1}, Lcom/hozonauto/sr/view/RoundCornerDrawable;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 289
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setDayNightMode(Z)V

    xor-int/lit8 v0, p1, 0x1

    .line 290
    sput-boolean v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->isDay:Z

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nightModeCharge,UnityConfig.isDay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/hozonauto/sr/unity/data/UnityConfig;->isDay:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "multiwindow-Unity"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    const-string v0, "0"

    .line 293
    sput-object v0, Lcom/hozon/unityplugin/UnityPlugin;->themeStr:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "1"

    .line 295
    sput-object v0, Lcom/hozon/unityplugin/UnityPlugin;->themeStr:Ljava/lang/String;

    .line 297
    :goto_0
    new-instance v0, Lcom/hozonauto/sr/view/UnityViewHelper$4;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/sr/view/UnityViewHelper$4;-><init>(Lcom/hozonauto/sr/view/UnityViewHelper;Z)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2
    .param p1    # Landroid/content/res/Configuration;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 399
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unityplayer go to onConfigurationChanged:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "multiwindow-Unity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->configurationChanged(Landroid/content/res/Configuration;)V

    const-string p1, "unityplayer has onConfigurationChanged"

    .line 402
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 3
    # sr_display_026_begin
    const/16 v0, 0x15
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_026_end

    const-string v0, "multiwindow-Unity"

    const-string v1, "onDestroy"

    .line 338
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isSrEnable()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 340
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->onDestroy()V

    .line 342
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v1, :cond_1

    .line 343
    iget-object v2, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mContext:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lcom/hozonauto/sr/util/BaseUnityPlayer;->unRegisterUnityReceiver(Landroid/content/Context;)V

    const-string v1, "unityplayer go to destroy"

    .line 344
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    iget-object v1, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->destroy()V
    # sr_display_030_begin
    const/16 v2, 0x16
    invoke-direct {p0, v2}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_030_end

    const-string v1, "unityplayer has destroy"

    .line 346
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    .line 348
    iput-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityContainer:Landroid/widget/FrameLayout;

    # sr_display_027_begin
    const/16 v0, 0x17
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_027_end
    return-void
.end method

.method public onLowMemory()V
    .locals 2

    .line 391
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    const-string v0, "multiwindow-Unity"

    const-string v1, "unityplayer go to lowMemory"

    .line 392
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    iget-object v1, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->lowMemory()V

    const-string v1, "unityplayer has lowMemory"

    .line 394
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 3
    # sr_display_022_begin
    const/16 v0, 0xf
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_022_end

    .line 382
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    const-string v0, "multiwindow-Unity"

    const-string v1, "unityplayer go to pause"

    .line 383
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    iget-object v1, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/UnityPlayer;->pause()V
    # sr_display_028_begin
    const/16 v2, 0x10
    invoke-direct {p0, v2}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_028_end

    .line 385
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    const-string v1, "unityplayer has pause"

    .line 386
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    # sr_display_023_begin
    const/16 v0, 0x11
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_023_end
    return-void
.end method

.method public onResume()V
    .locals 3
    # sr_display_024_begin
    const/16 v0, 0x12
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_024_end

    .line 357
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_1

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unityplayer go to resume isEnterOnPause: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v1

    iget-boolean v1, v1, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "multiwindow-Unity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->resume()V
    # sr_display_029_begin
    const/16 v2, 0x13
    invoke-direct {p0, v2}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_029_end

    .line 360
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    iget-boolean v0, v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    if-eqz v0, :cond_0

    .line 361
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    .line 362
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->changeUnity()V

    :cond_0
    const-string v0, "unityplayer has resumed"

    .line 364
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    :cond_1
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setDayNightMode(Z)V

    # sr_display_025_begin
    const/16 v0, 0x14
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrObserve(I)V
    # sr_display_025_end
    return-void
.end method

.method public onUnityPlayerInitFailed()V
    .locals 2

    .line 209
    iget-boolean v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->isInitUnityFailed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 210
    iput-boolean v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->isInitUnityFailed:Z

    const-string v0, "multiwindow-Unity"

    const-string v1, "onUnityPlayerInitFailed \u4fee\u6b63\u6587\u4ef6\u5939\u6743\u9650"

    .line 211
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    sget-object v0, Lcom/hozonauto/sr/view/UnityViewHelper;->unityFilePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/sr/util/FilePermissionHelper;->fixUpDirectoryPermission(Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onUnityPlayerQuitted()V
    .locals 0

    return-void
.end method

.method public onUnityPlayerUnloaded()V
    .locals 0

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    # sr_display_031_begin
    .locals 3
    # sr_display_031_end

    .line 407
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    .line 408
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unityplayer go to windowFocusChanged:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "multiwindow-Unity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    # sr_display_032_begin
    const/16 v2, 0x18
    invoke-direct {p0, v2, p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrFocus(IZ)V
    # sr_display_032_end
    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->windowFocusChanged(Z)V
    # sr_display_033_begin
    const/16 v2, 0x19
    invoke-direct {p0, v2, p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrFocus(IZ)V
    # sr_display_033_end

    const-string p1, "unityplayer has windowFocusChanged"

    .line 410
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setResizeBackgroundColor(ILandroid/view/SurfaceView;)V
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SoonBlockedPrivateApi"
        }
    .end annotation

    if-eqz p2, :cond_0

    const-string v0, "multiwindow-Unity"

    const-string v1, "-- setResizeBackgroundColor --"

    .line 140
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setResizeBackgroundColor"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 143
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 144
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v2, [Ljava/lang/Object;

    .line 145
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v5

    invoke-virtual {v0, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 147
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_0
    :goto_0
    return-void
.end method

.method public showSurfaceView()V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 130
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V
    # sr_position_011_begin
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->sPositionShow(Landroid/view/SurfaceView;)V
    # sr_position_011_end
    # sr_display_034_begin
    invoke-direct {p0, v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->sSrSurface(I)V
    # sr_display_034_end

    :cond_0
    return-void
.end method

.method public surfaceViewRequestLayout()V
    .locals 2

    .line 372
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 373
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 376
    invoke-virtual {v0}, Landroid/view/SurfaceView;->requestLayout()V

    :cond_0
    return-void
.end method

.method public unityBind()V
    .locals 4

    const-string v0, "multiwindow-Unity"

    const-string v1, "unityBindSuccess"

    .line 247
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    move-result v1

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateTheme themeResult: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setDayNightMode(Z)V

    .line 252
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "0"

    goto :goto_0

    :cond_0
    const-string v1, "1"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendTouchEnableState(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/StatusBarUtil;->showStatusBar(Landroid/app/Activity;)V

    return-void
.end method

.method private sSrFocus(IZ)V
    .locals 1
    :try_start_sr
    const/4 v0, -0x1
    invoke-static {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPoint(Ljava/lang/Object;III)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method private sSrObserve(I)V
    .locals 2
    :try_start_sr
    iget-object v0, p0, Lcom/hozonauto/sr/view/UnityViewHelper;->mUnityPlayer:Lcom/hozonauto/sr/util/BaseUnityPlayer;
    const/4 v1, 0x0
    if-eqz v0, :absent_sr
    const/4 v1, 0x1
    :absent_sr
    const/4 v0, -0x1
    invoke-static {p0, p1, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPoint(Ljava/lang/Object;III)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method private sSrSurface(I)V
    .locals 2
    :try_start_sr
    const/16 v0, 0x1a
    const/4 v1, -0x1
    invoke-static {p0, v0, p1, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPoint(Ljava/lang/Object;III)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method private sPositionShow(Landroid/view/SurfaceView;)V
    .locals 1
    :try_start_position
    invoke-static {p0, p1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->show(Ljava/lang/Object;Landroid/view/SurfaceView;)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method
