.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;
.super Ljava/lang/Object;
.source "SourceAvailability.java"


# instance fields
.field public final enabled:Z

.field public final installed:Z

.field private final launch:Landroid/content/Intent;

.field public final launchable:Z

.field public final reason:Ljava/lang/String;

.field public final uid:I


# direct methods
.method private constructor <init>(ZZZILjava/lang/String;Landroid/content/Intent;)V
    .registers 7

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->enabled:Z

    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launchable:Z

    .line 24
    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->reason:Ljava/lang/String;

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launch:Landroid/content/Intent;

    .line 25
    return-void
.end method

.method static browserRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;
    .registers 6

    .line 61
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 62
    if-eqz v0, :cond_7

    return-object v0

    .line 63
    :cond_7
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "\u6b64\u97f3\u6e90\u672a\u63d0\u4f9b\u53ef\u8bbf\u95ee\u7684\u5a92\u4f53\u670d\u52a1\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u64ad\u653e"

    return-object p0

    .line 64
    :cond_12
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserComponent()Landroid/content/ComponentName;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object v0

    .line 65
    iget-boolean v1, v0, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-eqz v1, :cond_57

    iget-boolean v1, v0, Landroid/content/pm/ServiceInfo;->exported:Z

    if-eqz v1, :cond_57

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->componentEnabled(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;)Z

    move-result v1

    if-eqz v1, :cond_57

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v1, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 66
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    iget-object p1, v0, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    if-eq p1, p2, :cond_46

    goto :goto_57

    .line 68
    :cond_46
    iget-object p1, v0, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    if-eqz p1, :cond_55

    iget-object p1, v0, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_55

    .line 69
    const-string p0, "\u672a\u83b7\u5a92\u4f53\u670d\u52a1\u6743\u9650"

    return-object p0

    .line 70
    :cond_55
    const/4 p0, 0x0

    return-object p0

    .line 67
    :cond_57
    :goto_57
    const-string p0, "\u5a92\u4f53\u670d\u52a1\u4e0d\u53ef\u7528"
    :try_end_59
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_59} :catch_5a
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_59} :catch_5a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_59} :catch_5a

    return-object p0

    .line 71
    :catch_5a
    move-exception p0

    const-string p0, "\u5a92\u4f53\u670d\u52a1\u4e0d\u53ef\u8bbf\u95ee"

    return-object p0
.end method

.method private static componentEnabled(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;)Z
    .registers 2

    .line 74
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result p0

    .line 75
    const/4 p1, 0x1

    if-eqz p0, :cond_b

    if-ne p0, p1, :cond_a

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :cond_b
    :goto_b
    return p1
.end method

.method public static identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;
    .registers 5

    .line 54
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    .line 55
    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-eqz v1, :cond_1c

    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->enabled:Z

    if-eqz v1, :cond_1c

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    if-eq v0, p2, :cond_11

    goto :goto_1c

    .line 56
    :cond_11
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->knownSigner(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-nez p0, :cond_1a

    const-string p0, "\u5e94\u7528\u7b7e\u540d\u4e0e\u5df2\u6838\u5bf9\u7248\u672c\u4e0d\u540c"

    return-object p0

    .line 57
    :cond_1a
    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_1c
    :goto_1c
    const-string p0, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    return-object p0
.end method

.method public static inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;
    .registers 16

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 29
    const/16 v1, 0x13

    :try_start_6
    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 30
    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v4

    .line 31
    iget-boolean v5, v2, Landroid/content/pm/ApplicationInfo;->enabled:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_2a

    iget v5, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v7, 0x40000000    # 2.0f

    and-int/2addr v5, v7

    if-nez v5, :cond_2a

    const/4 v5, 0x2

    if-eq v4, v5, :cond_2a

    const/4 v5, 0x3

    if-eq v4, v5, :cond_2a

    const/4 v5, 0x4

    if-eq v4, v5, :cond_2a

    move v9, v6

    goto :goto_2b

    :cond_2a
    move v9, v3

    .line 35
    :goto_2b
    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 36
    const/4 v5, 0x0

    if-nez v4, :cond_36

    move-object v7, v5

    goto :goto_3a

    :cond_36
    invoke-virtual {v0, v4, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v7

    .line 37
    :goto_3a
    if-nez v7, :cond_3e

    move-object v7, v5

    goto :goto_40

    :cond_3e
    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 38
    :goto_40
    if-eqz v9, :cond_73

    if-eqz v7, :cond_73

    iget-boolean v8, v7, Landroid/content/pm/ActivityInfo;->enabled:Z

    if-eqz v8, :cond_73

    iget-boolean v8, v7, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v8, :cond_73

    new-instance v8, Landroid/content/ComponentName;

    iget-object v10, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v11, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v8, v10, v11}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-static {v0, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->componentEnabled(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;)Z

    move-result v0

    if-eqz v0, :cond_73

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 40
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_73

    iget-object v0, v7, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    if-eqz v0, :cond_71

    iget-object v0, v7, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    .line 41
    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_73

    :cond_71
    move v10, v6

    goto :goto_74

    :cond_73
    move v10, v3

    .line 42
    :goto_74
    if-eqz v10, :cond_88

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    new-instance v0, Landroid/content/ComponentName;

    iget-object v3, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v4, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v4

    .line 43
    :cond_88
    if-nez v9, :cond_8d

    const/16 v6, 0xc

    goto :goto_92

    :cond_8d
    if-eqz v10, :cond_90

    goto :goto_92

    :cond_90
    const/16 v6, 0xd

    :goto_92
    iget p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v1, v6, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 44
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    iget v11, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 45
    if-nez v9, :cond_a4

    const-string p0, "\u5e94\u7528\u5df2\u505c\u7528"

    goto :goto_ab

    :cond_a4
    if-eqz v10, :cond_a9

    const-string p0, "\u53ef\u6253\u5f00"

    goto :goto_ab

    :cond_a9
    const-string p0, "\u6ca1\u6709\u83b7\u51c6\u7684\u542f\u52a8\u5165\u53e3"

    :goto_ab
    move-object v12, p0

    if-eqz v10, :cond_b0

    move-object v13, v4

    goto :goto_b1

    :cond_b0
    move-object v13, v5

    :goto_b1
    const/4 v8, 0x1

    invoke-direct/range {v7 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;-><init>(ZZZILjava/lang/String;Landroid/content/Intent;)V
    :try_end_b5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6 .. :try_end_b5} :catch_ba
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_b5} :catch_b8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_b5} :catch_b6

    .line 44
    return-object v7

    .line 46
    :catch_b6
    move-exception v0

    goto :goto_bb

    :catch_b8
    move-exception v0

    goto :goto_bb

    :catch_ba
    move-exception v0

    .line 47
    :goto_bb
    iget p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/16 p1, 0xb

    invoke-static {v1, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 48
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    const-string v7, "\u672a\u5b89\u88c5\u6216\u5f53\u524d\u7528\u6237\u4e0d\u53ef\u89c1"

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;-><init>(ZZZILjava/lang/String;Landroid/content/Intent;)V

    return-object v2
.end method

.method static knownSigner(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 9

    .line 79
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/high16 v2, 0x8000000

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 80
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v1, :cond_6a

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v1}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_6a

    .line 81
    :cond_1a
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 82
    if-eqz p0, :cond_69

    array-length v1, p0

    const/4 v2, 0x1

    if-eq v1, v2, :cond_27

    goto :goto_69

    .line 83
    :cond_27
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 85
    array-length v2, p0

    move v3, v0

    :goto_40
    if-ge v3, v2, :cond_5e

    aget-byte v4, p0, v3

    ushr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0xf

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_40

    .line 86
    :cond_5e
    iget-object p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_68} :catch_6b

    return p0

    .line 82
    :cond_69
    :goto_69
    return v0

    .line 80
    :cond_6a
    :goto_6a
    return v0

    .line 87
    :catch_6b
    move-exception p0

    return v0
.end method


# virtual methods
.method public launchIntent()Landroid/content/Intent;
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launch:Landroid/content/Intent;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_13

    :cond_6
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launch:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    :goto_13
    return-object v0
.end method
