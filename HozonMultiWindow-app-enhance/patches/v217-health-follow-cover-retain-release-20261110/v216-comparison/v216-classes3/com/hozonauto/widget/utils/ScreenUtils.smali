.class public Lcom/hozonauto/widget/utils/ScreenUtils;
.super Ljava/lang/Object;
.source "ScreenUtils.java"


# direct methods
.method public static getBotDockHeight()I
    .registers 2

    .line 228
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    const/16 v1, 0xa0

    if-eqz v0, :cond_11

    return v1

    .line 230
    :cond_11
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/16 v0, 0x78

    return v0

    :cond_22
    return v1
.end method

.method public static getEp36BotCardHeight(Landroid/content/Context;)I
    .registers 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/16 p0, 0x110

    return p0
.end method

.method public static getKeyboardHeight(Landroid/content/Context;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 210
    invoke-static {p0}, Lcom/hozonauto/widget/utils/SoftKeyBoardHelper;->getKeyBoardHeight(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_7

    return v0

    .line 214
    :cond_7
    invoke-static {p0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 p0, 0x326

    return p0

    .line 216
    :cond_10
    invoke-static {p0}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_19

    const/16 p0, 0x148

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private static getNavBarOverride()Ljava/lang/String;
    .registers 7

    .line 154
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x13

    if-lt v0, v2, :cond_30

    :try_start_7
    const-string v0, "android.os.SystemProperties"

    .line 158
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "get"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 160
    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 162
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    const-string v3, "qemu.hw.mainkeys"

    aput-object v3, v2, v6

    .line 164
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2a} :catch_2c

    move-object v1, v0

    goto :goto_30

    :catch_2c
    move-exception v0

    .line 168
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_30
    :goto_30
    return-object v1
.end method

.method public static getNavigationBarHeight(Landroid/content/Context;)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 92
    invoke-static {}, Lcom/hozonauto/widget/utils/ScreenUtils;->hasNavBar()Z

    move-result p0

    if-eqz p0, :cond_23

    .line 94
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "navigation_bar_height"

    const-string v1, "dimen"

    const-string v2, "android"

    .line 96
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_23

    .line 100
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_24

    :cond_23
    const/4 p0, 0x0

    :goto_24
    return p0
.end method

.method public static getScreenWidth(Landroid/content/Context;)I
    .registers 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 25
    :cond_4
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    return p0
.end method

.method public static getStatusBarHeight(Landroid/content/Context;)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 70
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "status_bar_height"

    const-string v1, "dimen"

    const-string v2, "android"

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_29

    .line 74
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    :goto_2a
    return p0
.end method

.method public static getWindowVisibleDiplayHeight(Landroid/view/Window;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "window"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 54
    :cond_4
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 55
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 56
    invoke-virtual {p0, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 57
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p0

    return p0
.end method

.method private static hasNavBar()Z
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0xe
    .end annotation

    .line 116
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "config_showNavigationBar"

    const-string v2, "bool"

    const-string v3, "android"

    .line 118
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_36

    .line 122
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 124
    invoke-static {}, Lcom/hozonauto/widget/utils/ScreenUtils;->getNavBarOverride()Ljava/lang/String;

    move-result-object v1

    const-string v3, "1"

    .line 126
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    const/4 v2, 0x0

    goto :goto_35

    :cond_2b
    const-string v3, "0"

    .line 130
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_35

    :cond_34
    move v2, v0

    :goto_35
    return v2

    .line 140
    :cond_36
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v0

    xor-int/2addr v0, v2

    return v0
.end method
