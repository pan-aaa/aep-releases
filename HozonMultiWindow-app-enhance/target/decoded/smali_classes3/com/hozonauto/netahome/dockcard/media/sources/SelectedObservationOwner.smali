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

.field private expectedInstalled:J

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

.field private packageCandidateAt:J

.field private packageCandidateUpdated:J

.field private packageRecheck:Z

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

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    .line 31
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    .line 34
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    .line 35
    const/4 v2, -0x1

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 36
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 38
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    .line 44
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 78
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 79
    const/16 p1, 0x29

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 80
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;J)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;II)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method static synthetic access$1508(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 5

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    return-wide v0
.end method

.method static synthetic access$308(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 5

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    return-wide v0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
    .registers 3

    .line 24
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    return-wide v0
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I
    .registers 1

    .line 24
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    return p0
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)I
    .registers 1

    .line 24
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    return p0
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    return p0
.end method

.method private anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 5

    .line 117
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 118
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 120
    :try_start_12
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 121
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 122
    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J
    :try_end_36
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12 .. :try_end_36} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_36} :catch_37

    goto :goto_3a

    .line 123
    :catch_37
    move-exception p1

    goto :goto_3a

    :catch_39
    move-exception p1

    :goto_3a
    nop

    .line 124
    return-void
.end method

.method private current()Z
    .registers 6

    .line 85
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 86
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

.method private identityLog(IIJJI)V
    .registers 27

    .line 225
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v1, :cond_8

    const/4 v1, 0x0

    goto :goto_c

    :cond_8
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_c
    move v3, v1

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    move/from16 v2, p1

    move/from16 v9, p2

    move-wide/from16 v12, p3

    move-wide/from16 v16, p5

    move/from16 v18, p7

    invoke-static/range {v2 .. v18}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->identity(IIJJIIJJJJI)V

    .line 227
    return-void
.end method

.method private invalidate(IZ)V
    .registers 8

    .line 229
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 230
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v0, :cond_e

    const/16 v0, 0x2c

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 231
    :cond_e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 232
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 233
    if-eqz p2, :cond_49

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 234
    :cond_49
    return-void
.end method

.method private log(II)V
    .registers 16

    .line 455
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 456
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

    .line 457
    :cond_22
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 458
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    iget v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 457
    move v1, p1

    move v2, p2

    invoke-static/range {v1 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 459
    return-void
.end method

.method private observe(Landroid/media/session/MediaController;)V
    .registers 7

    .line 302
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 303
    if-nez v0, :cond_c

    const/4 v1, 0x0

    goto :goto_11

    :cond_c
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;-><init>(Landroid/media/MediaMetadata;)V

    .line 304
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

    .line 305
    :cond_29
    const/16 v1, 0x2b

    if-nez v0, :cond_32

    const/16 v0, 0x12

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 306
    :cond_32
    if-nez p1, :cond_39

    const/16 p1, 0x13

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 307
    :cond_39
    return-void
.end method

.method private offer(Landroid/media/session/MediaController;)V
    .registers 6

    .line 309
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    .line 310
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v2

    if-nez v2, :cond_c

    return-void

    .line 311
    :cond_c
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-direct {v2, p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Landroid/media/session/MediaController;)V

    .line 312
    invoke-virtual {p0, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    const/16 v0, 0x19

    const/16 v3, 0x2d

    if-nez p1, :cond_1f

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void

    .line 313
    :cond_1f
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 315
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    invoke-direct {p0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_34

    .line 316
    :cond_31
    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 317
    :goto_34
    return-void
.end method

.method private permission()Z
    .registers 3

    .line 332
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

    .line 319
    if-eqz p1, :cond_40

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, p0, :cond_40

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-eqz v0, :cond_40

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->desktopEpoch:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_40

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->selection:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_40

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-ne v0, v1, :cond_40

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->origin:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-ne v0, v1, :cond_40

    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v0, v1, :cond_40

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_40

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_40

    const/4 p1, 0x1

    goto :goto_41

    :cond_40
    const/4 p1, 0x0

    :goto_41
    return p1
.end method

.method private read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;
    .registers 19

    .line 345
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

    .line 346
    :cond_13
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v2

    const/4 v4, 0x3

    if-nez v2, :cond_20

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 347
    :cond_20
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_2d

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 348
    :cond_2d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v6, "media_session"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 349
    :cond_3d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    const/16 v6, 0xf

    if-nez v2, :cond_49

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 350
    :cond_49
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v2

    .line 351
    if-eqz v2, :cond_1ef

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0x40

    if-le v7, v8, :cond_5b

    goto/16 :goto_1ef

    .line 352
    :cond_5b
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 353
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

    .line 354
    if-eqz v8, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v10

    if-eqz v10, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_80

    goto :goto_bb

    .line 355
    :cond_80
    nop

    .line 356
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

    .line 357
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

    .line 358
    :cond_b7
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 359
    goto :goto_64

    .line 354
    :cond_bb
    :goto_bb
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 360
    :cond_c1
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v5

    :goto_c8
    const/4 v6, 0x0

    if-ltz v2, :cond_fa

    .line 361
    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    .line 362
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

    .line 363
    :cond_f0
    if-nez v6, :cond_f7

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 360
    :cond_f7
    add-int/lit8 v2, v2, -0x1

    goto :goto_c8

    .line 365
    :cond_fa
    nop

    .line 366
    nop

    .line 367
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

    .line 368
    nop

    .line 369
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

    .line 370
    :goto_130
    if-nez v13, :cond_13c

    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    invoke-direct {v13, v0, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;)V

    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 371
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

    .line 372
    :cond_14e
    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_16b

    .line 373
    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v8

    if-nez v8, :cond_168

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 374
    :cond_168
    add-int/lit8 v6, v6, 0x1

    move-object v8, v11

    .line 376
    :cond_16b
    if-eqz p1, :cond_190

    .line 377
    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v12

    if-nez v12, :cond_179

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 378
    :cond_179
    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v12

    .line 379
    if-nez v12, :cond_187

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    const/16 v2, 0x13

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 380
    :cond_187
    invoke-virtual {v12}, Landroid/media/session/PlaybackState;->getState()I

    move-result v12

    if-ne v12, v4, :cond_190

    add-int/lit8 v7, v7, 0x1

    move-object v10, v11

    .line 382
    :cond_190
    goto/16 :goto_103

    .line 383
    :cond_192
    const/16 v2, 0x19

    if-nez v6, :cond_19c

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 384
    :cond_19c
    const/16 v4, 0x18

    if-eq v6, v5, :cond_1a6

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 385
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

    .line 386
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

    .line 387
    :cond_1d6
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v1

    if-eqz v1, :cond_1e9

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v1

    if-eq v1, v5, :cond_1e3

    goto :goto_1e9

    .line 388
    :cond_1e3
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v5, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 387
    :cond_1e9
    :goto_1e9
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 351
    :cond_1ef
    :goto_1ef
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1
.end method

.method private recheckPackage()Z
    .registers 21

    .line 188
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    const/4 v9, 0x1

    if-nez v0, :cond_8

    return v9

    .line 189
    :cond_8
    nop

    .line 190
    nop

    .line 192
    const/4 v2, -0x1

    const-wide/16 v13, -0x1

    const/4 v15, 0x0

    :try_start_e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    .line 193
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I
    :try_end_18
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_18} :catch_ef
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_18} :catch_ed

    .line 194
    :try_start_18
    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_1a} :catch_e9
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1a} :catch_e7

    if-eqz v4, :cond_40

    .line 195
    :try_start_1c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 196
    iget-wide v5, v4, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_2c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c .. :try_end_2c} :catch_3a
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_2c} :catch_38

    :try_start_2c
    iget-wide v7, v4, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    :try_end_2e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2c .. :try_end_2e} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_2e} :catch_31

    move-wide v4, v5

    move-wide v6, v7

    goto :goto_42

    .line 220
    :catch_31
    move-exception v0

    goto :goto_34

    :catch_33
    move-exception v0

    :goto_34
    move v8, v2

    move v2, v3

    goto/16 :goto_f5

    :catch_38
    move-exception v0

    goto :goto_3b

    :catch_3a
    move-exception v0

    :goto_3b
    move v8, v2

    move v2, v3

    move-wide v5, v13

    goto/16 :goto_f5

    .line 194
    :cond_40
    move-wide v4, v13

    move-wide v6, v4

    .line 198
    :goto_42
    :try_start_42
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v8

    if-eqz v8, :cond_db

    iget-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v8, :cond_db

    iget-boolean v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-eqz v8, :cond_db

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->enabled:Z

    if-eqz v0, :cond_db

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ltz v0, :cond_db

    const-wide/16 v16, 0x0

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v0, v10, v16

    if-ltz v0, :cond_db

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v10, v16

    if-gez v0, :cond_68

    goto/16 :goto_db

    .line 200
    :cond_68
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-eq v3, v0, :cond_70

    const/4 v0, 0x3

    move v10, v0

    goto/16 :goto_dc

    .line 201
    :cond_70
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->knownSigner(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v8
    :try_end_78
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_42 .. :try_end_78} :catch_e1
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_78} :catch_df

    const/4 v0, 0x4

    if-eq v8, v9, :cond_7e

    move v10, v0

    move v2, v8

    goto :goto_dc

    .line 202
    :cond_7e
    :try_start_7e
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v2, v6, v10

    if-nez v2, :cond_d3

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v4, v10

    if-gez v2, :cond_8b

    goto :goto_d3

    .line 203
    :cond_8b
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v4, v10

    if-nez v2, :cond_9e

    .line 204
    const/4 v2, 0x2

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    .line 205
    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    move-wide/from16 v10, v16

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 206
    return v9

    .line 208
    :cond_9e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 209
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    cmp-long v2, v13, v4

    const-wide/16 v12, 0x96

    if-eqz v2, :cond_b6

    .line 210
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 211
    const/4 v2, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    invoke-direct {v1, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v15

    .line 213
    :cond_b6
    move v14, v9

    move-wide/from16 v18, v10

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    sub-long v10, v18, v9

    cmp-long v2, v10, v12

    if-gez v2, :cond_c5

    invoke-direct {v1, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v15

    .line 215
    :cond_c5
    invoke-direct {v1, v0, v15}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 216
    const/4 v2, 0x1

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    .line 217
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z
    :try_end_d2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7e .. :try_end_d2} :catch_d9
    .catch Ljava/lang/RuntimeException; {:try_start_7e .. :try_end_d2} :catch_d7

    .line 218
    return v14

    .line 202
    :cond_d3
    :goto_d3
    const/4 v0, 0x5

    move v10, v0

    move v2, v8

    goto :goto_dc

    .line 220
    :catch_d7
    move-exception v0

    goto :goto_e3

    :catch_d9
    move-exception v0

    goto :goto_e3

    .line 199
    :cond_db
    :goto_db
    const/4 v10, 0x6

    .line 220
    :goto_dc
    move v8, v2

    move v2, v10

    goto :goto_f9

    :catch_df
    move-exception v0

    goto :goto_e2

    :catch_e1
    move-exception v0

    :goto_e2
    move v8, v2

    :goto_e3
    move v2, v3

    move-wide v13, v6

    move-wide v5, v4

    goto :goto_f5

    :catch_e7
    move-exception v0

    goto :goto_ea

    :catch_e9
    move-exception v0

    :goto_ea
    move v8, v2

    move v2, v3

    goto :goto_f1

    :catch_ed
    move-exception v0

    goto :goto_f0

    :catch_ef
    move-exception v0

    :goto_f0
    move v8, v2

    :goto_f1
    const-wide/16 v5, -0x1

    const-wide/16 v13, -0x1

    :goto_f5
    move v3, v2

    move-wide v4, v5

    move-wide v6, v13

    const/4 v2, 0x6

    .line 221
    :goto_f9
    const-wide/16 v9, -0x1

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v10, 0x0

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 222
    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    return v15
.end method

.method private releaseSubscriptions()V
    .registers 3

    .line 445
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 446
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

    .line 447
    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 448
    return-void
.end method

.method private releaseTarget()V
    .registers 3

    .line 441
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 442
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

    .line 443
    :cond_10
    :goto_10
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 236
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v0, :cond_f

    goto :goto_36

    .line 237
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 238
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_23

    return-void

    .line 239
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

    .line 240
    return-void

    .line 236
    :cond_36
    :goto_36
    return-void
.end method

.method private selectedIdentity()I
    .registers 7

    .line 334
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    const/4 v1, 0x4

    if-ltz v0, :cond_55

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_55

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_55

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    if-eqz v0, :cond_18

    goto :goto_55

    .line 336
    :cond_18
    :try_start_18
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 337
    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_50

    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_38

    goto :goto_50

    .line 338
    :cond_38
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 339
    if-nez v0, :cond_46

    const/4 v1, 0x1

    goto :goto_4f

    :cond_46
    const-string v2, "\u5e94\u7528\u7b7e\u540d\u4e0e\u5df2\u6838\u5bf9\u7248\u672c\u4e0d\u540c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_4c} :catch_53
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_4c} :catch_51

    if-eqz v0, :cond_4f

    const/4 v1, 0x5

    :cond_4f
    :goto_4f
    return v1

    .line 337
    :cond_50
    :goto_50
    return v1

    .line 340
    :catch_51
    move-exception v0

    goto :goto_54

    :catch_53
    move-exception v0

    :goto_54
    return v1

    .line 334
    :cond_55
    :goto_55
    return v1
.end method

.method private subscribe(Landroid/media/session/MediaController;)V
    .registers 6

    .line 296
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 297
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;J)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 298
    :try_start_19
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    const/16 p1, 0x2b

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_26} :catch_28

    .line 299
    nop

    .line 300
    return-void

    .line 299
    :catch_28
    move-exception p1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    throw p1
.end method

.method private watchDesktop()V
    .registers 5

    .line 242
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 243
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

    .line 244
    return-void
.end method


# virtual methods
.method alive()Z
    .registers 2

    .line 83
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

    .line 81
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

    .line 126
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 127
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 128
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    if-eqz v0, :cond_14

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void

    .line 129
    :cond_14
    const/4 v0, 0x1

    if-eqz p1, :cond_8b

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8b

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->uid:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v1, v2, :cond_8b

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->updated:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8b

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->installed:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8b

    .line 131
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-ne v1, v0, :cond_4f

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_4f

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 132
    :cond_4f
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_8b

    .line 133
    :try_start_53
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-eqz v1, :cond_59

    const/4 v1, 0x0

    goto :goto_5a

    :cond_59
    move v1, v0

    :goto_5a
    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 134
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_86

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v2, v0, :cond_86

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_86

    .line 135
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;
    :try_end_86
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_86} :catch_87

    .line 136
    :cond_86
    goto :goto_8b

    :catch_87
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    .line 138
    :cond_8b
    :goto_8b
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    .line 139
    return-void
.end method

.method cardWaiting()V
    .registers 3

    .line 158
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

    .line 450
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 451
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

    .line 452
    return-void
.end method

.method detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V
    .registers 7

    .line 141
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 142
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 143
    :cond_a
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 144
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 145
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 146
    if-eqz p1, :cond_8a

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8a

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8a

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->uid:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v1, v2, :cond_8a

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->updated:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8a

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->installed:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_8a

    .line 148
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5a

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_5a

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 149
    :cond_5a
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_8a

    .line 151
    :try_start_5e
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 152
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v3, v2, :cond_89

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_89

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_89

    .line 153
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_87} :catch_88

    goto :goto_89

    .line 154
    :catch_88
    move-exception p1

    :cond_89
    :goto_89
    nop

    .line 156
    :cond_8a
    const/16 p1, 0x2d

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 157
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

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 90
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 91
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

    .line 92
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

    .line 93
    :cond_3c
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 7

    .line 181
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 182
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->replaced:Z

    goto :goto_9

    .line 183
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_41

    .line 184
    :cond_32
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 185
    return-void

    .line 183
    :cond_41
    :goto_41
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_48

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    :cond_48
    return-void
.end method

.method rejectedDestroy()V
    .registers 3

    .line 453
    const/16 v0, 0x2a

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 6

    .line 160
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 161
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_12

    goto :goto_39

    .line 162
    :cond_12
    const/16 p1, 0x34

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 163
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 164
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 165
    const/16 v0, 0x2c

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const/16 v0, 0x2b

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 166
    return-void

    .line 161
    :cond_39
    :goto_39
    return-void
.end method

.method public run()V
    .registers 19

    .line 246
    move-object/from16 v1, p0

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    .line 247
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    return-void

    .line 248
    :cond_13
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_1b

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    return-void

    .line 249
    :cond_1b
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_22

    return-void

    .line 250
    :cond_22
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    const-wide/16 v2, 0x96

    if-eqz v0, :cond_2c

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void

    .line 251
    :cond_2c
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    .line 253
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
    .catch Ljava/lang/SecurityException; {:try_start_38 .. :try_end_44} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_44} :catch_1e1
    .catchall {:try_start_38 .. :try_end_44} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 253
    return-void

    .line 254
    :cond_4a
    :try_start_4a
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->recheckPackage()Z

    move-result v11
    :try_end_4e
    .catch Ljava/lang/SecurityException; {:try_start_4a .. :try_end_4e} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_4e} :catch_1e1
    .catchall {:try_start_4a .. :try_end_4e} :catchall_1df

    if-nez v11, :cond_56

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 254
    return-void

    .line 255
    :cond_56
    :try_start_56
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_66

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v12, "media_session"

    invoke-virtual {v11, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaSessionManager;

    iput-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 256
    :cond_66
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_73

    invoke-direct {v1, v6, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_6d
    .catch Ljava/lang/SecurityException; {:try_start_56 .. :try_end_6d} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_6d} :catch_1e1
    .catchall {:try_start_56 .. :try_end_6d} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 256
    return-void

    .line 257
    :cond_73
    :try_start_73
    iget-boolean v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    if-nez v11, :cond_82

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v11, v12, v9, v13}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    .line 258
    :cond_82
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v11

    .line 259
    iget v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/16 v13, 0x9

    const/16 v14, 0x19

    const/16 v15, 0x2c

    const-wide/16 v16, 0x1

    if-ne v12, v0, :cond_1b3

    iget-object v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v12, :cond_9a

    goto/16 :goto_1b3

    .line 266
    :cond_9a
    iget-object v11, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    .line 267
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v12, :cond_bf

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_bf

    .line 268
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_b3

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    .line 269
    :cond_b3
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V
    :try_end_b9
    .catch Ljava/lang/SecurityException; {:try_start_73 .. :try_end_b9} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_73 .. :try_end_b9} :catch_1e1
    .catchall {:try_start_73 .. :try_end_b9} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 269
    return-void

    .line 271
    :cond_bf
    :try_start_bf
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v4, :cond_d9

    .line 272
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

    .line 274
    :cond_d9
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v4, :cond_df

    move v4, v0

    goto :goto_e0

    :cond_df
    move v4, v10

    :goto_e0
    invoke-direct {v1, v4, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v4

    .line 275
    iget v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_1a6

    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v11, :cond_ee

    goto/16 :goto_1a6

    .line 276
    :cond_ee
    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 277
    if-eqz v11, :cond_197

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v12

    if-eq v12, v5, :cond_fe

    goto/16 :goto_197

    .line 278
    :cond_fe
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 279
    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    .line 280
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v13, :cond_187

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v13, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_116

    goto/16 :goto_187

    .line 283
    :cond_116
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    sub-long/2addr v11, v13

    cmp-long v11, v11, v2

    if-gez v11, :cond_126

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_120
    .catch Ljava/lang/SecurityException; {:try_start_bf .. :try_end_120} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_bf .. :try_end_120} :catch_1e1
    .catchall {:try_start_bf .. :try_end_120} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 283
    return-void

    .line 284
    :cond_126
    :try_start_126
    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v2, :cond_12c

    move v2, v0

    goto :goto_12d

    :cond_12c
    move v2, v10

    :goto_12d
    invoke-direct {v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v2

    .line 285
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v3, :cond_137

    move-object v3, v9

    goto :goto_13d

    :cond_137
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    .line 286
    :goto_13d
    iget v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_173

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v11, :cond_173

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_173

    if-eqz v3, :cond_173

    .line 287
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    if-ne v3, v5, :cond_173

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v3

    if-nez v3, :cond_160

    goto :goto_173

    .line 290
    :cond_160
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V

    goto/16 :goto_1f4

    .line 288
    :cond_173
    :goto_173
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v3, v0, :cond_17c

    const/16 v0, 0xa

    goto :goto_17e

    :cond_17c
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_17e
    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_181
    .catch Ljava/lang/SecurityException; {:try_start_126 .. :try_end_181} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_126 .. :try_end_181} :catch_1e1
    .catchall {:try_start_126 .. :try_end_181} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 288
    return-void

    .line 281
    :cond_187
    :goto_187
    :try_start_187
    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    invoke-direct {v1, v6, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_191
    .catch Ljava/lang/SecurityException; {:try_start_187 .. :try_end_191} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_187 .. :try_end_191} :catch_1e1
    .catchall {:try_start_187 .. :try_end_191} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 281
    return-void

    .line 277
    :cond_197
    :goto_197
    :try_start_197
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-nez v11, :cond_19d

    const/16 v14, 0x13

    :cond_19d
    invoke-direct {v1, v6, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1a0
    .catch Ljava/lang/SecurityException; {:try_start_197 .. :try_end_1a0} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_197 .. :try_end_1a0} :catch_1e1
    .catchall {:try_start_197 .. :try_end_1a0} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 277
    return-void

    .line 275
    :cond_1a6
    :goto_1a6
    :try_start_1a6
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v0, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1ad
    .catch Ljava/lang/SecurityException; {:try_start_1a6 .. :try_end_1ad} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_1a6 .. :try_end_1ad} :catch_1e1
    .catchall {:try_start_1a6 .. :try_end_1ad} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 275
    return-void

    .line 260
    :cond_1b3
    :goto_1b3
    :try_start_1b3
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 261
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_1bd

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_1d4

    .line 262
    :cond_1bd
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v0, v14, :cond_1c2

    goto :goto_1c4

    :cond_1c2
    iget v13, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_1c4
    invoke-direct {v1, v15, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v2, v2, v16

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 264
    :cond_1d4
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1d9
    .catch Ljava/lang/SecurityException; {:try_start_1b3 .. :try_end_1d9} :catch_1ed
    .catch Ljava/lang/RuntimeException; {:try_start_1b3 .. :try_end_1d9} :catch_1e1
    .catchall {:try_start_1b3 .. :try_end_1d9} :catchall_1df

    .line 293
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 264
    return-void

    .line 293
    :catchall_1df
    move-exception v0

    goto :goto_1fa

    .line 292
    :catch_1e1
    move-exception v0

    :try_start_1e2
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    const/16 v2, 0xf

    invoke-direct {v1, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_1f4

    .line 291
    :catch_1ed
    move-exception v0

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    invoke-direct {v1, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1f4
    .catchall {:try_start_1e2 .. :try_end_1f4} :catchall_1df

    .line 293
    :goto_1f4
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 294
    return-void

    .line 293
    :goto_1fa
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw v0
.end method

.method seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 3

    .line 331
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

    .line 95
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 96
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 97
    :cond_a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 98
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

    .line 99
    if-ne p2, v6, :cond_61

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-eq p2, v6, :cond_61

    .line 100
    const/16 p2, 0x34

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 101
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iput v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 103
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 104
    :try_start_4f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_59

    .line 105
    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    goto :goto_61

    :catchall_59
    move-exception p1

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw p1

    .line 107
    :cond_61
    :goto_61
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_68

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 108
    :cond_68
    return-void

    .line 110
    :cond_69
    const/16 v8, 0xa

    invoke-direct {p0, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    .line 111
    if-eqz p1, :cond_94

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_77

    goto :goto_94

    .line 112
    :cond_77
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 113
    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 114
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 115
    return-void

    .line 111
    :cond_94
    :goto_94
    return-void
.end method

.method selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 3

    .line 82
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

    .line 176
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 177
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

    .line 178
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

    .line 179
    return-void
.end method

.method uiFailed(Z)V
    .registers 7

    .line 168
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 169
    :cond_7
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 170
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 171
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 172
    if-eqz p1, :cond_2a

    const/16 v1, 0x2c

    const/16 v2, 0x9

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    .line 173
    :cond_2a
    if-eqz p1, :cond_2e

    const/16 v0, 0x19

    :cond_2e
    const/16 p1, 0x2b

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 174
    return-void
.end method

.method valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z
    .registers 9

    .line 324
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 325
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

    .line 326
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    if-eqz p2, :cond_61

    .line 327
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

    .line 328
    :cond_40
    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    xor-int/2addr p2, v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object p2

    .line 329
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

    .line 327
    :cond_61
    :goto_61
    return v1
.end method
