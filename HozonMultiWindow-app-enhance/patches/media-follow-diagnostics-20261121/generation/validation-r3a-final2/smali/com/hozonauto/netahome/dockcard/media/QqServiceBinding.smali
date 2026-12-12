.class public final Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;
.super Ljava/lang/Object;
.source "QqServiceBinding.java"

# interfaces
.implements Landroid/content/ServiceConnection;
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$SelectionGuard;,
        Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;,
        Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;,
        Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$DiagnosticListener;,
        Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;
    }
.end annotation


# static fields
.field private static final COMPONENT:Landroid/content/ComponentName;

.field private static final CONNECT_TIMEOUT_MS:J = 0x1388L

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.tencent.qqmusic.third.api.contract.IQQMusicApi"

.field private static final DESCRIPTORS:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final MAIN:Landroid/os/Handler;

.field public static final PACKAGE:Ljava/lang/String; = "com.tencent.qqmusiccar"

.field public static final REASON_BINDER_DIED:I = 0xb

.field public static final REASON_BIND_REJECTED:I = 0xf

.field public static final REASON_CLOSED_BY_OWNER:I = 0x10

.field public static final REASON_COMPONENT:I = 0x5

.field public static final REASON_CONTROLLER:I = 0x4

.field public static final REASON_DESCRIPTOR:I = 0xe

.field public static final REASON_DISCONNECTED:I = 0xc

.field public static final REASON_HOST_IDENTITY:I = 0x3

.field public static final REASON_LEASE_USED:I = 0x11

.field public static final REASON_MISSING_OWNER:I = 0x1

.field public static final REASON_NONE:I = 0x0

.field public static final REASON_NULL_BINDING:I = 0xd

.field public static final REASON_PERMISSION:I = 0x7

.field public static final REASON_SELECTION_REVOKED:I = 0x2

.field public static final REASON_SESSION_DESTROYED:I = 0x9

.field public static final REASON_SIGNER:I = 0x6

.field public static final REASON_TIMEOUT:I = 0xa

.field public static final REASON_UNAVAILABLE:I = 0x8

.field public static final SERVICE:Ljava/lang/String; = "com.tencent.qqmusiccar.third.api.QQMusicApiService"

.field public static final SIGNER:Ljava/lang/String; = "bf3db8c6cbbf11104eb62fc20e9dfb27b37445d84bdb529241ed498b0044fa1e"


# instance fields
.field private binding:Z

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private final controller:Landroid/media/session/MediaController;

.field private final death:Ljava/lang/Runnable;

.field private final generation:J

.field private final guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

.field private linked:Z

.field private listener:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;

.field private probing:Z

.field private rejection:I

.field private remote:Landroid/os/IBinder;

.field private final selectedUser:I

.field private final selectionRevoked:Ljava/lang/Runnable;

.field private final sessionCallback:Landroid/media/session/MediaController$Callback;

.field private sessionRegistered:Z

.field private final timeout:Ljava/lang/Runnable;

.field private final token:Landroid/media/session/MediaSession$Token;

.field private final uid:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 39
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.tencent.qqmusiccar"

    const-string v2, "com.tencent.qqmusiccar.third.api.QQMusicApiService"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->COMPONENT:Landroid/content/ComponentName;

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    .line 44
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v8}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;

    invoke-direct {v9}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0x1e

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->DESCRIPTORS:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;IJLandroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$SelectionGuard;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    .line 103
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectionRevoked:Ljava/lang/Runnable;

    .line 106
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$3;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->timeout:Ljava/lang/Runnable;

    .line 109
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$4;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->death:Ljava/lang/Runnable;

    .line 112
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$5;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$5;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->sessionCallback:Landroid/media/session/MediaController$Callback;

    .line 131
    if-eqz p1, :cond_93

    if-eqz p2, :cond_2a

    const/16 v1, 0xa

    if-ne p2, v1, :cond_93

    :cond_2a
    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_93

    if-eqz p5, :cond_93

    if-eqz p6, :cond_93

    if-eqz p7, :cond_93

    .line 133
    invoke-virtual {p5}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.tencent.qqmusiccar"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_93

    invoke-virtual {p5}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    if-eqz v1, :cond_93

    .line 135
    instance-of v1, p6, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    const/4 v3, 0x0

    if-eqz v1, :cond_89

    .line 139
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectedUser:I

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->generation:J

    .line 140
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p5}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->token:Landroid/media/session/MediaSession$Token;

    .line 141
    check-cast p6, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->listener:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;

    .line 142
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, v2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->uid:I

    .line 143
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->current()Z

    move-result p1

    if-eqz p1, :cond_76

    .line 147
    return-void

    .line 144
    :cond_76
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->rejectionReason()I

    move-result p2

    invoke-static {p7, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->diagnose(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;II)V

    .line 145
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    invoke-direct {p1, p2, v3}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;-><init>(ILcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;)V

    throw p1

    .line 136
    :cond_89
    const/4 p1, 0x1

    invoke-static {p7, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->diagnose(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;II)V

    .line 137
    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;

    invoke-direct {p2, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Rejected;-><init>(ILcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;)V

    throw p2

    .line 134
    :cond_93
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Explicit QQ user/session/observer required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectedUser:I

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->uid:I

    return p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;Landroid/os/IBinder;Z)V
    .registers 3

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->finishDescriptor(Landroid/os/IBinder;Z)V

    return-void
.end method

.method static synthetic access$1100()Landroid/os/Handler;
    .registers 1

    .line 28
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)J
    .registers 3

    .line 28
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->generation:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Landroid/media/session/MediaSession$Token;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->token:Landroid/media/session/MediaSession$Token;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Z
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->current()Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)I
    .registers 1

    .line 28
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    return p0
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;I)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)Landroid/os/IBinder;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->remote:Landroid/os/IBinder;

    return-object p0
.end method

.method private bind()V
    .registers 7

    .line 218
    const/16 v0, 0x8

    :try_start_2
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectionRevoked:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->start(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_12

    const/16 v1, 0x11

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 219
    :cond_12
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    if-eqz v1, :cond_17

    return-void

    .line 220
    :cond_17
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->sessionRegistered:Z

    .line 221
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->controller:Landroid/media/session/MediaController;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->sessionCallback:Landroid/media/session/MediaController$Callback;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    invoke-virtual {v2, v3, v4}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 222
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->current()Z

    move-result v2

    if-nez v2, :cond_2f

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 223
    :cond_2f
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->timeout:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1388

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    if-nez v2, :cond_3f

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 226
    :cond_3f
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->binding:Z

    .line 227
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.tencent.qqmusiccar.third.api.QQMusicApiService"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->COMPONENT:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v2, v3, p0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v1

    .line 228
    if-nez v1, :cond_5b

    const/16 v1, 0xf

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V
    :try_end_5b
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_5b} :catch_5c

    .line 229
    :cond_5b
    goto :goto_60

    :catch_5c
    move-exception v1

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    .line 230
    :goto_60
    return-void
.end method

.method private close(I)V
    .registers 6

    .line 281
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 282
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 283
    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    .line 284
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    .line 285
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->probing:Z

    .line 286
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectionRevoked:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->release(Ljava/lang/Runnable;)V

    .line 287
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->death:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 288
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->remote:Landroid/os/IBinder;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->remote:Landroid/os/IBinder;

    .line 289
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->linked:Z

    if-eqz v3, :cond_35

    .line 290
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->linked:Z

    .line 291
    :try_start_30
    invoke-interface {v1, p0, v0}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_33} :catch_34

    goto :goto_35

    :catch_34
    move-exception v1

    .line 293
    :cond_35
    :goto_35
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->sessionRegistered:Z

    if-eqz v1, :cond_44

    .line 294
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->sessionRegistered:Z

    .line 295
    :try_start_3b
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->controller:Landroid/media/session/MediaController;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->sessionCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v3}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_42} :catch_43

    goto :goto_44

    :catch_43
    move-exception v1

    .line 297
    :cond_44
    :goto_44
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->binding:Z

    if-eqz v1, :cond_51

    .line 298
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->binding:Z

    .line 299
    :try_start_4a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_4f} :catch_50

    goto :goto_51

    :catch_50
    move-exception v0

    .line 301
    :cond_51
    :goto_51
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->listener:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->listener:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;

    .line 302
    if-eqz v0, :cond_63

    .line 303
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->rejectionReason()I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->diagnose(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;II)V

    .line 304
    invoke-interface {v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;->onClosed()V

    .line 306
    :cond_63
    return-void
.end method

.method private current()Z
    .registers 12

    .line 150
    const-string v0, "com.tencent.qqmusiccar"

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    return v2

    .line 152
    :cond_8
    :try_start_8
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 153
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 154
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v4

    .line 155
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    .line 156
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    if-ne v6, v4, :cond_13e

    iget v6, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v6, v4, :cond_13e

    if-eqz v5, :cond_13e

    iget v6, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v6, v4, :cond_13e

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    .line 158
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13e

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    .line 159
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13e

    const v3, 0x186a0

    div-int v5, v4, v3

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectedUser:I

    if-eq v5, v6, :cond_59

    goto/16 :goto_13e

    .line 162
    :cond_59
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectionRevoked:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->permitsValidation(Ljava/lang/Runnable;)Z

    move-result v5

    const/4 v6, 0x2

    if-nez v5, :cond_75

    .line 163
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->rejectionReason()I

    move-result v0

    if-nez v0, :cond_6f

    .line 164
    const/16 v6, 0x11

    goto :goto_70

    :cond_6f
    nop

    .line 163
    :goto_70
    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0

    .line 165
    :cond_75
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->guard:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectedUser:I

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->generation:J

    iget-object v10, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v5, v7, v8, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard;->isCurrent(IJLandroid/media/session/MediaSession$Token;)Z

    move-result v5

    if-nez v5, :cond_88

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0

    .line 166
    :cond_88
    iget-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    if-eqz v5, :cond_8d

    return v2

    .line 167
    :cond_8d
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_138

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->token:Landroid/media/session/MediaSession$Token;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a9

    goto/16 :goto_138

    .line 169
    :cond_a9
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    .line 170
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->COMPONENT:Landroid/content/ComponentName;

    invoke-virtual {v1, v6, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object v2

    .line 171
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v6

    .line 172
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->COMPONENT:Landroid/content/ComponentName;

    invoke-virtual {v1, v7}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v7

    .line 173
    iget v8, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->uid:I

    div-int/2addr v8, v3

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->selectedUser:I

    if-ne v8, v3, :cond_132

    iget v3, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v8, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->uid:I

    if-ne v3, v8, :cond_132

    iget-boolean v3, v5, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v3, :cond_132

    .line 174
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->disabled(I)Z

    move-result v3

    if-nez v3, :cond_132

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->disabled(I)Z

    move-result v3

    if-nez v3, :cond_132

    iget-boolean v3, v2, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-eqz v3, :cond_132

    iget-boolean v3, v2, Landroid/content/pm/ServiceInfo;->exported:Z

    if-eqz v3, :cond_132

    iget-object v3, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 175
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_132

    const-string v0, "com.tencent.qqmusiccar.third.api.QQMusicApiService"

    iget-object v3, v2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_132

    iget-object v0, v2, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_132

    iget-object v0, v2, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->uid:I

    if-eq v0, v3, :cond_101

    goto :goto_132

    .line 178
    :cond_101
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->signedByExaminedPlayer(Landroid/content/pm/PackageManager;)Z

    move-result v0

    if-nez v0, :cond_10d

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0

    .line 179
    :cond_10d
    iget-object v0, v2, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    if-eqz v0, :cond_12d

    iget-object v0, v2, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_12d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->context:Landroid/content/Context;

    iget-object v1, v2, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    .line 180
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_12d

    .line 181
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0

    .line 182
    :cond_12d
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 177
    :cond_132
    :goto_132
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0

    .line 168
    :cond_138
    :goto_138
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0

    .line 161
    :cond_13e
    :goto_13e
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0
    :try_end_143
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_143} :catch_146
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_143} :catch_144

    return v0

    .line 183
    :catch_144
    move-exception v0

    goto :goto_147

    :catch_146
    move-exception v0

    :goto_147
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->reject(I)Z

    move-result v0

    return v0
.end method

.method private static diagnose(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;II)V
    .registers 4

    .line 189
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$DiagnosticListener;

    if-eqz v0, :cond_c

    .line 190
    :try_start_4
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$DiagnosticListener;

    invoke-interface {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$DiagnosticListener;->onRejected(II)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_9} :catch_a

    goto :goto_b

    .line 191
    :catch_a
    move-exception p0

    :goto_b
    nop

    .line 193
    :cond_c
    return-void
.end method

.method private static disabled(I)Z
    .registers 2

    .line 196
    if-eqz p0, :cond_6

    const/4 v0, 0x1

    if-eq p0, v0, :cond_6

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private finishDescriptor(Landroid/os/IBinder;Z)V
    .registers 5

    .line 254
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 255
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 256
    :cond_8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->probing:Z

    .line 257
    if-eqz p2, :cond_64

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->remote:Landroid/os/IBinder;

    if-eqz p2, :cond_12

    goto :goto_64

    .line 258
    :cond_12
    invoke-interface {p1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p2

    const/16 v1, 0xb

    if-nez p2, :cond_1e

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 259
    :cond_1e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->current()Z

    move-result p2

    if-nez p2, :cond_2a

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 261
    :cond_2a
    :try_start_2a
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->remote:Landroid/os/IBinder;

    .line 262
    invoke-interface {p1, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->linked:Z

    .line 263
    invoke-interface {p1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p1

    if-nez p1, :cond_3c

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 264
    :cond_3c
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->current()Z

    move-result p1

    if-nez p1, :cond_48

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 265
    :cond_48
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 266
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->listener:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;

    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$1;)V

    invoke-interface {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;->onBound(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Endpoint;)V
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_5a} :catch_5d
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_5a} :catch_5b

    .line 267
    goto :goto_63

    :catch_5b
    move-exception p1

    goto :goto_5e

    :catch_5d
    move-exception p1

    :goto_5e
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    .line 268
    :goto_63
    return-void

    .line 257
    :cond_64
    :goto_64
    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void
.end method

.method public static open(Landroid/content/Context;IJLandroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$SelectionGuard;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;)Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 121
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 122
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    move-object v1, p0

    move v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;-><init>(Landroid/content/Context;IJLandroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$SelectionGuard;Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$Listener;)V

    .line 124
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->bind()V

    .line 125
    return-object v0
.end method

.method private reject(I)Z
    .registers 2

    .line 186
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    const/4 p1, 0x0

    return p1
.end method

.method private static signedByExaminedPlayer(Landroid/content/pm/PackageManager;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 201
    const-string v0, "com.tencent.qqmusiccar"

    const/high16 v1, 0x8000000

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 202
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 203
    :cond_e
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 204
    if-eqz p0, :cond_5f

    array-length v0, p0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1b

    goto :goto_5f

    .line 206
    :cond_1b
    :try_start_1b
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    aget-object p0, p0, v1

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0x40

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 208
    array-length v2, p0

    move v3, v1

    :goto_34
    if-ge v3, v2, :cond_52

    aget-byte v4, p0, v3

    .line 209
    and-int/lit16 v4, v4, 0xff

    .line 210
    ushr-int/lit8 v5, v4, 0x4

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 208
    add-int/lit8 v3, v3, 0x1

    goto :goto_34

    .line 212
    :cond_52
    const-string p0, "bf3db8c6cbbf11104eb62fc20e9dfb27b37445d84bdb529241ed498b0044fa1e"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_5c
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1b .. :try_end_5c} :catch_5d

    return p0

    .line 213
    :catch_5d
    move-exception p0

    return v1

    .line 204
    :cond_5f
    :goto_5f
    return v1
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 273
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->death:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public close()V
    .registers 2

    .line 277
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    .line 278
    return-void
.end method

.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 2

    .line 271
    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 2

    .line 272
    const/16 p1, 0xd

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4

    .line 233
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 234
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 235
    :cond_8
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->probing:Z

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_3c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->COMPONENT:Landroid/content/ComponentName;

    invoke-virtual {v0, p1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    if-nez p2, :cond_1b

    goto :goto_3c

    .line 236
    :cond_1b
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->current()Z

    move-result p1

    if-nez p1, :cond_27

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->rejection:I

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void

    .line 237
    :cond_27
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->probing:Z

    .line 239
    :try_start_2a
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->DESCRIPTORS:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;

    invoke-direct {v0, p0, p2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;Landroid/os/IBinder;)V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_34} :catch_35

    .line 250
    goto :goto_3b

    :catch_35
    move-exception p1

    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    .line 251
    :goto_3b
    return-void

    .line 235
    :cond_3c
    :goto_3c
    const/4 p1, 0x5

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    .line 270
    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->close(I)V

    return-void
.end method
