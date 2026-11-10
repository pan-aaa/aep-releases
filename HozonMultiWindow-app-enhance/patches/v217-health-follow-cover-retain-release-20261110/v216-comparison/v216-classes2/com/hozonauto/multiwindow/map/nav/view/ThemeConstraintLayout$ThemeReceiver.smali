.class public final Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ThemeConstraintLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ThemeReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;


# direct methods
.method public constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 148
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.hozonauto.thememanager.ACTION_HOZON_THEME_CHANGED"

    .line 149
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 150
    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    .line 151
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    :cond_13
    return-void
.end method
