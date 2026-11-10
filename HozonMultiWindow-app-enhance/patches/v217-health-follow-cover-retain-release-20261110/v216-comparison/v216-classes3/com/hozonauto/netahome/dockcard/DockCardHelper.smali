.class public Lcom/hozonauto/netahome/dockcard/DockCardHelper;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "DockCardHelper.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NotifyDataSetChanged"
    }
.end annotation


# static fields
.field public static instance:Lcom/hozonauto/netahome/dockcard/DockCardHelper;


# instance fields
.field mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

.field mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

.field private mContext:Landroid/content/Context;

.field private mDockCardAdapter:Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

.field private mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

.field private mSpf:Landroid/content/SharedPreferences;

.field private mViewPager2:Landroidx/viewpager2/widget/ViewPager2;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Landroid/appwidget/AppWidgetProviderInfo;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    return-object p0
.end method

.method static synthetic access$002(Lcom/hozonauto/netahome/dockcard/DockCardHelper;Landroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetProviderInfo;
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    return-object p1
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Landroid/content/Context;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mDockCardAdapter:Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    return-object p0
.end method

.method private canAddThisWidget(Ljava/lang/String;)Z
    .registers 4

    .line 96
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    const-string v0, "com.hozon.profile/com.hozon.profile.widget.RaceWidgetProvider"

    .line 97
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "com.hozonauto.launcher/com.hozonauto.launcher.widget.CompassWidgetProvider"

    .line 98
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_18

    :cond_17
    const/4 v1, 0x1

    :cond_18
    return v1
.end method

.method public static declared-synchronized getInstance()Lcom/hozonauto/netahome/dockcard/DockCardHelper;
    .registers 2

    const-class v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    monitor-enter v0

    .line 55
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->instance:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    if-nez v1, :cond_e

    .line 56
    new-instance v1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;-><init>()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->instance:Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    .line 58
    :cond_e
    sget-object v1, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->instance:Lcom/hozonauto/netahome/dockcard/DockCardHelper;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public addWidget(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 21

    move-object v0, p0

    .line 106
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "appWidgetId"

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mSpf:Landroid/content/SharedPreferences;

    .line 107
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    .line 108
    new-instance v1, Lskin/support/widgetMy/HozonAppWidgetHost;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    const/16 v4, 0x2d1

    invoke-direct {v1, v3, v4}, Lskin/support/widgetMy/HozonAppWidgetHost;-><init>(Landroid/content/Context;I)V

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    .line 109
    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->deleteHost()V

    .line 110
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHost;->startListening()V

    .line 111
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetManager;->getInstalledProviders()Ljava/util/List;

    move-result-object v1

    .line 112
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    move v4, v2

    :goto_32
    if-ge v4, v3, :cond_125

    .line 116
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/appwidget/AppWidgetProviderInfo;

    iput-object v5, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    .line 118
    iget-object v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v6, v2

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v6, v7

    const-string v5, "%s/%s"

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 120
    invoke-direct {p0, v5}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->canAddThisWidget(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_90

    .line 121
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mSpf:Landroid/content/SharedPreferences;

    const/4 v7, -0x1

    invoke-interface {v6, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 124
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v6}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v9

    .line 125
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v7, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v6, v9, v7}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 126
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mSpf:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 127
    invoke-interface {v6, v5, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 128
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 132
    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mDockCardAdapter:Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    invoke-virtual/range {v7 .. v14}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->addAppWidgetImpl(Landroid/appwidget/AppWidgetManager;ILandroid/appwidget/AppWidgetProviderInfo;Landroid/appwidget/AppWidgetHost;Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    .line 134
    :cond_90
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v6

    if-eqz v6, :cond_bd

    const-string v6, "com.hozon.settings/com.hozon.settings.widget.RearFogLampWidgetProvider"

    invoke-static {v6, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_bd

    .line 135
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v5}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v5

    .line 136
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v7, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v6, v5, v7}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 137
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v6, v7, v5, v8}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v5

    .line 138
    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    move-object/from16 v6, p4

    goto :goto_11f

    .line 140
    :cond_bd
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v6

    if-eqz v6, :cond_ed

    const-string v6, "com.hozon.profile/com.hozon.profile.widget.RaceWidgetProvider"

    invoke-static {v6, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_ed

    .line 141
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v5}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v5

    .line 142
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v7, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v6, v5, v7}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 143
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v6, v7, v5, v8}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v5

    .line 144
    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    move-object/from16 v6, p4

    .line 145
    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_11f

    :cond_ed
    move-object/from16 v6, p4

    .line 146
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v7

    if-eqz v7, :cond_11f

    const-string v7, "com.hozonauto.launcher/com.hozonauto.launcher.widget.CompassWidgetProvider"

    invoke-static {v7, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_11f

    .line 147
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    invoke-virtual {v5}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v5

    .line 148
    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v8, v8, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v7, v5, v8}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    .line 149
    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mPendingAddWidgetInfo:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {v7, v8, v5, v9}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v5

    .line 150
    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/appwidget/AppWidgetHostView;->setPadding(IIII)V

    move-object/from16 v7, p5

    .line 151
    invoke-virtual {v7, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_121

    :cond_11f
    :goto_11f
    move-object/from16 v7, p5

    :goto_121
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_32

    .line 155
    :cond_125
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mDockCardAdapter:Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;->afterWidgetAdded()V

    .line 157
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "widgetAddOrRemove"

    .line 158
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 159
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    new-instance v3, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;

    invoke-direct {v3, p0}, Lcom/hozonauto/netahome/dockcard/DockCardHelper$1;-><init>(Lcom/hozonauto/netahome/dockcard/DockCardHelper;)V

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public init(Landroidx/viewpager2/widget/ViewPager2;Landroid/content/Context;)V
    .registers 5

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initData--> mRecyclerView:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "  mContext:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardHelper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    .line 72
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mContext:Landroid/content/Context;

    .line 73
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->initCardData()V

    .line 75
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p2

    if-eqz p2, :cond_33

    const/4 p2, 0x0

    .line 76
    invoke-virtual {p1, p2}, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V

    :cond_33
    return-void
.end method

.method public initCardData()V
    .registers 3

    .line 81
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 82
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    .line 86
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->setOrientation(I)V

    .line 87
    new-instance v0, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->getCurrentCardsList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mDockCardAdapter:Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    .line 88
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 90
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->mDockCardAdapter:Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardDataManager;->setAdapter(Lcom/hozonauto/netahome/dockcard/cardlist/DockCardAdapter;)V

    return-void
.end method
