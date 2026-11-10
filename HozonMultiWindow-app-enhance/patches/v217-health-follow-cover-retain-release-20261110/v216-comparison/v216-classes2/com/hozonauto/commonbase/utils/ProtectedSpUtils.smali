.class public Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;
.super Ljava/lang/Object;
.source "ProtectedSpUtils.java"


# static fields
.field private static context:Landroid/content/Context;

.field private static volatile instance:Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

.field private static volatile mSharedPreferences:Landroid/content/SharedPreferences;

.field private static volatile spName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;
    .registers 4

    .line 31
    const-class v0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    sget-object v1, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->instance:Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    if-nez v1, :cond_17

    .line 32
    monitor-enter v0

    .line 33
    :try_start_7
    sget-object v1, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->instance:Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    if-nez v1, :cond_12

    .line 34
    new-instance v1, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;-><init>()V

    sput-object v1, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->instance:Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    .line 36
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p0

    .line 38
    :cond_17
    :goto_17
    monitor-enter v0

    .line 39
    :try_start_18
    sget-object v1, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->spName:Ljava/lang/String;

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 40
    sput-object p0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->spName:Ljava/lang/String;

    .line 41
    sget-object p0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->spName:Ljava/lang/String;

    const/4 v2, 0x0

    .line 42
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->mSharedPreferences:Landroid/content/SharedPreferences;

    .line 44
    :cond_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_18 .. :try_end_2e} :catchall_31

    .line 45
    sget-object p0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->instance:Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    return-object p0

    :catchall_31
    move-exception p0

    .line 44
    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw p0
.end method

.method public static initContext(Landroid/content/Context;)V
    .registers 1

    .line 27
    sput-object p0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getInt(Ljava/lang/String;I)I
    .registers 4

    .line 196
    sget-object v0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 176
    sget-object v0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public putInt(Ljava/lang/String;I)V
    .registers 4

    .line 186
    sget-object v0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 61
    sget-object v0, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
