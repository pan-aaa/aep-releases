.class public final Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;
.super Ljava/lang/Object;
.source "LyricProtocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;,
        Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    }
.end annotation


# static fields
.field public static final CLEAR:I = 0x3

.field public static final DISCONNECT:I = 0x4

.field public static final DOCUMENT:I = 0x1

.field public static final LEASE_MS:J = 0x3a98L

.field public static final PAUSED:I = 0x2

.field public static final PLAYING:I = 0x1

.field public static final POSITION:I = 0x2

.field public static final STOPPED:I = 0x3

.field public static final TIME_UNIT:Ljava/lang/String; = "ms"

.field public static final VERSION:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static connect(ILjava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;
    .registers 3

    .line 35
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 36
    const/4 v0, 0x1

    if-ne p0, v0, :cond_15

    if-eqz p1, :cond_15

    const-string p0, "[A-Za-z0-9_.-]{1,128}"

    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_15

    .line 38
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->connect(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    move-result-object p0

    return-object p0

    .line 37
    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unsupported lyric protocol/provider"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static requireLocalMain()V
    .registers 2

    .line 73
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    if-ne v0, v1, :cond_1d

    .line 74
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_15

    .line 75
    return-void

    .line 74
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "UI thread required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 73
    :cond_1d
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Local adapter only"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
