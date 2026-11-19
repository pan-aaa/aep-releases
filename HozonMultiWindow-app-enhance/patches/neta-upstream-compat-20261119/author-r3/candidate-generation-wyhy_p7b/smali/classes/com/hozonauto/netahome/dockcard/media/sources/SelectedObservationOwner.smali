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

    .line 80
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
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    .line 39
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    .line 40
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    .line 41
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    .line 47
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 81
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktop:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 82
    const/16 p1, 0x29

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 83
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
    .registers 7

    .line 120
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 121
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 122
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    .line 124
    :try_start_15
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    .line 125
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v3, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 126
    iget-wide v3, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iget-wide v3, p1, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J
    :try_end_39
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_39} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_39} :catch_3a

    goto :goto_3d

    .line 127
    :catch_3a
    move-exception p1

    goto :goto_3d

    :catch_3c
    move-exception p1

    :goto_3d
    nop

    .line 128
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

    .line 129
    return-void
.end method

.method private completeInitialAnchor()Z
    .registers 20

    .line 136
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    const/4 v2, 0x1

    if-nez v0, :cond_8

    return v2

    .line 137
    :cond_8
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_12a

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_16

    move v6, v3

    goto/16 :goto_12b

    .line 138
    :cond_16
    nop

    .line 140
    :try_start_17
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    .line 141
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    .line 142
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v8, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    .line 143
    iget v8, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-wide v9, v7, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v11, v7, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    .line 144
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

    .line 145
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

    .line 148
    :cond_81
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->knownSigner(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_8f

    const/4 v0, 0x5

    move v5, v0

    goto/16 :goto_11a

    .line 149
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

    .line 151
    :cond_a1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 152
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

    .line 160
    :cond_d4
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateAt:J

    sub-long v2, v15, v2

    cmp-long v2, v2, v13

    if-gez v2, :cond_e0

    invoke-direct {v1, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v6

    .line 162
    :cond_e0
    iput v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    .line 163
    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    const/4 v0, 0x1

    const/16 v7, 0x2b

    invoke-direct {v1, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return v0

    .line 152
    :cond_f2
    move-wide v15, v6

    .line 155
    :cond_f3
    :goto_f3
    iput v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    .line 156
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->memberEpoch:J

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    .line 157
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    move-wide v2, v15

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateAt:J

    .line 158
    const/4 v6, 0x0

    const/16 v7, 0x2b

    invoke-direct {v1, v7, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_111
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_111} :catch_11d
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_111} :catch_11b

    return v6

    .line 149
    :cond_112
    :goto_112
    const/16 v5, 0xf

    goto :goto_11a

    .line 147
    :cond_115
    :goto_115
    const/4 v0, 0x4

    move v5, v0

    goto :goto_11a

    .line 144
    :cond_118
    :goto_118
    const/16 v5, 0xf

    .line 165
    :goto_11a
    goto :goto_120

    :catch_11b
    move-exception v0

    goto :goto_11e

    :catch_11d
    move-exception v0

    :goto_11e
    const/16 v5, 0xf

    .line 166
    :goto_120
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    const/16 v7, 0x2b

    invoke-direct {v1, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const/4 v6, 0x0

    return v6

    .line 137
    :cond_12a
    move v6, v3

    :goto_12b
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    return v6
.end method

.method private current()Z
    .registers 6

    .line 88
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 89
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

    .line 268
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

    .line 270
    return-void
.end method

.method private invalidate(IZ)V
    .registers 8

    .line 272
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 273
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-eqz v0, :cond_e

    const/16 v0, 0x2c

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 274
    :cond_e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 275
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

    .line 276
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->resetInitialCandidate()V

    .line 277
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

    .line 278
    :cond_4e
    return-void
.end method

.method private log(II)V
    .registers 16

    .line 518
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 519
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

    .line 520
    :cond_22
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    .line 521
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    iget v12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 520
    move v1, p1

    move v2, p2

    invoke-static/range {v1 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 522
    return-void
.end method

.method private observe(Landroid/media/session/MediaController;)V
    .registers 7

    .line 352
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 353
    if-nez v0, :cond_c

    const/4 v1, 0x0

    goto :goto_11

    :cond_c
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;-><init>(Landroid/media/MediaMetadata;)V

    .line 354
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

    .line 355
    :cond_29
    const/16 v1, 0x2b

    if-nez v0, :cond_32

    const/16 v0, 0x12

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 356
    :cond_32
    if-nez p1, :cond_39

    const/16 p1, 0x13

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 357
    :cond_39
    return-void
.end method

.method private offer(Landroid/media/session/MediaController;)V
    .registers 6

    .line 359
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    .line 360
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v2

    if-nez v2, :cond_c

    return-void

    .line 361
    :cond_c
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    invoke-direct {v2, p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Landroid/media/session/MediaController;)V

    .line 362
    invoke-virtual {p0, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    const/16 v0, 0x19

    const/16 v3, 0x2d

    if-nez p1, :cond_1f

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void

    .line 363
    :cond_1f
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 365
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    invoke-direct {p0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_34

    .line 366
    :cond_31
    invoke-direct {p0, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    .line 367
    :goto_34
    return-void
.end method

.method private permission()Z
    .registers 3

    .line 382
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

    .line 369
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

    .line 395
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

    .line 396
    :cond_13
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v2

    const/4 v4, 0x3

    if-nez v2, :cond_20

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 397
    :cond_20
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_2d

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 398
    :cond_2d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    const-string v6, "media_session"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 399
    :cond_3d
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    const/16 v6, 0xf

    if-nez v2, :cond_49

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 400
    :cond_49
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v2

    .line 401
    if-eqz v2, :cond_213

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0x40

    if-le v7, v8, :cond_5b

    goto/16 :goto_213

    .line 402
    :cond_5b
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 403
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

    .line 404
    if-eqz v8, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v10

    if-eqz v10, :cond_bb

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_80

    goto :goto_bb

    .line 405
    :cond_80
    nop

    .line 406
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

    .line 407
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

    .line 408
    :cond_b7
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 409
    goto :goto_64

    .line 404
    :cond_bb
    :goto_bb
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 410
    :cond_c1
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v5

    :goto_c8
    const/4 v8, 0x0

    if-ltz v2, :cond_fa

    .line 411
    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    .line 412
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

    .line 413
    :cond_f0
    if-nez v8, :cond_f7

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 410
    :cond_f7
    add-int/lit8 v2, v2, -0x1

    goto :goto_c8

    .line 415
    :cond_fa
    nop

    .line 416
    nop

    .line 417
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

    .line 418
    nop

    .line 419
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

    .line 420
    :goto_132
    if-nez v14, :cond_15d

    .line 421
    new-instance v14, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;

    invoke-direct {v14, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;)V

    .line 423
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->captureComplete()Z

    move-result v5

    if-nez v5, :cond_158

    .line 424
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

    .line 427
    :cond_158
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identities:Ljava/util/ArrayList;

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 429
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

    .line 430
    :cond_16f
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18c

    .line 431
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v5

    if-nez v5, :cond_189

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 432
    :cond_189
    add-int/lit8 v8, v8, 0x1

    move-object v10, v12

    .line 434
    :cond_18c
    if-eqz p1, :cond_1b1

    .line 435
    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->valid()Z

    move-result v5

    if-nez v5, :cond_19a

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 436
    :cond_19a
    invoke-virtual {v12}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v5

    .line 437
    if-nez v5, :cond_1a8

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    const/16 v2, 0x13

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 438
    :cond_1a8
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v5

    if-ne v5, v4, :cond_1b1

    add-int/lit8 v7, v7, 0x1

    move-object v11, v12

    .line 440
    :cond_1b1
    const/4 v5, 0x1

    goto/16 :goto_103

    .line 441
    :cond_1b4
    const/16 v2, 0x19

    if-nez v8, :cond_1be

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 442
    :cond_1be
    const/16 v4, 0x18

    const/4 v5, 0x1

    if-eq v8, v5, :cond_1c9

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 443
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

    .line 444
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

    .line 445
    :cond_1f9
    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v1

    if-eqz v1, :cond_20d

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIdentity()I

    move-result v1

    const/4 v5, 0x1

    if-eq v1, v5, :cond_207

    goto :goto_20d

    .line 446
    :cond_207
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 445
    :cond_20d
    :goto_20d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v9, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1

    .line 401
    :cond_213
    :goto_213
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;-><init>(ILandroid/media/session/MediaController;)V

    return-object v1
.end method

.method private recheckPackage()Z
    .registers 21

    .line 231
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    const/4 v9, 0x1

    if-nez v0, :cond_8

    return v9

    .line 232
    :cond_8
    nop

    .line 233
    nop

    .line 235
    const/4 v2, -0x1

    const-wide/16 v13, -0x1

    const/4 v15, 0x0

    :try_start_e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    .line 236
    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I
    :try_end_18
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_18} :catch_ef
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_18} :catch_ed

    .line 237
    :try_start_18
    iget-boolean v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_1a} :catch_e9
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1a} :catch_e7

    if-eqz v4, :cond_40

    .line 238
    :try_start_1c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 239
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

    .line 263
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

    .line 237
    :cond_40
    move-wide v4, v13

    move-wide v6, v4

    .line 241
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

    .line 243
    :cond_68
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    if-eq v3, v0, :cond_70

    const/4 v0, 0x3

    move v10, v0

    goto/16 :goto_dc

    .line 244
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

    .line 245
    :cond_7e
    :try_start_7e
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v2, v6, v10

    if-nez v2, :cond_d3

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v4, v10

    if-gez v2, :cond_8b

    goto :goto_d3

    .line 246
    :cond_8b
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v4, v10

    if-nez v2, :cond_9e

    .line 247
    const/4 v2, 0x2

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    .line 248
    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    move-wide/from16 v10, v16

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 249
    return v9

    .line 251
    :cond_9e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 252
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    cmp-long v2, v13, v4

    const-wide/16 v12, 0x96

    if-eqz v2, :cond_b6

    .line 253
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 254
    const/4 v2, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    invoke-direct {v1, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v15

    .line 256
    :cond_b6
    move v14, v9

    move-wide/from16 v18, v10

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    sub-long v10, v18, v9

    cmp-long v2, v10, v12

    if-gez v2, :cond_c5

    invoke-direct {v1, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return v15

    .line 258
    :cond_c5
    invoke-direct {v1, v0, v15}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 259
    const/4 v2, 0x1

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    .line 260
    iput-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    iput-boolean v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z
    :try_end_d2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7e .. :try_end_d2} :catch_d9
    .catch Ljava/lang/RuntimeException; {:try_start_7e .. :try_end_d2} :catch_d7

    .line 261
    return v14

    .line 245
    :cond_d3
    :goto_d3
    const/4 v0, 0x5

    move v10, v0

    move v2, v8

    goto :goto_dc

    .line 263
    :catch_d7
    move-exception v0

    goto :goto_e3

    :catch_d9
    move-exception v0

    goto :goto_e3

    .line 242
    :cond_db
    :goto_db
    const/4 v10, 0x6

    .line 263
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

    .line 264
    :goto_f9
    const-wide/16 v9, -0x1

    iput-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateUpdated:J

    const-wide/16 v10, 0x0

    iput-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageCandidateAt:J

    .line 265
    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->identityLog(IIJJI)V

    return v15
.end method

.method private releaseSubscriptions()V
    .registers 3

    .line 504
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 505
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

    .line 506
    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    .line 507
    return-void
.end method

.method private releaseTarget()V
    .registers 3

    .line 500
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 501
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

    .line 502
    :cond_10
    :goto_10
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 280
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v0, :cond_f

    goto :goto_36

    .line 281
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 282
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_23

    return-void

    .line 283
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

    .line 284
    return-void

    .line 280
    :cond_36
    :goto_36
    return-void
.end method

.method private resetInitialCandidate()V
    .registers 5

    .line 131
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUid:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateUpdated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateInstalled:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateAt:J

    .line 132
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateSelection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateMembership:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialCandidateObservation:J

    .line 133
    return-void
.end method

.method private selectedIdentity()I
    .registers 7

    .line 384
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

    .line 386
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

    .line 387
    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUpdated:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_50

    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedInstalled:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_38

    goto :goto_50

    .line 388
    :cond_38
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 389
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

    .line 387
    :cond_50
    :goto_50
    return v1

    .line 390
    :catch_51
    move-exception v0

    goto :goto_54

    :catch_53
    move-exception v0

    :goto_54
    return v1

    .line 384
    :cond_55
    :goto_55
    return v1
.end method

.method private subscribe(Landroid/media/session/MediaController;)V
    .registers 6

    .line 346
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 347
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;J)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    .line 348
    :try_start_19
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    const/16 p1, 0x2b

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_26} :catch_28

    .line 349
    nop

    .line 350
    return-void

    .line 349
    :catch_28
    move-exception p1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    throw p1
.end method

.method private watchDesktop()V
    .registers 5

    .line 286
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 287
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

    .line 288
    return-void
.end method


# virtual methods
.method alive()Z
    .registers 2

    .line 86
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

    .line 84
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

    .line 169
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 170
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 171
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    if-nez v0, :cond_94

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->initialAnchorPending:Z

    if-eqz v0, :cond_14

    goto/16 :goto_94

    .line 172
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

    .line 174
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-ne v1, v0, :cond_4f

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_4f

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 175
    :cond_4f
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_8b

    .line 176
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

    .line 177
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

    .line 178
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;
    :try_end_86
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_86} :catch_87

    .line 179
    :cond_86
    goto :goto_8b

    :catch_87
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    .line 181
    :cond_8b
    :goto_8b
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    .line 182
    return-void

    .line 171
    :cond_94
    :goto_94
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void
.end method

.method cardWaiting()V
    .registers 3

    .line 201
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

    .line 509
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 510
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

    .line 511
    return-void
.end method

.method delegateDiagnostic(IIII)V
    .registers 16

    .line 513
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

    .line 515
    return-void
.end method

.method detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V
    .registers 7

    .line 184
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 185
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 186
    :cond_a
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 187
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 188
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 189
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

    .line 191
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5a

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->explicitPublic:Z

    if-eqz v1, :cond_5a

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    .line 192
    :cond_5a
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_8a

    .line 194
    :try_start_5e
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v1

    .line 195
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

    .line 196
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_87} :catch_88

    goto :goto_89

    .line 197
    :catch_88
    move-exception p1

    :cond_89
    :goto_89
    nop

    .line 199
    :cond_8a
    const/16 p1, 0x2d

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 200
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

    .line 92
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 93
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 94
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

    .line 95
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

    .line 96
    :cond_3c
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 7

    .line 224
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 225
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

    .line 226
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

    .line 227
    :cond_32
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packageRecheck:Z

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 228
    return-void

    .line 226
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

    .line 516
    const/16 v0, 0x2a

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    return-void
.end method

.method returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 6

    .line 203
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 204
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->proofKey(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->observation:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_12

    goto :goto_39

    .line 205
    :cond_12
    const/16 p1, 0x34

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 206
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 207
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 208
    const/16 v0, 0x2c

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const/16 v0, 0x2b

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 209
    return-void

    .line 204
    :cond_39
    :goto_39
    return-void
.end method

.method public run()V
    .registers 19

    .line 290
    move-object/from16 v1, p0

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->scheduledAt:J

    .line 291
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    return-void

    .line 292
    :cond_13
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_22

    .line 293
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V

    .line 295
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-eqz v0, :cond_21

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->watchDesktop()V

    .line 296
    :cond_21
    return-void

    .line 298
    :cond_22
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_29

    return-void

    .line 299
    :cond_29
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    const-wide/16 v2, 0x96

    if-eqz v0, :cond_33

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    return-void

    .line 300
    :cond_33
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    .line 302
    const/16 v4, 0xf

    const/4 v5, 0x3

    const/16 v6, 0x2b

    const/4 v7, 0x0

    const-wide/16 v8, 0x7d0

    const/4 v10, 0x0

    :try_start_3f
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->permission()Z

    move-result v11

    if-nez v11, :cond_51

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    invoke-direct {v1, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_4b
    .catch Ljava/lang/SecurityException; {:try_start_3f .. :try_end_4b} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_4b} :catch_1f4
    .catchall {:try_start_3f .. :try_end_4b} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 302
    return-void

    .line 303
    :cond_51
    :try_start_51
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->completeInitialAnchor()Z

    move-result v11
    :try_end_55
    .catch Ljava/lang/SecurityException; {:try_start_51 .. :try_end_55} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_51 .. :try_end_55} :catch_1f4
    .catchall {:try_start_51 .. :try_end_55} :catchall_1f2

    if-nez v11, :cond_5d

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 303
    return-void

    .line 304
    :cond_5d
    :try_start_5d
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->recheckPackage()Z

    move-result v11
    :try_end_61
    .catch Ljava/lang/SecurityException; {:try_start_5d .. :try_end_61} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_5d .. :try_end_61} :catch_1f4
    .catchall {:try_start_5d .. :try_end_61} :catchall_1f2

    if-nez v11, :cond_69

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 304
    return-void

    .line 305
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

    .line 306
    :cond_79
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v11, :cond_86

    invoke-direct {v1, v6, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_80
    .catch Ljava/lang/SecurityException; {:try_start_69 .. :try_end_80} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_80} :catch_1f4
    .catchall {:try_start_69 .. :try_end_80} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 306
    return-void

    .line 307
    :cond_86
    :try_start_86
    iget-boolean v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    if-nez v11, :cond_95

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->main:Landroid/os/Handler;

    invoke-virtual {v11, v12, v7, v13}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->listening:Z

    .line 308
    :cond_95
    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v11

    .line 309
    iget v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    const/16 v13, 0x9

    const/16 v14, 0x19

    const/16 v15, 0x2c

    const-wide/16 v16, 0x1

    if-ne v12, v0, :cond_1c6

    iget-object v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v12, :cond_ad

    goto/16 :goto_1c6

    .line 316
    :cond_ad
    iget-object v11, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    .line 317
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v12, :cond_d2

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d2

    .line 318
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_c6

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    .line 319
    :cond_c6
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V
    :try_end_cc
    .catch Ljava/lang/SecurityException; {:try_start_86 .. :try_end_cc} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_cc} :catch_1f4
    .catchall {:try_start_86 .. :try_end_cc} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 319
    return-void

    .line 321
    :cond_d2
    :try_start_d2
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v4, :cond_ec

    .line 322
    invoke-direct {v1, v15, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v11, v11, v16

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    add-long v11, v11, v16

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->trackEpoch:J

    .line 324
    :cond_ec
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v4, :cond_f2

    move v4, v0

    goto :goto_f3

    :cond_f2
    move v4, v10

    :goto_f3
    invoke-direct {v1, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v4

    .line 325
    iget v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_1b9

    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v11, :cond_101

    goto/16 :goto_1b9

    .line 326
    :cond_101
    iget-object v11, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 327
    if-eqz v11, :cond_1aa

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v12

    if-eq v12, v5, :cond_111

    goto/16 :goto_1aa

    .line 328
    :cond_111
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 329
    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    .line 330
    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v13, :cond_19a

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v13, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_129

    goto/16 :goto_19a

    .line 333
    :cond_129
    iget-wide v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    sub-long/2addr v11, v13

    cmp-long v11, v11, v2

    if-gez v11, :cond_139

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_133
    .catch Ljava/lang/SecurityException; {:try_start_d2 .. :try_end_133} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_d2 .. :try_end_133} :catch_1f4
    .catchall {:try_start_d2 .. :try_end_133} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 333
    return-void

    .line 334
    :cond_139
    :try_start_139
    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    if-nez v2, :cond_13f

    move v2, v0

    goto :goto_140

    :cond_13f
    move v2, v10

    :goto_140
    invoke-direct {v1, v2, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object v2

    .line 335
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-nez v3, :cond_14a

    move-object v3, v7

    goto :goto_150

    :cond_14a
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    .line 336
    :goto_150
    iget v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v11, v0, :cond_186

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    if-eqz v11, :cond_186

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v11}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_186

    if-eqz v3, :cond_186

    .line 337
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    if-ne v3, v5, :cond_186

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v3

    if-nez v3, :cond_173

    goto :goto_186

    .line 340
    :cond_173
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscribe(Landroid/media/session/MediaController;)V

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observe(Landroid/media/session/MediaController;)V

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->controller:Landroid/media/session/MediaController;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->offer(Landroid/media/session/MediaController;)V

    goto/16 :goto_207

    .line 338
    :cond_186
    :goto_186
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v3, v0, :cond_18f

    const/16 v0, 0xa

    goto :goto_191

    :cond_18f
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_191
    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_194
    .catch Ljava/lang/SecurityException; {:try_start_139 .. :try_end_194} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_139 .. :try_end_194} :catch_1f4
    .catchall {:try_start_139 .. :try_end_194} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 338
    return-void

    .line 331
    :cond_19a
    :goto_19a
    :try_start_19a
    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingAt:J

    invoke-direct {v1, v6, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V
    :try_end_1a4
    .catch Ljava/lang/SecurityException; {:try_start_19a .. :try_end_1a4} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_19a .. :try_end_1a4} :catch_1f4
    .catchall {:try_start_19a .. :try_end_1a4} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 331
    return-void

    .line 327
    :cond_1aa
    :goto_1aa
    :try_start_1aa
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-nez v11, :cond_1b0

    const/16 v14, 0x13

    :cond_1b0
    invoke-direct {v1, v6, v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1b3
    .catch Ljava/lang/SecurityException; {:try_start_1aa .. :try_end_1b3} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_1aa .. :try_end_1b3} :catch_1f4
    .catchall {:try_start_1aa .. :try_end_1b3} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 327
    return-void

    .line 325
    :cond_1b9
    :goto_1b9
    :try_start_1b9
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget v0, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1c0
    .catch Ljava/lang/SecurityException; {:try_start_1b9 .. :try_end_1c0} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_1b9 .. :try_end_1c0} :catch_1f4
    .catchall {:try_start_1b9 .. :try_end_1c0} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 325
    return-void

    .line 310
    :cond_1c6
    :goto_1c6
    :try_start_1c6
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 311
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->subscription:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Subscription;

    if-nez v0, :cond_1d0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    if-eqz v0, :cond_1e7

    .line 312
    :cond_1d0
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    if-ne v0, v14, :cond_1d5

    goto :goto_1d7

    :cond_1d5
    iget v13, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    :goto_1d7
    invoke-direct {v1, v15, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->descriptor:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Descriptor;

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long v2, v2, v16

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 314
    :cond_1e7
    iget v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;->reason:I

    invoke-direct {v1, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_1ec
    .catch Ljava/lang/SecurityException; {:try_start_1c6 .. :try_end_1ec} :catch_200
    .catch Ljava/lang/RuntimeException; {:try_start_1c6 .. :try_end_1ec} :catch_1f4
    .catchall {:try_start_1c6 .. :try_end_1ec} :catchall_1f2

    .line 343
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 314
    return-void

    .line 343
    :catchall_1f2
    move-exception v0

    goto :goto_20d

    .line 342
    :catch_1f4
    move-exception v0

    :try_start_1f5
    iput-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    const/16 v2, 0xf

    invoke-direct {v1, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    goto :goto_207

    .line 341
    :catch_200
    move-exception v0

    invoke-direct {v1, v5, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    invoke-direct {v1, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V
    :try_end_207
    .catchall {:try_start_1f5 .. :try_end_207} :catchall_1f2

    .line 343
    :goto_207
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 344
    return-void

    .line 343
    :goto_20d
    iput-boolean v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->running:Z

    invoke-direct {v1, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw v0
.end method

.method seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 3

    .line 381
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

    .line 98
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 99
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 100
    :cond_a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 101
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

    .line 102
    if-ne p2, v6, :cond_61

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    if-eq p2, v6, :cond_61

    .line 103
    const/16 p2, 0x34

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 104
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseSubscriptions()V

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iput v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 106
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 107
    :try_start_4f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_59

    .line 108
    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    goto :goto_61

    :catchall_59
    move-exception p1

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    throw p1

    .line 110
    :cond_61
    :goto_61
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    if-nez p1, :cond_68

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 111
    :cond_68
    return-void

    .line 113
    :cond_69
    const/16 v8, 0xa

    invoke-direct {p0, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->invalidate(IZ)V

    .line 114
    if-eqz p1, :cond_94

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_77

    goto :goto_94

    .line 115
    :cond_77
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->intentStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selection:J

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->origin:I

    .line 116
    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    iput-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    add-long/2addr v8, v1

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    .line 117
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->anchor(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 118
    return-void

    .line 114
    :cond_94
    :goto_94
    return-void
.end method

.method selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 3

    .line 85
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

    .line 219
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 220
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

    .line 221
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

    .line 222
    return-void
.end method

.method uiFailed(Z)V
    .registers 7

    .line 211
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->current()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 212
    :cond_7
    const/16 v0, 0x34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 213
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->releaseTarget()V

    .line 214
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegated:Z

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->observationEpoch:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->pendingToken:Landroid/media/session/MediaSession$Token;

    .line 215
    if-eqz p1, :cond_2a

    const/16 v1, 0x2c

    const/16 v2, 0x9

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    .line 216
    :cond_2a
    if-eqz p1, :cond_2e

    const/16 v0, 0x19

    :cond_2e
    const/16 p1, 0x2b

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->log(II)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->request(J)V

    .line 217
    return-void
.end method

.method valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z
    .registers 9

    .line 374
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 375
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

    .line 376
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    if-eqz p2, :cond_61

    .line 377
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

    .line 378
    :cond_40
    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->explicitPublic:Z

    xor-int/2addr p2, v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->verifiedToken:Landroid/media/session/MediaSession$Token;

    invoke-direct {p0, p2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->read(ZLandroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Scan;

    move-result-object p2

    .line 379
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

    .line 377
    :cond_61
    :goto_61
    return v1
.end method
