.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field public static final NEXT:I = 0x3

.field private static final OEM_DELIVERY:Ljava/lang/Runnable;

.field private static final OEM_PENDING_MS:J = 0x2710L

.field private static final PACKAGES:Landroid/content/BroadcastReceiver;

.field public static final PAUSE:I = 0x2

.field public static final PLAY:I = 0x1

.field public static final PREVIOUS:I = 0x4

.field public static final SEEK:I = 0x5

.field private static attachListener:Landroid/view/View$OnAttachStateChangeListener;

.field private static boundRoot:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field private static card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

.field private static context:Landroid/content/Context;

.field private static directoryRoot:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile explicitSelectionEpoch:J

.field private static followedBinding:Z

.field private static followedToken:Landroid/media/session/MediaSession$Token;

.field private static volatile follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

.field private static helper:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static holder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field private static metadata:Landroid/media/MediaMetadata;

.field private static volatile oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static oemWaitAt:J

.field private static pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field private static receiverRegistered:Z

.field private static seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static state:Landroid/media/session/PlaybackState;

.field private static status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    .line 22
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    .line 30
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 37
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    .line 51
    const-string v0, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 54
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 56
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->PACKAGES:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->deliverPendingOem()V

    return-void
.end method

.method static synthetic access$100()J
    .registers 2

    .line 19
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    return-wide v0
.end method

.method static synthetic access$1000()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    return-void
.end method

.method static synthetic access$1100()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    return-void
.end method

.method static synthetic access$1200()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    return-void
.end method

.method static synthetic access$1300()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    return-void
.end method

.method static synthetic access$1400()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return-void
.end method

.method static synthetic access$1500()Landroid/media/MediaMetadata;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object v0
.end method

.method static synthetic access$1502(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 1

    .line 19
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object p0
.end method

.method static synthetic access$1602(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 1

    .line 19
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    return-object p0
.end method

.method static synthetic access$1702(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 19
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return-void
.end method

.method static synthetic access$1900()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    return-object v0
.end method

.method static synthetic access$200()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    return-object v0
.end method

.method static synthetic access$300()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/String;)V
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$702(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 19
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object p0
.end method

.method static synthetic access$800()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$802(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 19
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$900()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->registerPackages()V

    return-void
.end method

.method public static allowOemInfo(Ljava/lang/Object;)Z
    .registers 6

    .line 454
    const/16 v0, 0x19

    const/4 v1, 0x0

    if-nez p0, :cond_f

    const/16 p0, 0xb

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    invoke-static {v0, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1

    .line 455
    :cond_f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v2

    if-eqz v2, :cond_16

    return v1

    .line 457
    :cond_16
    :try_start_16
    const-string v2, "getSourceType"

    new-array v3, v1, [Ljava/lang/Class;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 458
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v2

    .line 459
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 460
    if-eqz v2, :cond_42

    if-eqz v3, :cond_42

    iget v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v4, p0, :cond_42

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 462
    const/4 v3, 0x0

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 463
    const/16 v3, 0x17

    invoke-static {v3, p0, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 465
    :cond_42
    if-eqz v2, :cond_46

    const/4 v3, 0x1

    goto :goto_48

    :cond_46
    const/16 v3, 0xa

    :goto_48
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v0, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_4f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_16 .. :try_end_4f} :catch_50

    .line 466
    return v2

    .line 468
    :catch_50
    move-exception p0

    return v1
.end method

.method public static allowOemMetadata(I)Z
    .registers 2

    .line 445
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 446
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eqz v0, :cond_1c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v0, p0, :cond_1e

    :cond_1c
    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    .line 445
    :goto_1f
    return p0
.end method

.method public static allowOemSource(I)Z
    .registers 3

    .line 449
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 450
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result p0

    if-eqz p0, :cond_20

    if-eqz v1, :cond_1e

    .line 451
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_20

    :cond_1e
    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    .line 450
    :goto_21
    return p0
.end method

.method public static beforeSelect(I)V
    .registers 10

    .line 145
    const-string v0, "\u8bf7\u9009\u62e9\u97f3\u6e90"

    const-string v1, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-eqz v3, :cond_1b

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->manualSelection()V

    .line 146
    :cond_1b
    const/4 v3, 0x0

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 147
    if-nez v2, :cond_31

    if-nez p0, :cond_29

    goto :goto_31

    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown source handle"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_31
    :goto_31
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 149
    if-eqz p0, :cond_51

    if-eqz v4, :cond_51

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v5

    if-eqz v5, :cond_51

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v5, :cond_51

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v6, 0x2

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJ)Z

    .line 150
    :cond_51
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 151
    :try_start_57
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_be

    .line 152
    if-nez v2, :cond_5d

    goto :goto_5e

    :cond_5d
    move-object v0, v1

    :goto_5e
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 153
    const/16 v0, 0x12

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    const/4 v5, 0x1

    invoke-static {v0, v5, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 154
    if-eqz v2, :cond_7c

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_7c

    const/16 v0, 0x18

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 155
    :cond_7c
    if-eqz v2, :cond_8d

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_8d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_8d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 156
    :cond_8d
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 157
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9b

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;I)V

    .line 158
    :cond_9b
    if-nez v2, :cond_9e

    return-void

    .line 161
    :cond_9e
    :try_start_9e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 162
    const-string v1, "removeMediaInfo"

    new-array v2, v5, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b5
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9e .. :try_end_b5} :catch_b7

    .line 163
    nop

    .line 164
    return-void

    .line 163
    :catch_b7
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 152
    :catchall_be
    move-exception p0

    if-nez v2, :cond_c2

    goto :goto_c3

    :cond_c2
    move-object v0, v1

    :goto_c3
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    throw p0
.end method

.method public static beginSeek()V
    .registers 1

    .line 405
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-void
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 4

    .line 84
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 85
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_13

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_13

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    return-void

    .line 86
    :cond_13
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 87
    if-eqz v0, :cond_26

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz v1, :cond_26

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 88
    :cond_26
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 90
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 92
    :try_start_3c
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;-><init>(Ljava/lang/Object;)V
    :try_end_41
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3c .. :try_end_41} :catch_7f

    .line 93
    nop

    .line 94
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 95
    new-instance p0, Ljava/lang/ref/WeakReference;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 96
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_5a

    move-object p0, v0

    goto :goto_5b

    :cond_5a
    const/4 p0, 0x0

    :goto_5b
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    .line 97
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;-><init>(Ljava/lang/ref/WeakReference;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 115
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 116
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_7e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->registerPackages()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result p0

    if-eqz p0, :cond_7b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    :cond_7b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 117
    :cond_7e
    return-void

    .line 93
    :catch_7f
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Source card ABI mismatch"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static cancelSeek()V
    .registers 3

    .line 408
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 409
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 410
    if-eqz v0, :cond_1d

    :try_start_b
    const-string v1, "isDragSeekBar"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_15
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_b .. :try_end_15} :catch_16

    goto :goto_1d

    .line 411
    :catch_16
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_1d
    :goto_1d
    nop

    .line 412
    return-void
.end method

.method static capabilitySummary(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 2

    .line 386
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-nez v0, :cond_7

    const-string p0, "\u542f\u52a8\uff0f\u5a92\u4f53\uff0f\u63a7\u5236\uff0f\u6b4c\u8bcd\uff1a\u7b49\u5f85\u521d\u59cb\u5316"

    goto :goto_d

    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->describe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;

    move-result-object p0

    :goto_d
    return-object p0
.end method

.method private static clear(Ljava/lang/String;)V
    .registers 2

    .line 367
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 368
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_10

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 369
    :cond_10
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 370
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 371
    return-void
.end method

.method private static closeBrowser()V
    .registers 1

    .line 365
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    :cond_c
    return-void
.end method

.method public static control(III)V
    .registers 5

    .line 435
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 436
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;

    invoke-direct {v1, v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;III)V

    .line 440
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_17

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_1c

    :cond_17
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 441
    :goto_1c
    return-void
.end method

.method private static deliverPendingOem()V
    .registers 9

    .line 210
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 212
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v1

    :try_start_6
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_df

    .line 213
    if-nez v2, :cond_c

    return-void

    .line 214
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x2710

    sub-long/2addr v3, v0

    .line 216
    iget-wide v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long v0, v0, v5

    const/4 v1, 0x0

    if-nez v0, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    move v0, v1

    .line 217
    :goto_22
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    const/4 v6, 0x0

    if-lez v5, :cond_ca

    if-eqz v0, :cond_ca

    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->hadRoot:Z

    if-eqz v0, :cond_3f

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    if-eq v0, v5, :cond_3f

    goto/16 :goto_ca

    .line 221
    :cond_3f
    move-wide v7, v3

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 222
    if-eqz v4, :cond_a9

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto :goto_a9

    .line 229
    :cond_4b
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 230
    :try_start_4e
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-eq v0, v2, :cond_54

    monitor-exit v3

    return-void

    .line 231
    :cond_54
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 232
    monitor-exit v3
    :try_end_57
    .catchall {:try_start_4e .. :try_end_57} :catchall_a6

    .line 233
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 234
    if-eqz v0, :cond_9f

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_66

    goto :goto_9f

    .line 235
    :cond_66
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-eqz v0, :cond_9e

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v3

    invoke-virtual {v4, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->acceptsOem(IZ)Z

    move-result v0

    if-eqz v0, :cond_9e

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOem(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;I)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 236
    const/16 v0, 0xd

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v3, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 237
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->request(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V

    .line 239
    :cond_9e
    return-void

    .line 234
    :cond_9f
    :goto_9f
    const/4 v0, 0x7

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v2, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 232
    :catchall_a6
    move-exception v0

    :try_start_a7
    monitor-exit v3
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_a6

    throw v0

    .line 223
    :cond_a9
    :goto_a9
    const/16 v0, 0x14

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v3, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 224
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 225
    :try_start_b3
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v2, :cond_c5

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 226
    :cond_c5
    monitor-exit v3

    .line 227
    return-void

    .line 226
    :catchall_c7
    move-exception v0

    monitor-exit v3
    :try_end_c9
    .catchall {:try_start_b3 .. :try_end_c9} :catchall_c7

    throw v0

    .line 218
    :cond_ca
    :goto_ca
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    :try_start_cd
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v2, :cond_d3

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    :cond_d3
    monitor-exit v3
    :try_end_d4
    .catchall {:try_start_cd .. :try_end_d4} :catchall_dc

    .line 219
    const/16 v0, 0xf

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v2, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 218
    :catchall_dc
    move-exception v0

    :try_start_dd
    monitor-exit v3
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_dc

    throw v0

    .line 212
    :catchall_df
    move-exception v0

    :try_start_e0
    monitor-exit v1
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_df

    throw v0
.end method

.method static directoryChanged(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 119
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 120
    const/4 v1, 0x0

    if-nez p0, :cond_1a

    .line 121
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-nez p0, :cond_19

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 122
    :cond_19
    return-void

    .line 124
    :cond_1a
    if-nez v0, :cond_22

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v2

    if-nez v2, :cond_2c

    :cond_22
    if-eqz v0, :cond_77

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    .line 125
    :cond_2c
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 127
    :try_start_32
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 129
    if-nez v0, :cond_42

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    .line 130
    :cond_42
    if-eqz p1, :cond_6f

    .line 131
    const-string v2, "mOnAudioSourceSelect"

    invoke-static {p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 132
    if-eqz v0, :cond_6f

    if-eqz p1, :cond_6f

    const-string v2, "onPageSelect"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v1, v3, v4

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_32 .. :try_end_6f} :catch_70

    .line 135
    :cond_6f
    goto :goto_77

    :catch_70
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 137
    :cond_77
    :goto_77
    return-void
.end method

.method public static dispatchOemInfo(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    .line 193
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static dragging()Z
    .registers 1

    .line 406
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static finishSeek(Landroid/widget/SeekBar;)Z
    .registers 6

    .line 414
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 415
    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_1a

    :cond_18
    move v2, v1

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 v2, 0x1

    .line 416
    :goto_1b
    if-eqz v2, :cond_4f

    .line 417
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 418
    if-eqz v3, :cond_36

    :try_start_25
    const-string v4, "isDragSeekBar"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v3, v4, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25 .. :try_end_2e} :catch_2f

    goto :goto_36

    .line 419
    :catch_2f
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_36
    :goto_36
    nop

    .line 420
    if-eqz v0, :cond_4f

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v1

    if-eqz v1, :cond_4f

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v1, 0x5

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    .line 422
    :cond_4f
    return v2
.end method

.method static followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 2

    .line 181
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz p0, :cond_12

    if-eqz v0, :cond_12

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static followOem(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;I)Z
    .registers 5

    .line 315
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 316
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_34

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-nez p0, :cond_34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_34

    .line 317
    :cond_1d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v2, 0x1

    if-ne p0, p1, :cond_27

    return v2

    .line 318
    :cond_27
    :try_start_27
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    :try_end_2a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_27 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    return v2

    .line 319
    :catch_2b
    move-exception p0

    goto :goto_2e

    :catch_2d
    move-exception p0

    .line 320
    :goto_2e
    const/16 p0, 0x12

    invoke-static {p0, p1, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v1

    .line 316
    :cond_34
    :goto_34
    return v1
.end method

.method static followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z
    .registers 9

    .line 294
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 295
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_92

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-eqz v0, :cond_92

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_18

    goto/16 :goto_92

    .line 296
    :cond_18
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v2, 0x1

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v0

    if-eqz v0, :cond_3a

    return v2

    .line 298
    :cond_3a
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-nez v0, :cond_59

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne v0, v3, :cond_59

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_59

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v0

    if-eqz v0, :cond_59

    return v2

    .line 300
    :cond_59
    :try_start_59
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 301
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 302
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 303
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;

    invoke-direct {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;-><init>()V

    invoke-direct {v3, v4, p1, v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 309
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0
    :try_end_82
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_59 .. :try_end_82} :catch_86
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_82} :catch_84

    xor-int/2addr p0, v2

    return p0

    .line 310
    :catch_84
    move-exception p2

    goto :goto_87

    :catch_86
    move-exception p2

    .line 311
    :goto_87
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const/16 p0, 0x12

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0, p1, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v1

    .line 295
    :cond_92
    :goto_92
    return v1
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 262
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 263
    const-string v1, "iconList"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 264
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x80

    if-gt v2, v3, :cond_f4

    .line 265
    nop

    .line 266
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_3e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1b

    new-array v6, v5, [Ljava/lang/Class;

    new-array v7, v5, [Ljava/lang/Object;

    const-string v8, "getMediaSource"

    invoke-static {v3, v8, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne v6, v7, :cond_1b

    goto :goto_3f

    :cond_3e
    move-object v3, v4

    .line 267
    :goto_3f
    if-eqz v3, :cond_ec

    .line 268
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 269
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 270
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    .line 271
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v4, 0x1

    sput-boolean v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    .line 272
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V

    .line 273
    invoke-static {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 274
    const-string v2, "\u7b49\u5f85\u65b0\u97f3\u6e90\u7684\u5b9e\u9645\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 276
    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1, v5, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 277
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 278
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_e8

    .line 279
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 280
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mCurrentMode"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 281
    new-array v1, v4, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v5

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "removeMediaInfo"

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 284
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 285
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v5

    const-string v3, "updateEmptyView"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 286
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 288
    const/16 v0, 0x15

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, p0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 290
    :cond_e8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 291
    return-void

    .line 267
    :cond_ec
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Source no longer joined"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 264
    :cond_f4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Source list bound"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static followTokenValid(Landroid/media/session/MediaController;)Z
    .registers 3

    .line 241
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 242
    if-eqz v0, :cond_12

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 2

    .line 252
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_38

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-eqz p0, :cond_38

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    if-nez p0, :cond_f

    goto :goto_38

    .line 253
    :cond_f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 254
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 255
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 256
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u7b49\u5f85\u660e\u786e\u64ad\u653e\u4f1a\u8bdd"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 257
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 258
    return-void

    .line 252
    :cond_38
    :goto_38
    return-void
.end method

.method static followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z
    .registers 2

    .line 178
    if-eqz p0, :cond_2a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-ne v0, p0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne p0, v0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p0, 0x0

    :goto_2b
    return p0
.end method

.method public static handleClick(Ljava/lang/Object;Landroid/view/View;)Z
    .registers 6

    .line 395
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_e

    return v1

    .line 396
    :cond_e
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_19

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->bind(Ljava/lang/Object;)V

    .line 397
    :cond_19
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const/4 v0, 0x1

    if-eqz p0, :cond_84

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_84

    .line 398
    :cond_25
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->isRootOrCover(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_37

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    goto :goto_83

    .line 399
    :cond_37
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "dock_card_btn_play_pause"

    invoke-virtual {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    const/4 v2, 0x3

    if-eqz p0, :cond_5b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 400
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    if-eqz p1, :cond_56

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result p1

    if-ne p1, v2, :cond_56

    const/4 p1, 0x2

    goto :goto_57

    :cond_56
    move p1, v0

    .line 399
    :goto_57
    invoke-static {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_83

    .line 401
    :cond_5b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v3, "dock_card_btn_next"

    invoke-virtual {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6f

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_83

    .line 402
    :cond_6f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "dock_card_btn_previous"

    invoke-virtual {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_83

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 p1, 0x4

    invoke-static {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    .line 403
    :cond_83
    :goto_83
    return v0

    .line 397
    :cond_84
    :goto_84
    return v0
.end method

.method public static init(Ljava/lang/Object;)V
    .registers 5

    .line 74
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    :cond_e
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    .line 76
    :try_start_15
    const-string v0, "mContext"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    .line 77
    const-string v0, "mDockCardItemMediaBinding"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 78
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "getRoot"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 79
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V
    :try_end_40
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_15 .. :try_end_40} :catch_42

    .line 81
    nop

    .line 82
    return-void

    .line 81
    :catch_42
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 9

    .line 345
    :try_start_0
    const-string v0, "com.hozonauto.netahome.dockcard.media.McLyricEngine"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 346
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_24

    const-string v4, "onMetadataRemoved"

    new-array v5, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    :cond_24
    const-string p0, "onSourceChanged"

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, p0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    if-nez p1, :cond_33

    goto :goto_35

    :cond_33
    iget v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_35
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_40} :catch_4a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_40} :catch_41

    goto :goto_4b

    .line 349
    :catch_41
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Lyrics invalidation ABI changed"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 348
    :catch_4a
    move-exception p0

    .line 349
    :goto_4b
    nop

    .line 350
    return-void
.end method

.method static latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 5

    .line 195
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, p0, :cond_e

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 471
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 6

    .line 245
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 246
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_2a

    if-eqz v0, :cond_2a

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_2a

    .line 247
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    cmp-long p0, v1, v3

    if-ltz p0, :cond_21

    .line 248
    const/16 p0, 0x16

    goto :goto_23

    :cond_21
    const/16 p0, 0x15

    .line 249
    :goto_23
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 250
    return-void

    .line 246
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static oem(I)Z
    .registers 1

    .line 443
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    return p0
.end method

.method public static onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    .line 185
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v0

    .line 186
    :try_start_3
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 187
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-nez p0, :cond_22

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p0, 0x7

    const/4 p1, 0x0

    invoke-static {p0, p2, p1, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit v0

    return-void

    .line 188
    :cond_22
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 189
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 190
    monitor-exit v0

    .line 191
    return-void

    .line 190
    :catchall_36
    move-exception p0

    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_36

    throw p0
.end method

.method public static open(I)Z
    .registers 4

    .line 426
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 427
    const/4 v1, 0x0

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-eqz v2, :cond_49

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v2, :cond_49

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq p0, v2, :cond_1a

    goto :goto_49

    .line 428
    :cond_1a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p0

    .line 429
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launchIntent()Landroid/content/Intent;

    move-result-object v0

    .line 430
    if-nez v0, :cond_2c

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->reason:Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 431
    :cond_2c
    :try_start_2c
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_3d

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0

    if-eqz p0, :cond_40

    :cond_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_40} :catch_42

    :cond_40
    const/4 p0, 0x1

    return p0

    .line 432
    :catch_42
    move-exception p0

    const-string p0, "\u65e0\u6cd5\u6253\u5f00\u5e94\u7528"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 427
    :cond_49
    :goto_49
    return v1
.end method

.method private static reconnect()V
    .registers 5

    .line 352
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    .line 353
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 354
    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_4b

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v1, :cond_4b

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_4b

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_2b

    goto :goto_4b

    .line 355
    :cond_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const-string v2, "\u6b63\u5728\u8fde\u63a5\u5a92\u4f53\u670d\u52a1"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 356
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;

    invoke-direct {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;-><init>()V

    invoke-direct {v2, v3, v0, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 363
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connect()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 364
    return-void

    .line 354
    :cond_4b
    :goto_4b
    return-void
.end method

.method private static refreshDirectory()V
    .registers 1

    .line 139
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 140
    :cond_9
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    .line 141
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 142
    return-void
.end method

.method public static refreshExternalStatus()V
    .registers 1

    .line 389
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    :cond_c
    return-void
.end method

.method public static refreshSelected()V
    .registers 1

    .line 424
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    :cond_f
    return-void
.end method

.method private static registerPackages()V
    .registers 4

    .line 474
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v0, :cond_41

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-eqz v0, :cond_9

    goto :goto_41

    .line 475
    :cond_9
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 476
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 477
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 478
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_36

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->PACKAGES:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_3d

    .line 479
    :cond_36
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->PACKAGES:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 480
    :goto_3d
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    .line 481
    return-void

    .line 474
    :cond_41
    :goto_41
    return-void
.end method

.method private static render()V
    .registers 5

    .line 373
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 374
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_22

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 375
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 376
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 378
    :cond_22
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_45

    if-eqz v0, :cond_45

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 379
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 380
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->external(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 381
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 383
    :cond_45
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V

    .line 384
    return-void
.end method

.method public static renderExternal(Ljava/lang/Object;)Z
    .registers 2

    .line 391
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return p0

    .line 392
    :cond_e
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_19

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->bind(Ljava/lang/Object;)V

    :cond_19
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    const/4 p0, 0x1

    return p0
.end method

.method public static selectExternal(Ljava/lang/Object;II)Z
    .registers 8

    .line 326
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->bind(Ljava/lang/Object;)V

    .line 327
    const/4 p0, 0x1

    const/4 v0, 0x0

    if-nez p2, :cond_14

    .line 328
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_10

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 329
    :cond_10
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return p0

    .line 331
    :cond_14
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 332
    if-eqz v1, :cond_69

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-nez v1, :cond_21

    goto :goto_69

    .line 333
    :cond_21
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq v1, p2, :cond_2c

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 334
    :cond_2c
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v1

    if-eqz v1, :cond_62

    if-eq p1, p2, :cond_62

    .line 336
    :try_start_34
    const-string v1, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 337
    const-string v2, "controlMediaPause"

    new-array v3, p0, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, v2, v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_34 .. :try_end_5c} :catch_5d

    .line 338
    goto :goto_62

    :catch_5d
    move-exception p1

    const-string p1, "\u65e7\u97f3\u6e90\u6682\u505c\u672a\u786e\u8ba4"

    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 340
    :cond_62
    :goto_62
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    return p0

    .line 332
    :cond_69
    :goto_69
    return v0
.end method

.method public static selectedExternalId()I
    .registers 1

    .line 323
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method static snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z
    .registers 8

    .line 198
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 199
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_89

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_89

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-ne p1, v0, :cond_89

    .line 200
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-eqz p1, :cond_89

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p3, :cond_89

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne p1, p4, :cond_89

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eq p1, p5, :cond_33

    goto :goto_89

    .line 201
    :cond_33
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 202
    if-eqz p1, :cond_88

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_42

    goto :goto_88

    .line 204
    :cond_42
    :try_start_42
    const-string p1, "iconList"

    invoke-static {p5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 205
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_82

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "getMediaSource"

    new-array p3, v1, [Ljava/lang/Class;

    new-array p4, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-ne p1, p2, :cond_82

    .line 206
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "getCurrentMode"

    new-array p3, v1, [Ljava/lang/Class;

    new-array p4, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I
    :try_end_7e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_42 .. :try_end_7e} :catch_86
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_7e} :catch_84

    if-ne p1, p0, :cond_82

    const/4 v1, 0x1

    goto :goto_83

    :cond_82
    nop

    .line 205
    :goto_83
    return v1

    .line 207
    :catch_84
    move-exception p0

    goto :goto_87

    :catch_86
    move-exception p0

    :goto_87
    return v1

    .line 202
    :cond_88
    :goto_88
    return v1

    .line 200
    :cond_89
    :goto_89
    return v1
.end method

.method private static startFollower()V
    .registers 3

    .line 166
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-nez v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_30

    .line 167
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->start()V

    .line 169
    :cond_30
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_64

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_64

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_64

    .line 170
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v0

    :try_start_4d
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-eqz v1, :cond_5f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5f
    monitor-exit v0

    goto :goto_64

    :catchall_61
    move-exception v1

    monitor-exit v0
    :try_end_63
    .catchall {:try_start_4d .. :try_end_63} :catchall_61

    throw v1

    .line 172
    :cond_64
    :goto_64
    return-void
.end method

.method private static stopFollower()V
    .registers 2

    .line 174
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 175
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->close()V

    :cond_a
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    .line 176
    return-void
.end method

.method private static unregisterPackages()V
    .registers 2

    .line 483
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-eqz v0, :cond_e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->PACKAGES:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    .line 484
    :cond_e
    return-void
.end method
