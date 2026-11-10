.class public Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;
.super Ljava/lang/Object;
.source "ByteDanceDataApi.java"


# static fields
.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static volatile appName:Ljava/lang/String;

.field private static volatile appVersion:Ljava/lang/String;

.field private static volatile contentResolver:Landroid/content/ContentResolver;

.field private static instance:Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "content://com.sensorsdata.manager.ByteDanceContentProvider/events"

    .line 25
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;
    .registers 2

    const-class v0, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    monitor-enter v0

    .line 37
    :try_start_3
    sget-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->instance:Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    if-nez v1, :cond_24

    .line 38
    new-instance v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;-><init>()V

    sput-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->instance:Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;

    .line 39
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getAppPckName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appName:Ljava/lang/String;

    .line 40
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getAppVersionName()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appVersion:Ljava/lang/String;

    .line 41
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sput-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->contentResolver:Landroid/content/ContentResolver;

    .line 43
    :cond_24
    sget-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->instance:Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_28

    monitor-exit v0

    return-object v1

    :catchall_28
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public declared-synchronized uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 5

    monitor-enter p0

    .line 51
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "ByteDanceDataApi"

    const-string p2, "uploadEvent event is null "

    .line 52
    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_e} :catch_a6
    .catchall {:try_start_1 .. :try_end_e} :catchall_a4

    .line 53
    monitor-exit p0

    return-void

    .line 55
    :cond_10
    :try_start_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "event"

    .line 57
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez p2, :cond_21

    .line 59
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 60
    :cond_21
    sget-object p1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appName:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2e

    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getAppPckName()Ljava/lang/String;

    move-result-object p1

    goto :goto_30

    :cond_2e
    sget-object p1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appName:Ljava/lang/String;

    :goto_30
    sput-object p1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appName:Ljava/lang/String;

    .line 61
    sget-object p1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appVersion:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3f

    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getAppVersionName()Ljava/lang/String;

    move-result-object p1

    goto :goto_41

    :cond_3f
    sget-object p1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appVersion:Ljava/lang/String;

    :goto_41
    sput-object p1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appVersion:Ljava/lang/String;

    const-string p1, "app_name"

    .line 62
    sget-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appName:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "app_version"

    .line 63
    sget-object v1, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->appVersion:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "properties"

    .line 65
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "ByteDanceDataApi"

    .line 66
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uploadEvent paramsObj: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    const-string p2, "data"

    .line 69
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "created_at"

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 71
    sget-object p2, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->contentResolver:Landroid/content/ContentResolver;

    if-nez p2, :cond_94

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    goto :goto_96

    :cond_94
    sget-object p2, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->contentResolver:Landroid/content/ContentResolver;

    :goto_96
    sput-object p2, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->contentResolver:Landroid/content/ContentResolver;

    .line 72
    sget-object p2, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->contentResolver:Landroid/content/ContentResolver;

    if-eqz p2, :cond_aa

    .line 73
    sget-object p2, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->contentResolver:Landroid/content/ContentResolver;

    sget-object v0, Lcom/hozonauto/commonbase/tracking/ByteDanceDataApi;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p2, v0, p1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_a3} :catch_a6
    .catchall {:try_start_10 .. :try_end_a3} :catchall_a4

    goto :goto_aa

    :catchall_a4
    move-exception p1

    goto :goto_ac

    :catch_a6
    move-exception p1

    .line 76
    :try_start_a7
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_a4

    .line 78
    :cond_aa
    :goto_aa
    monitor-exit p0

    return-void

    :goto_ac
    monitor-exit p0

    throw p1
.end method
