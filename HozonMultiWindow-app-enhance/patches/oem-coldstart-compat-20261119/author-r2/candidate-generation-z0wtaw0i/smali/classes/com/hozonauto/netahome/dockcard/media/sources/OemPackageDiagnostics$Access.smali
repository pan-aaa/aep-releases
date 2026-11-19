.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Access"
.end annotation


# instance fields
.field helper:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field icon:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field icons:Ljava/lang/reflect/Field;

.field id:Ljava/lang/reflect/Method;

.field metadata:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field newPlay:Ljava/lang/reflect/Field;

.field packageLookup:I

.field volatile packageReadFailed:Z

.field pkg:Ljava/lang/reflect/Field;

.field play:Ljava/lang/reflect/Field;


# direct methods
.method constructor <init>()V
    .registers 7

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageLookup:I

    .line 62
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_9
    const-string v4, "of.mediaserver.hz.HzMediaInfo"

    const-class v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-static {v4, v2, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    iput-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->metadata:Ljava/lang/Class;

    .line 63
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->metadata:Ljava/lang/Class;

    const-string v5, "packageName"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    iput-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    .line 64
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    const-class v5, Ljava/lang/String;

    if-eq v4, v5, :cond_31

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    const/4 v4, 0x4

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageLookup:I

    goto :goto_47

    .line 65
    :cond_31
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/16 v4, 0x9

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageLookup:I
    :try_end_3a
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_3a} :catch_41
    .catchall {:try_start_9 .. :try_end_3a} :catchall_3b

    goto :goto_47

    .line 67
    :catchall_3b
    move-exception v4

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageLookup:I

    goto :goto_48

    .line 66
    :catch_41
    move-exception v0

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    const/4 v0, 0x3

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageLookup:I

    .line 67
    :goto_47
    nop

    .line 68
    :goto_48
    :try_start_48
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->metadata:Ljava/lang/Class;

    const-string v4, "playState"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v0, v4, :cond_5f

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    goto :goto_68

    :cond_5f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_64
    .catchall {:try_start_48 .. :try_end_64} :catchall_65

    goto :goto_68

    :catchall_65
    move-exception v0

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    .line 69
    :goto_68
    :try_start_68
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->metadata:Ljava/lang/Class;

    const-string v4, "newPlayState"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v0, v4, :cond_7f

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    goto :goto_88

    :cond_7f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_84
    .catchall {:try_start_68 .. :try_end_84} :catchall_85

    goto :goto_88

    :catchall_85
    move-exception v0

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    .line 71
    :goto_88
    :try_start_88
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

    const-class v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-static {v0, v2, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->helper:Ljava/lang/Class;

    .line 72
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->helper:Ljava/lang/Class;

    const-string v4, "iconList"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icons:Ljava/lang/reflect/Field;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icons:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 73
    const-string v0, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean"

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icon:Ljava/lang/Class;

    .line 74
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icon:Ljava/lang/Class;

    const-string v1, "getMediaSource"

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->id:Ljava/lang/reflect/Method;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->id:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v0, v1, :cond_cb

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->id:Ljava/lang/reflect/Method;
    :try_end_cb
    .catchall {:try_start_88 .. :try_end_cb} :catchall_cc

    .line 75
    :cond_cb
    goto :goto_d1

    :catchall_cc
    move-exception v0

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icons:Ljava/lang/reflect/Field;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->id:Ljava/lang/reflect/Method;

    .line 76
    :goto_d1
    return-void
.end method
