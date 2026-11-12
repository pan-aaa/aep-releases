.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;
    }
.end annotation


# static fields
.field static final AUTOMATIC:I = 0x2

.field static final EXPLICIT:I = 0x1

.field static final NONE:I = 0x0

.field static final RESTORED:I = 0x3


# instance fields
.field private final changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private delegated:Z

.field private descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

.field private final desktop:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field final desktopEpoch:J

.field private entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field private expectedUid:I

.field private expectedUpdated:J

.field private explicitPublic:Z

.field private final identities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;",
            ">;"
        }
    .end annotation
.end field

.field private intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private memberEpoch:J

.field private final members:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private observationEpoch:J

.field private origin:I

.field private pendingAt:J

.field private pendingToken:Landroid/media/session/MediaSession$Token;

.field private running:Z

.field private scheduledAt:J

.field private selection:J

.field private sessions:Landroid/media/session/MediaSessionManager;

.field private subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

.field private trackEpoch:J

.field private verifiedToken:Landroid/media/session/MediaSession$Token;


# direct methods
.method constructor <init>(Landroid/app/Activity;J)V
    .registers 7

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    .line 30
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    .line 33
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    .line 34
    const/4 v2, -0x1

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 35
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    .line 41
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 75
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 76
    const/16 p1, 0x29

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 77
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;J)V
    .registers 3

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;II)V
    .registers 3

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method static synthetic access$1408(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 5

    .line 23
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 23
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 23
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    return-wide v0
.end method

.method static synthetic access$308(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 5

    .line 23
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 23
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    return-wide v0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 23
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I
    .registers 1

    .line 23
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    return p0
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I
    .registers 1

    .line 23
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    return p0
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    return p0
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    return-object p0
.end method

.method private anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 5

    .line 114
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    .line 116
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 117
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J
    :try_end_28
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_28} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_28} :catch_29

    goto :goto_2c

    .line 118
    :catch_29
    move-exception p1

    goto :goto_2c

    :catch_2b
    move-exception p1

    :goto_2c
    nop

    .line 119
    return-void
.end method

.method private current()Z
    .registers 6

    .line 82
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 83
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v1, :cond_30

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_30

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    return v0
.end method

.method private invalidate(IZ)V
    .registers 7

    .line 181
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 182
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v0, :cond_e

    const/16 v0, 0x2c

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 183
    :cond_e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 184
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    .line 185
    if-eqz p2, :cond_3f

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 186
    :cond_3f
    return-void
.end method

.method private log(II)V
    .registers 16

    .line 403
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 404
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v1, :cond_22

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_20

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v1, :cond_20

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    :cond_20
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 405
    :cond_22
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 406
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    iget v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 405
    move v1, p1

    move v2, p2

    invoke-static/range {v1 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 407
    return-void
.end method

.method private observe(Landroid/media/session/MediaController;)V
    .registers 7

    .line 253
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 254
    if-nez v0, :cond_c

    const/4 v1, 0x0

    goto :goto_11

    :cond_c
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;-><init>(Landroid/media/MediaMetadata;)V

    .line 255
    :goto_11
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    if-nez v2, :cond_18

    if-eqz v1, :cond_29

    goto :goto_20

    :cond_18
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    invoke-virtual {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;->same(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;)Z

    move-result v2

    if-nez v2, :cond_29

    :goto_20
    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    .line 256
    :cond_29
    const/16 v1, 0x2b

    if-nez v0, :cond_32

    const/16 v0, 0x12

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 257
    :cond_32
    if-nez p1, :cond_39

    const/16 p1, 0x13

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 258
    :cond_39
    return-void
.end method

.method private offer(Landroid/media/session/MediaController;)V
    .registers 6

    .line 260
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    .line 261
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v2

    if-nez v2, :cond_c

    return-void

    .line 262
    :cond_c
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-direct {v2, p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Landroid/media/session/MediaController;)V

    .line 263
    invoke-virtual {p0, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    const/16 v0, 0x19

    const/16 v3, 0x2d

    if-nez p1, :cond_1f

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void

    .line 264
    :cond_1f
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 266
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    invoke-direct {p0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_34

    .line 267
    :cond_31
    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 268
    :goto_34
    return-void
.end method

.method private permission()Z
    .registers 3

    .line 283
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 6

    .line 270
    if-eqz p1, :cond_38

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, p0, :cond_38

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->desktopEpoch:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_38

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->selection:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_38

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-ne v0, v1, :cond_38

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->origin:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-ne v0, v1, :cond_38

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v0, v1, :cond_38

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_38

    const/4 p1, 0x1

    goto :goto_39

    :cond_38
    const/4 p1, 0x0

    :goto_39
    return p1
.end method

.method private read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;
    .registers 19

    .line 295
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_13

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    const/16 v2, 0xa

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 296
    :cond_13
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v2

    const/4 v4, 0x3

    if-nez v2, :cond_20

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 297
    :cond_20
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_2d

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 298
    :cond_2d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v6, "media_session"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 299
    :cond_3d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    const/16 v6, 0xf

    if-nez v2, :cond_49

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 300
    :cond_49
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v2

    .line 301
    if-eqz v2, :cond_1ef

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0x40

    if-le v7, v8, :cond_5b

    goto/16 :goto_1ef

    .line 302
    :cond_5b
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 303
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_64
    :goto_64
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x4

    if-eqz v8, :cond_c1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/media/session/MediaController;

    .line 304
    if-eqz v8, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v10

    if-eqz v10, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_80

    goto :goto_bb

    .line 305
    :cond_80
    nop

    .line 306
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_85
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v12

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_85

    goto :goto_a1

    :cond_a0
    move-object v11, v3

    .line 307
    :goto_a1
    if-eqz v11, :cond_b7

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_64

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 308
    :cond_b7
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 309
    goto :goto_64

    .line 304
    :cond_bb
    :goto_bb
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 310
    :cond_c1
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v5

    :goto_c8
    const/4 v6, 0x0

    if-ltz v2, :cond_fa

    .line 311
    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    .line 312
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_d7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaController;

    iget-object v12, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d7

    move v6, v5

    .line 313
    :cond_f0
    if-nez v6, :cond_f7

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 310
    :cond_f7
    add-int/lit8 v2, v2, -0x1

    goto :goto_c8

    .line 315
    :cond_fa
    nop

    .line 316
    nop

    .line 317
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v8, v3

    move-object v10, v8

    move v7, v6

    :goto_103
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_192

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaController;

    .line 318
    nop

    .line 319
    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_116
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_12f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    iget-object v14, v13, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_116

    goto :goto_130

    :cond_12f
    move-object v13, v3

    .line 320
    :goto_130
    if-nez v13, :cond_13c

    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    invoke-direct {v13, v0, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;)V

    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    :cond_13c
    iget-object v12, v13, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14e

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 322
    :cond_14e
    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_16b

    .line 323
    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v8

    if-nez v8, :cond_168

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 324
    :cond_168
    add-int/lit8 v6, v6, 0x1

    move-object v8, v11

    .line 326
    :cond_16b
    if-eqz p1, :cond_190

    .line 327
    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v12

    if-nez v12, :cond_179

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 328
    :cond_179
    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v12

    .line 329
    if-nez v12, :cond_187

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    const/16 v2, 0x13

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 330
    :cond_187
    invoke-virtual {v12}, Landroid/media/session/PlaybackState;->getState()I

    move-result v12

    if-ne v12, v4, :cond_190

    add-int/lit8 v7, v7, 0x1

    move-object v10, v11

    .line 332
    :cond_190
    goto/16 :goto_103

    .line 333
    :cond_192
    const/16 v2, 0x19

    if-nez v6, :cond_19c

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 334
    :cond_19c
    const/16 v4, 0x18

    if-eq v6, v5, :cond_1a6

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 335
    :cond_1a6
    if-eqz p1, :cond_1c0

    if-gt v7, v5, :cond_1ba

    if-ne v7, v5, :cond_1c0

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v6

    invoke-virtual {v10}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1c0

    :cond_1ba
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 336
    :cond_1c0
    if-eqz p1, :cond_1d6

    if-nez v7, :cond_1d6

    if-eqz v1, :cond_1d0

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d6

    :cond_1d0
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 337
    :cond_1d6
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v1

    if-eqz v1, :cond_1e9

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v1

    if-eq v1, v5, :cond_1e3

    goto :goto_1e9

    .line 338
    :cond_1e3
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v5, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 337
    :cond_1e9
    :goto_1e9
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 301
    :cond_1ef
    :goto_1ef
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1
.end method

.method private releaseSubscriptions()V
    .registers 3

    .line 393
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 394
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_1d

    :try_start_14
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    move-exception v0

    .line 395
    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 396
    return-void
.end method

.method private releaseTarget()V
    .registers 3

    .line 389
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 390
    if-eqz v0, :cond_10

    :try_start_7
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->controller:Landroid/media/session/MediaController;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v0}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_e} :catch_f

    goto :goto_10

    :catch_f
    move-exception v0

    .line 391
    :cond_10
    :goto_10
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 188
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v0, :cond_f

    goto :goto_36

    .line 189
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 190
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_23

    return-void

    .line 191
    :cond_23
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    cmp-long v2, v0, v4

    if-nez v2, :cond_2e

    const-wide/16 v0, 0x1

    :cond_2e
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 192
    return-void

    .line 188
    :cond_36
    :goto_36
    return-void
.end method

.method private selectedIdentity()I
    .registers 7

    .line 285
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    const/4 v1, 0x4

    if-ltz v0, :cond_42

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_e

    goto :goto_42

    .line 287
    :cond_e
    :try_start_e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_26

    return v1

    .line 288
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 289
    if-nez v0, :cond_34

    const/4 v1, 0x1

    goto :goto_3d

    :cond_34
    const-string v2, "\u5e94\u7528\u7b7e\u540d\u4e0e\u5df2\u6838\u5bf9\u7248\u672c\u4e0d\u540c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_3a} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_3a} :catch_3e

    if-eqz v0, :cond_3d

    const/4 v1, 0x5

    :cond_3d
    :goto_3d
    return v1

    .line 290
    :catch_3e
    move-exception v0

    goto :goto_41

    :catch_40
    move-exception v0

    :goto_41
    return v1

    .line 285
    :cond_42
    :goto_42
    return v1
.end method

.method private subscribe(Landroid/media/session/MediaController;)V
    .registers 6

    .line 247
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 248
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;J)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 249
    :try_start_19
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    const/16 p1, 0x2b

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_26} :catch_28

    .line 250
    nop

    .line 251
    return-void

    .line 250
    :catch_28
    move-exception p1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    throw p1
.end method

.method private watchDesktop()V
    .registers 5

    .line 194
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 195
    :cond_5
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 196
    return-void
.end method


# virtual methods
.method alive()Z
    .registers 2

    .line 80
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observationOwner()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object v0

    if-ne v0, p0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method belongs(Landroid/app/Activity;)Z
    .registers 3

    .line 78
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V
    .registers 7

    .line 121
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 122
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 123
    :cond_a
    const/4 v0, 0x1

    if-eqz p1, :cond_79

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_79

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->uid:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v1, v2, :cond_79

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->updated:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_79

    .line 125
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-ne v1, v0, :cond_3d

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_3d

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 126
    :cond_3d
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_79

    .line 127
    :try_start_41
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-eqz v1, :cond_47

    const/4 v1, 0x0

    goto :goto_48

    :cond_47
    move v1, v0

    :goto_48
    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 128
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_74

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v2, v0, :cond_74

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_74

    .line 129
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;
    :try_end_74
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_74} :catch_75

    .line 130
    :cond_74
    goto :goto_79

    :catch_75
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    .line 132
    :cond_79
    :goto_79
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    .line 133
    return-void
.end method

.method cardWaiting()V
    .registers 3

    .line 152
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v0, :cond_16

    const/16 v0, 0x2d

    const/16 v1, 0x19

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    :cond_16
    return-void
.end method

.method close()V
    .registers 3

    .line 398
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 399
    :cond_8
    const/16 v0, 0x10

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    const/16 v0, 0x2a

    const/16 v1, 0x9

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 400
    return-void
.end method

.method detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V
    .registers 7

    .line 135
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 136
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 137
    :cond_a
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 138
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 139
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 140
    if-eqz p1, :cond_82

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_82

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_82

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->uid:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v1, v2, :cond_82

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->updated:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_82

    .line 142
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_52

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_52

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 143
    :cond_52
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_82

    .line 145
    :try_start_56
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 146
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v3, v2, :cond_81

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_81

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_81

    .line 147
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V
    :try_end_7f
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_7f} :catch_80

    goto :goto_81

    .line 148
    :catch_80
    move-exception p1

    :cond_81
    :goto_81
    nop

    .line 150
    :cond_82
    const/16 p1, 0x2d

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 151
    return-void
.end method

.method membership(Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 86
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 87
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 88
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->membershipChanged(Ljava/util/Set;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    .line 89
    :cond_26
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3c

    const/16 p1, 0x10

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    .line 90
    :cond_3c
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 5

    .line 175
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 176
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->replaced:Z

    goto :goto_9

    .line 177
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_3f

    .line 178
    :cond_32
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 179
    return-void

    .line 177
    :cond_3f
    :goto_3f
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_46

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    :cond_46
    return-void
.end method

.method rejectedDestroy()V
    .registers 3

    .line 401
    const/16 v0, 0x2a

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 6

    .line 154
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 155
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_12

    goto :goto_39

    .line 156
    :cond_12
    const/16 p1, 0x34

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 157
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 158
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 159
    const/16 v0, 0x2c

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const/16 v0, 0x2b

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 160
    return-void

    .line 155
    :cond_39
    :goto_39
    return-void
.end method

.method public run()V
    .registers 19

    .line 198
    move-object/from16 v1, p0

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    .line 199
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    return-void

    .line 200
    :cond_13
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_1b

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    return-void

    .line 201
    :cond_1b
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_22

    return-void

    .line 202
    :cond_22
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    const-wide/16 v2, 0x96

    if-eqz v0, :cond_2c

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void

    .line 203
    :cond_2c
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    .line 205
    const/16 v4, 0xf

    const/4 v5, 0x3

    const/16 v6, 0x2b

    const-wide/16 v7, 0x7d0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :try_start_38
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v11

    if-nez v11, :cond_4a

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    invoke-direct {v1, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_44
    .catch Ljava/lang/SecurityException; {:try_start_38 .. :try_end_44} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_44} :catch_1d5
    .catchall {:try_start_38 .. :try_end_44} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 205
    return-void

    .line 206
    :cond_4a
    :try_start_4a
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_5a

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v12, "media_session"

    invoke-virtual {v11, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaSessionManager;

    iput-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 207
    :cond_5a
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_67

    invoke-direct {v1, v6, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_61
    .catch Ljava/lang/SecurityException; {:try_start_4a .. :try_end_61} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_61} :catch_1d5
    .catchall {:try_start_4a .. :try_end_61} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 207
    return-void

    .line 208
    :cond_67
    :try_start_67
    iget-boolean v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    if-nez v11, :cond_76

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v11, v12, v9, v13}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    .line 209
    :cond_76
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v11

    .line 210
    iget v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/16 v13, 0x9

    const/16 v14, 0x19

    const/16 v15, 0x2c

    const-wide/16 v16, 0x1

    if-ne v12, v0, :cond_1a7

    iget-object v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v12, :cond_8e

    goto/16 :goto_1a7

    .line 217
    :cond_8e
    iget-object v11, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    .line 218
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v12, :cond_b3

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b3

    .line 219
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_a7

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    .line 220
    :cond_a7
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V
    :try_end_ad
    .catch Ljava/lang/SecurityException; {:try_start_67 .. :try_end_ad} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_67 .. :try_end_ad} :catch_1d5
    .catchall {:try_start_67 .. :try_end_ad} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 220
    return-void

    .line 222
    :cond_b3
    :try_start_b3
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v4, :cond_cd

    .line 223
    invoke-direct {v1, v15, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v11, v11, v16

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    add-long v11, v11, v16

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    .line 225
    :cond_cd
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v4, :cond_d3

    move v4, v0

    goto :goto_d4

    :cond_d3
    move v4, v10

    :goto_d4
    invoke-direct {v1, v4, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v4

    .line 226
    iget v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_19a

    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v11, :cond_e2

    goto/16 :goto_19a

    .line 227
    :cond_e2
    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 228
    if-eqz v11, :cond_18b

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v12

    if-eq v12, v5, :cond_f2

    goto/16 :goto_18b

    .line 229
    :cond_f2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 230
    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    .line 231
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v13, :cond_17b

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v13, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_10a

    goto/16 :goto_17b

    .line 234
    :cond_10a
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    sub-long/2addr v11, v13

    cmp-long v11, v11, v2

    if-gez v11, :cond_11a

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_114
    .catch Ljava/lang/SecurityException; {:try_start_b3 .. :try_end_114} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_b3 .. :try_end_114} :catch_1d5
    .catchall {:try_start_b3 .. :try_end_114} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 234
    return-void

    .line 235
    :cond_11a
    :try_start_11a
    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v2, :cond_120

    move v2, v0

    goto :goto_121

    :cond_120
    move v2, v10

    :goto_121
    invoke-direct {v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v2

    .line 236
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v3, :cond_12b

    move-object v3, v9

    goto :goto_131

    :cond_12b
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    .line 237
    :goto_131
    iget v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_167

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v11, :cond_167

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_167

    if-eqz v3, :cond_167

    .line 238
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    if-ne v3, v5, :cond_167

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v3

    if-nez v3, :cond_154

    goto :goto_167

    .line 241
    :cond_154
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V

    goto/16 :goto_1e8

    .line 239
    :cond_167
    :goto_167
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v3, v0, :cond_170

    const/16 v0, 0xa

    goto :goto_172

    :cond_170
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_172
    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_175
    .catch Ljava/lang/SecurityException; {:try_start_11a .. :try_end_175} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_11a .. :try_end_175} :catch_1d5
    .catchall {:try_start_11a .. :try_end_175} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 239
    return-void

    .line 232
    :cond_17b
    :goto_17b
    :try_start_17b
    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    invoke-direct {v1, v6, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_185
    .catch Ljava/lang/SecurityException; {:try_start_17b .. :try_end_185} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_17b .. :try_end_185} :catch_1d5
    .catchall {:try_start_17b .. :try_end_185} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 232
    return-void

    .line 228
    :cond_18b
    :goto_18b
    :try_start_18b
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-nez v11, :cond_191

    const/16 v14, 0x13

    :cond_191
    invoke-direct {v1, v6, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_194
    .catch Ljava/lang/SecurityException; {:try_start_18b .. :try_end_194} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_18b .. :try_end_194} :catch_1d5
    .catchall {:try_start_18b .. :try_end_194} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 228
    return-void

    .line 226
    :cond_19a
    :goto_19a
    :try_start_19a
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v0, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1a1
    .catch Ljava/lang/SecurityException; {:try_start_19a .. :try_end_1a1} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_19a .. :try_end_1a1} :catch_1d5
    .catchall {:try_start_19a .. :try_end_1a1} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 226
    return-void

    .line 211
    :cond_1a7
    :goto_1a7
    :try_start_1a7
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 212
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_1b1

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_1c8

    .line 213
    :cond_1b1
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v0, v14, :cond_1b6

    goto :goto_1b8

    :cond_1b6
    iget v13, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_1b8
    invoke-direct {v1, v15, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v2, v2, v16

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 215
    :cond_1c8
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1cd
    .catch Ljava/lang/SecurityException; {:try_start_1a7 .. :try_end_1cd} :catch_1e1
    .catch Ljava/lang/RuntimeException; {:try_start_1a7 .. :try_end_1cd} :catch_1d5
    .catchall {:try_start_1a7 .. :try_end_1cd} :catchall_1d3

    .line 244
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 215
    return-void

    .line 244
    :catchall_1d3
    move-exception v0

    goto :goto_1ee

    .line 243
    :catch_1d5
    move-exception v0

    :try_start_1d6
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    const/16 v2, 0xf

    invoke-direct {v1, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_1e8

    .line 242
    :catch_1e1
    move-exception v0

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    invoke-direct {v1, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1e8
    .catchall {:try_start_1d6 .. :try_end_1e8} :catchall_1d3

    .line 244
    :goto_1e8
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 245
    return-void

    .line 244
    :goto_1ee
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw v0
.end method

.method seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 3

    .line 282
    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_6

    :cond_4
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    :goto_6
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    return p1
.end method

.method selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V
    .registers 15

    .line 92
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 93
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 94
    :cond_a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 95
    const-wide/16 v1, 0x1

    const/16 v3, 0x2b

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz p1, :cond_69

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v8, :cond_69

    iget-object v8, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_69

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long v8, v8, v10

    if-nez v8, :cond_69

    .line 96
    if-ne p2, v6, :cond_61

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-eq p2, v6, :cond_61

    .line 97
    const/16 p2, 0x34

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 98
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iput v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 100
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 101
    :try_start_4f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_59

    .line 102
    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    goto :goto_61

    :catchall_59
    move-exception p1

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw p1

    .line 104
    :cond_61
    :goto_61
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_68

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 105
    :cond_68
    return-void

    .line 107
    :cond_69
    const/16 v8, 0xa

    invoke-direct {p0, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    .line 108
    if-eqz p1, :cond_94

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_77

    goto :goto_94

    .line 109
    :cond_77
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 110
    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 111
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 112
    return-void

    .line 108
    :cond_94
    :goto_94
    return-void
.end method

.method selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 3

    .line 79
    if-eqz p1, :cond_16

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method tokenDestroyed(Landroid/media/session/MediaSession$Token;)V
    .registers 6

    .line 170
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 171
    if-eqz p1, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v2, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->replaced:Z

    goto :goto_d

    .line 172
    :cond_25
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    .line 173
    return-void
.end method

.method uiFailed(Z)V
    .registers 7

    .line 162
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 163
    :cond_7
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 164
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 165
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 166
    if-eqz p1, :cond_2a

    const/16 v1, 0x2c

    const/16 v2, 0x9

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    .line 167
    :cond_2a
    if-eqz p1, :cond_2e

    const/16 v0, 0x19

    :cond_2e
    const/16 p1, 0x2b

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 168
    return-void
.end method

.method valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z
    .registers 9

    .line 275
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 276
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_61

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_61

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->membership:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_61

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    .line 277
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    if-eqz p2, :cond_61

    .line 278
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2, v0}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_61

    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p2

    if-nez p2, :cond_40

    goto :goto_61

    .line 279
    :cond_40
    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    xor-int/2addr p2, v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object p2

    .line 280
    iget v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v2, v0, :cond_60

    iget-object v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_60

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_60

    move v1, v0

    :cond_60
    return v1

    .line 278
    :cond_61
    :goto_61
    return v1
.end method
