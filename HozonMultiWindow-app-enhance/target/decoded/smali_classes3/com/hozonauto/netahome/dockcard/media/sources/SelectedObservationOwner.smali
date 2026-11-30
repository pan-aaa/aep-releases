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

.field static final EXPLICIT_PUBLIC:I = 0x1

.field static final GLOBAL_FOLLOW:I = 0x0

.field static final NONE:I = 0x0

.field static final RESTORED:I = 0x3

.field static final RESTORED_DISPLAY:I = 0x2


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

.field private initialAnchorPending:Z

.field private initialCandidateAt:J

.field private initialCandidateInstalled:J

.field private initialCandidateMembership:J

.field private initialCandidateObservation:J

.field private initialCandidateSelection:J

.field private initialCandidateUid:I

.field private initialCandidateUpdated:J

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

.field private pendingConnection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private pendingLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private pendingMembership:J

.field private pendingObservation:J

.field private pendingSelection:J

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
    .registers 8

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingMembership:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingObservation:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingSelection:J

    .line 38
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    .line 39
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    .line 40
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->members:Ljava/util/Set;

    .line 43
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    .line 44
    const/4 v2, -0x1

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 45
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 47
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    .line 48
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    .line 49
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    .line 50
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    .line 58
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 95
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 96
    const/16 p1, 0x29

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 97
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

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    return p0
.end method

.method static synthetic access$1500(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;II)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method static synthetic access$1708(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)J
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
    .registers 7

    .line 134
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 135
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 136
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    .line 138
    :try_start_15
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 139
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v3, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 140
    iget-wide v3, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iget-wide v3, p1, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J
    :try_end_39
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_39} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_39} :catch_3a

    goto :goto_3d

    .line 141
    :catch_3a
    move-exception p1

    goto :goto_3d

    :catch_3c
    move-exception p1

    :goto_3d
    nop

    .line 142
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ltz p1, :cond_4e

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long p1, v3, v0

    if-ltz p1, :cond_4e

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long p1, v3, v0

    if-gez p1, :cond_4f

    :cond_4e
    const/4 v2, 0x1

    :cond_4f
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    .line 143
    return-void
.end method

.method private completeInitialAnchor()Z
    .registers 20

    .line 150
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    const/4 v2, 0x1

    if-nez v0, :cond_8

    return v2

    .line 151
    :cond_8
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_12a

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_16

    move v6, v3

    goto/16 :goto_12b

    .line 152
    :cond_16
    nop

    .line 154
    :try_start_17
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    .line 155
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    .line 156
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v8, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    .line 157
    iget v8, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-wide v9, v7, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v11, v7, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    .line 158
    iget-boolean v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-eqz v7, :cond_118

    iget-boolean v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->enabled:Z

    if-eqz v7, :cond_118

    iget-boolean v6, v6, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v6, :cond_118

    if-ltz v8, :cond_118

    const-wide/16 v6, 0x0

    cmp-long v13, v9, v6

    if-ltz v13, :cond_118

    cmp-long v13, v11, v6

    if-gez v13, :cond_5b

    goto/16 :goto_118

    .line 159
    :cond_5b
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    if-ne v0, v8, :cond_115

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ltz v0, :cond_67

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v0, v8, :cond_115

    :cond_67
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v0, v13, v6

    if-ltz v0, :cond_73

    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v0, v13, v9

    if-nez v0, :cond_115

    :cond_73
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v13, v6

    if-ltz v0, :cond_81

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v6, v11

    if-eqz v0, :cond_81

    goto/16 :goto_115

    .line 162
    :cond_81
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->knownSigner(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_8f

    const/4 v0, 0x5

    move v5, v0

    goto/16 :goto_11a

    .line 163
    :cond_8f
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-eqz v0, :cond_112

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v0, :cond_112

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v0

    if-nez v0, :cond_a1

    goto/16 :goto_112

    .line 165
    :cond_a1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 166
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    const-wide/16 v13, 0x96

    if-ne v0, v8, :cond_f2

    move-wide v15, v6

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    cmp-long v0, v5, v9

    if-nez v0, :cond_f3

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    cmp-long v0, v5, v11

    if-nez v0, :cond_f3

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    move-wide/from16 v17, v5

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v0, v17, v4

    if-nez v0, :cond_f3

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    move v6, v3

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    cmp-long v2, v4, v2

    if-nez v2, :cond_f3

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_d4

    goto :goto_f3

    .line 174
    :cond_d4
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateAt:J

    sub-long v2, v15, v2

    cmp-long v2, v2, v13

    if-gez v2, :cond_e0

    invoke-direct {v1, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v6

    .line 176
    :cond_e0
    iput v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 177
    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    const/4 v0, 0x1

    const/16 v7, 0x2b

    invoke-direct {v1, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return v0

    .line 166
    :cond_f2
    move-wide v15, v6

    .line 169
    :cond_f3
    :goto_f3
    iput v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    .line 170
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    .line 171
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    move-wide v2, v15

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateAt:J

    .line 172
    const/4 v6, 0x0

    const/16 v7, 0x2b

    invoke-direct {v1, v7, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_111
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_111} :catch_11d
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_111} :catch_11b

    return v6

    .line 163
    :cond_112
    :goto_112
    const/16 v5, 0xf

    goto :goto_11a

    .line 161
    :cond_115
    :goto_115
    const/4 v0, 0x4

    move v5, v0

    goto :goto_11a

    .line 158
    :cond_118
    :goto_118
    const/16 v5, 0xf

    .line 179
    :goto_11a
    goto :goto_120

    :catch_11b
    move-exception v0

    goto :goto_11e

    :catch_11d
    move-exception v0

    :goto_11e
    const/16 v5, 0xf

    .line 180
    :goto_120
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    const/16 v7, 0x2b

    invoke-direct {v1, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const/4 v6, 0x0

    return v6

    .line 151
    :cond_12a
    move v6, v3

    :goto_12b
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    return v6
.end method

.method private current()Z
    .registers 6

    .line 102
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 103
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

.method static displayState(Landroid/media/session/PlaybackState;)Z
    .registers 3

    .line 30
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_10

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_12

    :cond_10
    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private globalRequired()Z
    .registers 2

    .line 28
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v0, :cond_c

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private identityLog(IIJJI)V
    .registers 27

    .line 282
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

    .line 284
    return-void
.end method

.method private invalidate(IZ)V
    .registers 8

    .line 286
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 287
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v0, :cond_e

    const/16 v0, 0x2c

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 288
    :cond_e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 289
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

    .line 290
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    .line 291
    if-eqz p2, :cond_4e

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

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

    .line 292
    :cond_4e
    return-void
.end method

.method private log(II)V
    .registers 16

    .line 564
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 565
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

    .line 566
    :cond_22
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 567
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    iget v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 566
    move v1, p1

    move v2, p2

    invoke-static/range {v1 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 568
    return-void
.end method

.method private observe(Landroid/media/session/MediaController;)V
    .registers 7

    .line 385
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 386
    if-nez v0, :cond_c

    const/4 v1, 0x0

    goto :goto_11

    :cond_c
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;-><init>(Landroid/media/MediaMetadata;)V

    .line 387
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

    .line 388
    :cond_29
    const/16 v1, 0x2b

    if-nez v0, :cond_32

    const/16 v0, 0x12

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 389
    :cond_32
    if-nez p1, :cond_39

    const/16 p1, 0x13

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 390
    :cond_39
    return-void
.end method

.method private offer(Landroid/media/session/MediaController;)V
    .registers 6

    .line 392
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    .line 393
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v2

    if-nez v2, :cond_c

    return-void

    .line 394
    :cond_c
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-direct {v2, p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Landroid/media/session/MediaController;)V

    .line 395
    invoke-virtual {p0, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    const/16 v0, 0x19

    const/16 v3, 0x2d

    if-nez p1, :cond_1f

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void

    .line 396
    :cond_1f
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 398
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    invoke-direct {p0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_34

    .line 399
    :cond_31
    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 400
    :goto_34
    return-void
.end method

.method private permission()Z
    .registers 3

    .line 428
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

    .line 402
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

    .line 441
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

    .line 442
    :cond_13
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v2

    const/4 v4, 0x3

    if-nez v2, :cond_20

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 443
    :cond_20
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_2d

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 444
    :cond_2d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v6, "media_session"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 445
    :cond_3d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    const/16 v6, 0xf

    if-nez v2, :cond_49

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 446
    :cond_49
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v2

    .line 447
    if-eqz v2, :cond_213

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0x40

    if-le v7, v8, :cond_5b

    goto/16 :goto_213

    .line 448
    :cond_5b
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 449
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

    .line 450
    if-eqz v8, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v10

    if-eqz v10, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_80

    goto :goto_bb

    .line 451
    :cond_80
    nop

    .line 452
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

    .line 453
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

    .line 454
    :cond_b7
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 455
    goto :goto_64

    .line 450
    :cond_bb
    :goto_bb
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 456
    :cond_c1
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v5

    :goto_c8
    const/4 v8, 0x0

    if-ltz v2, :cond_fa

    .line 457
    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    .line 458
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_d7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f0

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/media/session/MediaController;

    iget-object v13, v10, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v12

    invoke-virtual {v13, v12}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d7

    move v8, v5

    .line 459
    :cond_f0
    if-nez v8, :cond_f7

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 456
    :cond_f7
    add-int/lit8 v2, v2, -0x1

    goto :goto_c8

    .line 461
    :cond_fa
    nop

    .line 462
    nop

    .line 463
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v10, v3

    move-object v11, v10

    move v7, v8

    :goto_103
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1b4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/media/session/MediaController;

    .line 464
    nop

    .line 465
    iget-object v13, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_116
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_131

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    iget-object v15, v14, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12f

    goto :goto_132

    :cond_12f
    const/4 v5, 0x1

    goto :goto_116

    :cond_131
    move-object v14, v3

    .line 466
    :goto_132
    if-nez v14, :cond_15d

    .line 467
    new-instance v14, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    invoke-direct {v14, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;)V

    .line 469
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->captureComplete()Z

    move-result v5

    if-nez v5, :cond_158

    .line 470
    if-nez p1, :cond_152

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_150

    goto :goto_152

    :cond_150
    const/4 v5, 0x1

    goto :goto_103

    :cond_152
    :goto_152
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 473
    :cond_158
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 475
    :cond_15d
    iget-object v5, v14, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16f

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 476
    :cond_16f
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18c

    .line 477
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v5

    if-nez v5, :cond_189

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 478
    :cond_189
    add-int/lit8 v8, v8, 0x1

    move-object v10, v12

    .line 480
    :cond_18c
    if-eqz p1, :cond_1b1

    .line 481
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v5

    if-nez v5, :cond_19a

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 482
    :cond_19a
    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v5

    .line 483
    if-nez v5, :cond_1a8

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    const/16 v2, 0x13

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 484
    :cond_1a8
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v5

    if-ne v5, v4, :cond_1b1

    add-int/lit8 v7, v7, 0x1

    move-object v11, v12

    .line 486
    :cond_1b1
    const/4 v5, 0x1

    goto/16 :goto_103

    .line 487
    :cond_1b4
    const/16 v2, 0x19

    if-nez v8, :cond_1be

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 488
    :cond_1be
    const/16 v4, 0x18

    const/4 v5, 0x1

    if-eq v8, v5, :cond_1c9

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 489
    :cond_1c9
    if-eqz p1, :cond_1e3

    if-gt v7, v5, :cond_1dd

    if-ne v7, v5, :cond_1e3

    invoke-virtual {v10}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1e3

    :cond_1dd
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 490
    :cond_1e3
    if-eqz p1, :cond_1f9

    if-nez v7, :cond_1f9

    if-eqz v1, :cond_1f3

    invoke-virtual {v10}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f9

    :cond_1f3
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 491
    :cond_1f9
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v1

    if-eqz v1, :cond_20d

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v1

    const/4 v5, 0x1

    if-eq v1, v5, :cond_207

    goto :goto_20d

    .line 492
    :cond_207
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 491
    :cond_20d
    :goto_20d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 447
    :cond_213
    :goto_213
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1
.end method

.method private recheckPackage()Z
    .registers 21

    .line 245
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    const/4 v9, 0x1

    if-nez v0, :cond_8

    return v9

    .line 246
    :cond_8
    nop

    .line 247
    nop

    .line 249
    const/4 v2, -0x1

    const-wide/16 v13, -0x1

    const/4 v15, 0x0

    :try_start_e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    .line 250
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I
    :try_end_18
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_18} :catch_ef
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_18} :catch_ed

    .line 251
    :try_start_18
    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_1a} :catch_e9
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1a} :catch_e7

    if-eqz v4, :cond_40

    .line 252
    :try_start_1c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 253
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

    .line 277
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

    .line 251
    :cond_40
    move-wide v4, v13

    move-wide v6, v4

    .line 255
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

    .line 257
    :cond_68
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-eq v3, v0, :cond_70

    const/4 v0, 0x3

    move v10, v0

    goto/16 :goto_dc

    .line 258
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

    .line 259
    :cond_7e
    :try_start_7e
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v2, v6, v10

    if-nez v2, :cond_d3

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v4, v10

    if-gez v2, :cond_8b

    goto :goto_d3

    .line 260
    :cond_8b
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v4, v10

    if-nez v2, :cond_9e

    .line 261
    const/4 v2, 0x2

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    .line 262
    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    move-wide/from16 v10, v16

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 263
    return v9

    .line 265
    :cond_9e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 266
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    cmp-long v2, v13, v4

    const-wide/16 v12, 0x96

    if-eqz v2, :cond_b6

    .line 267
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 268
    const/4 v2, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    invoke-direct {v1, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v15

    .line 270
    :cond_b6
    move v14, v9

    move-wide/from16 v18, v10

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    sub-long v10, v18, v9

    cmp-long v2, v10, v12

    if-gez v2, :cond_c5

    invoke-direct {v1, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v15

    .line 272
    :cond_c5
    invoke-direct {v1, v0, v15}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 273
    const/4 v2, 0x1

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    .line 274
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z
    :try_end_d2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7e .. :try_end_d2} :catch_d9
    .catch Ljava/lang/RuntimeException; {:try_start_7e .. :try_end_d2} :catch_d7

    .line 275
    return v14

    .line 259
    :cond_d3
    :goto_d3
    const/4 v0, 0x5

    move v10, v0

    move v2, v8

    goto :goto_dc

    .line 277
    :catch_d7
    move-exception v0

    goto :goto_e3

    :catch_d9
    move-exception v0

    goto :goto_e3

    .line 256
    :cond_db
    :goto_db
    const/4 v10, 0x6

    .line 277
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

    .line 278
    :goto_f9
    const-wide/16 v9, -0x1

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v10, 0x0

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 279
    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    return v15
.end method

.method private releaseSubscriptions()V
    .registers 3

    .line 550
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 551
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

    .line 552
    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 553
    return-void
.end method

.method private releaseTarget()V
    .registers 3

    .line 546
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 547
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

    .line 548
    :cond_10
    :goto_10
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 294
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v0, :cond_f

    goto :goto_36

    .line 295
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 296
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_23

    return-void

    .line 297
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

    .line 298
    return-void

    .line 294
    :cond_36
    :goto_36
    return-void
.end method

.method private resetInitialCandidate()V
    .registers 5

    .line 145
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateAt:J

    .line 146
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    .line 147
    return-void
.end method

.method private restoredDisplay()Z
    .registers 3

    .line 27
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private selectedIdentity()I
    .registers 7

    .line 430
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

    .line 432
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

    .line 433
    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_50

    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_38

    goto :goto_50

    .line 434
    :cond_38
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 435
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

    .line 433
    :cond_50
    :goto_50
    return v1

    .line 436
    :catch_51
    move-exception v0

    goto :goto_54

    :catch_53
    move-exception v0

    :goto_54
    return v1

    .line 430
    :cond_55
    :goto_55
    return v1
.end method

.method private subscribe(Landroid/media/session/MediaController;)V
    .registers 8

    .line 370
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 371
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    invoke-direct {v0, p0, p1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;J)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 374
    const/4 v1, 0x0

    :try_start_1a
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v4}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 375
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->globalRequired()Z

    move-result p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object p1

    .line 376
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_5b

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-object v5, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 377
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result p1

    if-eqz p1, :cond_5b

    .line 380
    :cond_54
    const/16 p1, 0x2b

    invoke-direct {p0, p1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 382
    nop

    .line 383
    return-void

    .line 378
    :cond_5b
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "observation changed during registration"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6d
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_6d} :catch_6d

    .line 382
    :catch_6d
    move-exception p1

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    throw p1
.end method

.method private watchDesktop()V
    .registers 5

    .line 300
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 301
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

    .line 302
    return-void
.end method


# virtual methods
.method alive()Z
    .registers 2

    .line 100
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

    .line 98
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

    .line 183
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 184
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 185
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    if-nez v0, :cond_91

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    if-eqz v0, :cond_14

    goto/16 :goto_91

    .line 186
    :cond_14
    const/4 v0, 0x1

    if-eqz p1, :cond_88

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_88

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_88

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->uid:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-ne v1, v2, :cond_88

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->updated:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_88

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->installed:J

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_88

    .line 188
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-ne v1, v0, :cond_4f

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_4f

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 189
    :cond_4f
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_88

    .line 190
    :try_start_53
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->globalRequired()Z

    move-result v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 191
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_83

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v2, v0, :cond_83

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_83

    .line 192
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;
    :try_end_83
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_83} :catch_84

    .line 193
    :cond_83
    goto :goto_88

    :catch_84
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    .line 195
    :cond_88
    :goto_88
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    .line 196
    return-void

    .line 185
    :cond_91
    :goto_91
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void
.end method

.method cardWaiting()V
    .registers 3

    .line 215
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

    .line 555
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 556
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

    .line 557
    return-void
.end method

.method delegateDiagnostic(IIII)V
    .registers 16

    .line 559
    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    move v0, p1

    move v8, p2

    move v9, p3

    move v10, p4

    invoke-static/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegate(IJJJIIII)V

    .line 561
    return-void
.end method

.method detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V
    .registers 7

    .line 198
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 199
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 200
    :cond_a
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 201
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 202
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 203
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

    .line 205
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5a

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_5a

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 206
    :cond_5a
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_8a

    .line 208
    :try_start_5e
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 209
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

    .line 210
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_87} :catch_88

    goto :goto_89

    .line 211
    :catch_88
    move-exception p1

    :cond_89
    :goto_89
    nop

    .line 213
    :cond_8a
    const/16 p1, 0x2d

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 214
    return-void
.end method

.method diagnosticIntentOrigin()I
    .registers 2

    .line 54
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    return v0
.end method

.method diagnosticObservationEpoch()J
    .registers 3

    .line 53
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    return-wide v0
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

    .line 106
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 107
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 108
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

    .line 109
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

    .line 110
    :cond_3c
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 7

    .line 238
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 239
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

    .line 240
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

    .line 241
    :cond_32
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 242
    return-void

    .line 240
    :cond_41
    :goto_41
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_48

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    :cond_48
    return-void
.end method

.method reconnectProof(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 10

    .line 421
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 422
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    if-ne v0, p2, :cond_4d

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4d

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->membership:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4d

    .line 423
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-wide v0, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4d

    iget-object v0, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget-object v1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    .line 424
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-wide v0, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    iget-wide v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    cmp-long p2, v0, v2

    if-eqz p2, :cond_43

    goto :goto_4d

    .line 425
    :cond_43
    invoke-static {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->access$1102(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 426
    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    return p1

    .line 424
    :cond_4d
    :goto_4d
    const/4 p1, 0x0

    return p1
.end method

.method rejectedDestroy()V
    .registers 3

    .line 562
    const/16 v0, 0x2a

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 6

    .line 217
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 218
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_12

    goto :goto_39

    .line 219
    :cond_12
    const/16 p1, 0x34

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 220
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 221
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 222
    const/16 v0, 0x2c

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const/16 v0, 0x2b

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 223
    return-void

    .line 218
    :cond_39
    :goto_39
    return-void
.end method

.method public run()V
    .registers 19

    .line 304
    move-object/from16 v1, p0

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    .line 305
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    return-void

    .line 306
    :cond_13
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_22

    .line 307
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    .line 309
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_21

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    .line 310
    :cond_21
    return-void

    .line 312
    :cond_22
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_29

    return-void

    .line 313
    :cond_29
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    const-wide/16 v2, 0x96

    if-eqz v0, :cond_33

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void

    .line 314
    :cond_33
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    .line 316
    const/16 v4, 0xf

    const/4 v5, 0x3

    const/16 v6, 0x2b

    const-wide/16 v7, 0x7d0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :try_start_3f
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v11

    if-nez v11, :cond_51

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    invoke-direct {v1, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_4b
    .catch Ljava/lang/SecurityException; {:try_start_3f .. :try_end_4b} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_4b} :catch_2a1
    .catchall {:try_start_3f .. :try_end_4b} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 316
    return-void

    .line 317
    :cond_51
    :try_start_51
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->completeInitialAnchor()Z

    move-result v11
    :try_end_55
    .catch Ljava/lang/SecurityException; {:try_start_51 .. :try_end_55} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_51 .. :try_end_55} :catch_2a1
    .catchall {:try_start_51 .. :try_end_55} :catchall_29f

    if-nez v11, :cond_5d

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 317
    return-void

    .line 318
    :cond_5d
    :try_start_5d
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->recheckPackage()Z

    move-result v11
    :try_end_61
    .catch Ljava/lang/SecurityException; {:try_start_5d .. :try_end_61} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_5d .. :try_end_61} :catch_2a1
    .catchall {:try_start_5d .. :try_end_61} :catchall_29f

    if-nez v11, :cond_69

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 318
    return-void

    .line 319
    :cond_69
    :try_start_69
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_79

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v12, "media_session"

    invoke-virtual {v11, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaSessionManager;

    iput-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 320
    :cond_79
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_86

    invoke-direct {v1, v6, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_80
    .catch Ljava/lang/SecurityException; {:try_start_69 .. :try_end_80} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_80} :catch_2a1
    .catchall {:try_start_69 .. :try_end_80} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 320
    return-void

    .line 321
    :cond_86
    :try_start_86
    iget-boolean v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    if-nez v11, :cond_95

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v11, v12, v9, v13}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    .line 322
    :cond_95
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v11

    .line 323
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result v12

    const/16 v13, 0x19

    if-eqz v12, :cond_b8

    iget-object v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v12, :cond_b8

    iget-object v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result v12

    if-nez v12, :cond_b8

    .line 324
    new-instance v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v11, v13, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    .line 325
    :cond_b8
    iget v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/16 v14, 0x9

    const/16 v15, 0x2c

    const-wide/16 v16, 0x1

    if-ne v12, v0, :cond_271

    iget-object v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v12, :cond_c8

    goto/16 :goto_271

    .line 332
    :cond_c8
    iget-object v11, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    .line 333
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v12, :cond_ed

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ed

    .line 334
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_e1

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    .line 335
    :cond_e1
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V
    :try_end_e7
    .catch Ljava/lang/SecurityException; {:try_start_86 .. :try_end_e7} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_e7} :catch_2a1
    .catchall {:try_start_86 .. :try_end_e7} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 335
    return-void

    .line 337
    :cond_ed
    :try_start_ed
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v4, :cond_107

    .line 338
    invoke-direct {v1, v15, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v11, v11, v16

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    add-long v11, v11, v16

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    .line 340
    :cond_107
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->globalRequired()Z

    move-result v4

    invoke-direct {v1, v4, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v4

    .line 341
    iget v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_262

    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v11, :cond_119

    goto/16 :goto_262

    .line 342
    :cond_119
    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 343
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result v12

    if-eqz v12, :cond_12d

    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result v12

    if-nez v12, :cond_137

    goto/16 :goto_251

    :cond_12d
    if-eqz v11, :cond_251

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v12

    if-eq v12, v5, :cond_137

    goto/16 :goto_251

    .line 344
    :cond_137
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 345
    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    .line 346
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v13

    .line 347
    invoke-static {v13, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v14

    if-nez v14, :cond_153

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;
    :try_end_14d
    .catch Ljava/lang/SecurityException; {:try_start_ed .. :try_end_14d} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_ed .. :try_end_14d} :catch_2a1
    .catchall {:try_start_ed .. :try_end_14d} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 347
    return-void

    .line 348
    :cond_153
    :try_start_153
    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v14, :cond_22b

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v14, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_22b

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v14, v13, :cond_22b

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingMembership:J

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    cmp-long v5, v14, v5

    if-nez v5, :cond_22b

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingObservation:J

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long v5, v5, v14

    if-nez v5, :cond_22b

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingSelection:J

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v5, v5, v14

    if-nez v5, :cond_22b

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingConnection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 350
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v5

    if-nez v5, :cond_185

    goto/16 :goto_22b

    .line 355
    :cond_185
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    sub-long/2addr v11, v5

    cmp-long v5, v11, v2

    if-gez v5, :cond_195

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_18f
    .catch Ljava/lang/SecurityException; {:try_start_153 .. :try_end_18f} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_153 .. :try_end_18f} :catch_2a1
    .catchall {:try_start_153 .. :try_end_18f} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 355
    return-void

    .line 356
    :cond_195
    :try_start_195
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->globalRequired()Z

    move-result v2

    invoke-direct {v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v2

    .line 357
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v3, :cond_1a3

    move-object v3, v9

    goto :goto_1a9

    :cond_1a3
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    .line 358
    :goto_1a9
    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v5, v0, :cond_215

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v5, :cond_215

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_215

    .line 359
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result v4

    if-eqz v4, :cond_1ca

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result v3

    if-nez v3, :cond_1d3

    goto :goto_215

    :cond_1ca
    if-eqz v3, :cond_215

    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_215

    .line 360
    :cond_1d3
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v3

    if-eqz v3, :cond_215

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v4

    if-ne v3, v4, :cond_215

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingMembership:J

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_215

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingObservation:J

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_215

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingSelection:J

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_215

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingConnection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 361
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-nez v3, :cond_202

    goto :goto_215

    .line 364
    :cond_202
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V

    goto/16 :goto_2b9

    .line 362
    :cond_215
    :goto_215
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v3, v0, :cond_21e

    const/16 v0, 0xa

    goto :goto_220

    :cond_21e
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_220
    const/16 v2, 0x2b

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_225
    .catch Ljava/lang/SecurityException; {:try_start_195 .. :try_end_225} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_195 .. :try_end_225} :catch_2a1
    .catchall {:try_start_195 .. :try_end_225} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 362
    return-void

    .line 351
    :cond_22b
    :goto_22b
    :try_start_22b
    iput-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingMembership:J

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingObservation:J

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingSelection:J

    .line 352
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingConnection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 353
    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    const/16 v4, 0x2b

    invoke-direct {v1, v4, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_24b
    .catch Ljava/lang/SecurityException; {:try_start_22b .. :try_end_24b} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_22b .. :try_end_24b} :catch_2a1
    .catchall {:try_start_22b .. :try_end_24b} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 353
    return-void

    .line 343
    :cond_251
    :goto_251
    :try_start_251
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-nez v11, :cond_257

    const/16 v13, 0x13

    :cond_257
    const/16 v2, 0x2b

    invoke-direct {v1, v2, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_25c
    .catch Ljava/lang/SecurityException; {:try_start_251 .. :try_end_25c} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_251 .. :try_end_25c} :catch_2a1
    .catchall {:try_start_251 .. :try_end_25c} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 343
    return-void

    .line 341
    :cond_262
    :goto_262
    :try_start_262
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v0, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/16 v2, 0x2b

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_26b
    .catch Ljava/lang/SecurityException; {:try_start_262 .. :try_end_26b} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_262 .. :try_end_26b} :catch_2a1
    .catchall {:try_start_262 .. :try_end_26b} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 341
    return-void

    .line 326
    :cond_271
    :goto_271
    :try_start_271
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 327
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_27b

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_292

    .line 328
    :cond_27b
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v0, v13, :cond_280

    goto :goto_282

    :cond_280
    iget v14, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_282
    invoke-direct {v1, v15, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v2, v2, v16

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 330
    :cond_292
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/16 v2, 0x2b

    invoke-direct {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_299
    .catch Ljava/lang/SecurityException; {:try_start_271 .. :try_end_299} :catch_2af
    .catch Ljava/lang/RuntimeException; {:try_start_271 .. :try_end_299} :catch_2a1
    .catchall {:try_start_271 .. :try_end_299} :catchall_29f

    .line 367
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 330
    return-void

    .line 367
    :catchall_29f
    move-exception v0

    goto :goto_2bf

    .line 366
    :catch_2a1
    move-exception v0

    :try_start_2a2
    iput-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    const/16 v2, 0xf

    const/16 v4, 0x2b

    invoke-direct {v1, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_2b9

    .line 365
    :catch_2af
    move-exception v0

    const/4 v4, 0x3

    invoke-direct {v1, v4, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    const/16 v2, 0x2b

    invoke-direct {v1, v2, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_2b9
    .catchall {:try_start_2a2 .. :try_end_2b9} :catchall_29f

    .line 367
    :goto_2b9
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 368
    return-void

    .line 367
    :goto_2bf
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw v0
.end method

.method seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 3

    .line 418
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

    .line 112
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 113
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 114
    :cond_a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 115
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

    .line 116
    if-ne p2, v6, :cond_61

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-eq p2, v6, :cond_61

    .line 117
    const/16 p2, 0x34

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 118
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iput v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 120
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 121
    :try_start_4f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_59

    .line 122
    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    goto :goto_61

    :catchall_59
    move-exception p1

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw p1

    .line 124
    :cond_61
    :goto_61
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_68

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 125
    :cond_68
    return-void

    .line 127
    :cond_69
    const/16 v8, 0xa

    invoke-direct {p0, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    .line 128
    if-eqz p1, :cond_94

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_77

    goto :goto_94

    .line 129
    :cond_77
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 130
    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 131
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 132
    return-void

    .line 128
    :cond_94
    :goto_94
    return-void
.end method

.method selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 3

    .line 99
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

    .line 233
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 234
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

    .line 235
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

    .line 236
    return-void
.end method

.method uiFailed(Z)V
    .registers 7

    .line 225
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 226
    :cond_7
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 227
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 228
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 229
    if-eqz p1, :cond_2a

    const/16 v1, 0x2c

    const/16 v2, 0x9

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    .line 230
    :cond_2a
    if-eqz p1, :cond_2e

    const/16 v0, 0x19

    :cond_2e
    const/16 p1, 0x2b

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 231
    return-void
.end method

.method valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z
    .registers 9

    .line 407
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 408
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_94

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_94

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_94

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->membership:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_94

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    .line 409
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_94

    if-eqz p2, :cond_94

    .line 410
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p2

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2, v0}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_94

    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p2

    if-nez p2, :cond_4a

    goto :goto_94

    .line 412
    :cond_4a
    :try_start_4a
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->globalRequired()Z

    move-result p2

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object p2

    .line 413
    iget v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v2, v0, :cond_90

    iget-object v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_90

    iget-object v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_90

    iget v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->scope:I

    .line 414
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->restoredDisplay()Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_75

    move v3, v4

    goto :goto_7c

    :cond_75
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-eqz v3, :cond_7b

    move v3, v0

    goto :goto_7c

    :cond_7b
    move v3, v1

    :goto_7c
    if-ne v2, v3, :cond_90

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->scope:I

    if-ne p1, v4, :cond_8e

    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    .line 415
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result p1
    :try_end_8c
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_8c} :catch_92

    if-eqz p1, :cond_90

    :cond_8e
    move v1, v0

    goto :goto_91

    :cond_90
    nop

    .line 413
    :goto_91
    return v1

    .line 416
    :catch_92
    move-exception p1

    return v1

    .line 410
    :cond_94
    :goto_94
    return v1
.end method
