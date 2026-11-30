.class public Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RoadTestReceiver.java"


# static fields
.field public static mActivity:Landroid/app/Activity;

.field private static sReceiver:Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

.field public static sAdasAlwaysOn:Z

.field public static sLccBandOn:Z

.field public static sNamingMode:I

.field public static sNnpIconOn:Z

.field public static sNnpState:I

.field public static sPilotState:I

.field public static sSrFileLogOn:Z

.field public static sSwapSide:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static ssApplySwap()V
    .locals 6

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSwapSide:Z

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSwapSide:Z

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSwapSide:Z

    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v3, "hozon.intent.action.setBounds"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "level"

    const/4 v4, 0x3

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const-string v3, "RoadTest"

    const-string v4, "swap -> hozon.intent.action.setBounds level=3"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogSwap(Z)V

    :cond_1
    return-void
.end method

.method public static ssInit(Landroid/app/Activity;)V
    .locals 3

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRelease(Landroid/app/Activity;)V

    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    const-string v0, "roadtest_sp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "adas_always_on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    const-string v1, "naming_mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    const-string v1, "lcc_band"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    const-string v1, "nnp_icon_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RoadTestSw lcc_band="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " nnp_icon="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " swapSide="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSwapSide:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " nnpState="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v1, "RoadTestSw"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "init"

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;-><init>()V

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "com.hozonauto.multiwindow.ROADTEST"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sReceiver:Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->start(Landroid/content/Context;)V

    return-void
.end method

.method public static ssRelease(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :release_done

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->mActivity:Landroid/app/Activity;

    if-ne p0, v0, :release_done

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->stop(Landroid/content/Context;)V

    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sReceiver:Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sReceiver:Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

    sput-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->mActivity:Landroid/app/Activity;

    if-eqz v1, :release_done

    :release_try_start
    invoke-virtual {p0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :release_try_end
    .catch Ljava/lang/RuntimeException; {:release_try_start .. :release_try_end} :release_failed

    const-string v0, "receiver_lifecycle"

    const-string v1, "unregistered"

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :release_failed
    move-exception v0

    const-string v1, "RoadTest"

    const-string v2, "receiver unregister failed; owner cleared"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v1, "receiver_lifecycle"

    const-string v2, "unregister_failed_owner_cleared"

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    :release_done
    return-void
.end method

.method public static ssModeCount()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method public static ssModeName(I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    rem-int v0, p0, v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v2, "NCA"

    return-object v2

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string v2, "NOA"

    return-object v2

    :cond_1
    const-string v2, "MMP"

    return-object v2

    :cond_2
    const-string v2, "NNP"

    return-object v2
.end method

.method public static ssNextNamingMode(Landroid/content/Context;)V
    .locals 3

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssModeCount()I

    move-result v1

    rem-int v0, v0, v1

    sput v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    if-eqz p0, :cond_0

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveNamingMode(Landroid/content/Context;I)V

    :cond_0
    invoke-static {}, Lcom/hozonauto/adas/view/AdasNnpView;->ssRefresh()V

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogNaming(I)V

    const-string v1, "RoadTest"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "naming mode -> "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static ssRefreshAdasIcons()V
    .locals 3

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z
    move-result v0
    if-eqz v0, :legacy_sr_original
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->mActivity:Landroid/app/Activity;
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->refresh(Landroid/content/Context;)V
    return-void
    :legacy_sr_original

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mapFullScreenOperation(Z)V

    if-nez v1, :cond_0

    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "type_acc"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    const-string v2, "type_accarrow"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    const-string v2, "type_speedlimit"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    const-string v2, "type_cc"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    const-string v2, "type_pilot"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    const-string v2, "type_nnp"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    const-string v2, "type_adas"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setAdasContainerVisible(Z)V

    :cond_0
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogIcons(Z)V

    return-void
.end method

.method public static ssSaveLccBand(Landroid/content/Context;Z)V
    .locals 3

    const-string v0, "roadtest_sp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lcc_band"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "lcc_band"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogSwitch(Ljava/lang/String;Z)V

    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;->iconOf(Z)I

    move-result v1

    const/4 v0, 0x3

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->setIcon(II)V

    return-void
.end method

.method public static ssSaveNamingMode(Landroid/content/Context;I)V
    .locals 3

    const-string v0, "roadtest_sp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "naming_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "naming_mode"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogSwitchInt(Ljava/lang/String;I)V

    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->iconOfMode(I)I

    move-result v1

    const/4 v0, 0x2

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->setIcon(II)V

    return-void
.end method

.method public static ssSaveNnpIcon(Landroid/content/Context;Z)V
    .locals 3

    const-string v0, "roadtest_sp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "nnp_icon_on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "nnp_icon_on"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogSwitch(Ljava/lang/String;Z)V

    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->iconOf(Z)I

    move-result v1

    const/4 v0, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->setIcon(II)V

    return-void
.end method

.method public static ssSaveState(Landroid/content/Context;Z)V
    .locals 3

    const-string v0, "roadtest_sp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "adas_always_on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "adas_always_on"

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogSwitch(Ljava/lang/String;Z)V

    if-eqz p1, :ss_shortcut_adas_off

    const v1, 0x7f070a94

    goto :ss_shortcut_adas_apply

    :ss_shortcut_adas_off
    const v1, 0x7f070a95

    :ss_shortcut_adas_apply
    const/4 v0, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->setIcon(II)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sReceiver:Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;

    if-eq p0, v0, :receiver_current

    return-void

    :receiver_current

    const-string v0, "cmd"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogBroadcast(Ljava/lang/String;)V

    if-eqz v0, :cond_7

    const-string v1, "RoadTest"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "swap"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssApplySwap()V

    goto :goto_0

    :cond_0
    const-string v1, "adas_off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveState(Landroid/content/Context;Z)V

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRefreshAdasIcons()V

    goto :goto_0

    :cond_1
    const-string v1, "adas_on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveState(Landroid/content/Context;Z)V

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRefreshAdasIcons()V

    goto :goto_0

    :cond_2
    const-string v1, "lcc_off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveLccBand(Landroid/content/Context;Z)V

    goto :goto_0

    :cond_3
    const-string v1, "lcc_on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-static {p1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveLccBand(Landroid/content/Context;Z)V

    goto :goto_0

    :cond_4
    const-string v1, "srlog_off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v2, 0x0

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    const-string v1, "RoadTest"

    const-string v2, "SR file log OFF"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_5
    const-string v1, "srlog_on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    const-string v1, "RoadTest"

    const-string v2, "SR file log ON"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_6
    const-string v1, "naming_next"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssNextNamingMode(Landroid/content/Context;)V

    :cond_7
    :goto_0
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogBroadcastResult(Ljava/lang/String;)V

    return-void
.end method
