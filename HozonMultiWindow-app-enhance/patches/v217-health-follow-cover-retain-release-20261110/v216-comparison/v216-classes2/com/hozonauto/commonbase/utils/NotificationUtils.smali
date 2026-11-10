.class public Lcom/hozonauto/commonbase/utils/NotificationUtils;
.super Ljava/lang/Object;
.source "NotificationUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/utils/NotificationUtils$NotificationUtilsHolder;
    }
.end annotation


# instance fields
.field private SHOW_NOTIFY_DIALOG_TYPE:Ljava/lang/String;

.field private mBuilder:Landroidx/core/app/NotificationCompat$Builder;

.field private mNotificationManager:Landroid/app/NotificationManager;


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "isShowDialog"

    .line 32
    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->SHOW_NOTIFY_DIALOG_TYPE:Ljava/lang/String;

    .line 43
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez v0, :cond_28

    .line 44
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mNotificationManager:Landroid/app/NotificationManager;

    .line 45
    new-instance v0, Landroid/app/NotificationChannel;

    const/4 v1, 0x4

    const-string v2, "multi_adas_fault"

    const-string v3, "MultiNotify"

    invoke-direct {v0, v2, v3, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 46
    iget-object v1, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_28
    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;
    .registers 1

    .line 39
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils$NotificationUtilsHolder;->access$000()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object v0

    return-object v0
.end method

.method private getPendingIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    .line 72
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 73
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "multi_notify_action"

    .line 74
    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 75
    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x24000000

    .line 76
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 77
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    const/4 p2, 0x0

    const/high16 v1, 0x8000000

    invoke-static {p1, p2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public cancelNotification(I)V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_7

    .line 83
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_7
    return-void
.end method

.method public showNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 51
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mBuilder:Landroidx/core/app/NotificationCompat$Builder;

    const-string v1, "multi_adas_fault"

    if-nez v0, :cond_11

    .line 52
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 54
    :cond_11
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 55
    iget-object v2, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->SHOW_NOTIFY_DIALOG_TYPE:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 56
    iget-object v2, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    sget v4, Lcom/hozonauto/commonbase/R$mipmap;->adas_fault_icon:I

    .line 57
    invoke-virtual {v2, v4}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 58
    invoke-direct {p0, p3, p4}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getPendingIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p3

    invoke-virtual {v2, p3}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p3

    .line 59
    invoke-virtual {p3, v1}, Landroidx/core/app/NotificationCompat$Builder;->setChannelId(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p3

    .line 60
    invoke-virtual {p3, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const/4 p3, 0x1

    .line 61
    invoke-virtual {p1, p3}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 62
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 63
    invoke-virtual {p1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 64
    invoke-virtual {p1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 65
    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setExtras(Landroid/os/Bundle;)Landroidx/core/app/NotificationCompat$Builder;

    .line 66
    iget-object p1, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz p1, :cond_5d

    .line 67
    iget-object p2, p0, Lcom/hozonauto/commonbase/utils/NotificationUtils;->mBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {p2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p1, p5, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_5d
    return-void
.end method
