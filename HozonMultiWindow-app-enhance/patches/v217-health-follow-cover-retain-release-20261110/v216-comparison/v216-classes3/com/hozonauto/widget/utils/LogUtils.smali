.class public Lcom/hozonauto/widget/utils/LogUtils;
.super Ljava/lang/Object;
.source "LogUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/utils/LogUtils$LogSwitchReceiver;
    }
.end annotation


# static fields
.field public static LOG_STATUS:Ljava/lang/String; = "status"

.field public static LOG_SWITCH:Ljava/lang/String; = "widget.log"

.field private static sContext:Landroid/content/Context;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Lcom/hozonauto/widget/utils/LogUtils$LogSwitchReceiver;

    invoke-direct {v0}, Lcom/hozonauto/widget/utils/LogUtils$LogSwitchReceiver;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 19
    sget-object v0, Lcom/hozonauto/widget/utils/LogUtils;->sContext:Landroid/content/Context;

    if-nez v0, :cond_1b

    if-nez p0, :cond_7

    goto :goto_1b

    .line 22
    :cond_7
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 23
    sget-object v1, Lcom/hozonauto/widget/utils/LogUtils;->LOG_SWITCH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 24
    new-instance v1, Lcom/hozonauto/widget/utils/LogUtils$LogSwitchReceiver;

    invoke-direct {v1}, Lcom/hozonauto/widget/utils/LogUtils$LogSwitchReceiver;-><init>()V

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 25
    sput-object p0, Lcom/hozonauto/widget/utils/LogUtils;->sContext:Landroid/content/Context;

    :cond_1b
    :goto_1b
    return-void
.end method
