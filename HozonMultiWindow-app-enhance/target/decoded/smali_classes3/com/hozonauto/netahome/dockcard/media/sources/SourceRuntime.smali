.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field public static final NEXT:I = 0x3

.field private static final OEM_DELIVERY:Ljava/lang/Runnable;

.field private static final OEM_PENDING_MS:J = 0x2710L

.field public static final PAUSE:I = 0x2

.field public static final PLAY:I = 0x1

.field public static final PREVIOUS:I = 0x4

.field public static final SEEK:I = 0x5

.field private static final SOURCE_VIEWS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;",
            ">;"
        }
    .end annotation
.end field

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

.field private static cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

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

.field private static explicitRecoverySelection:J

.field private static explicitRecoveryUid:I

.field private static explicitRecoveryUpdated:J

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

.field private static nextCardEpoch:J

.field private static nextDesktopEpoch:J

.field private static observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field private static volatile oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static oemWaitAt:J

.field private static packages:Landroid/content/BroadcastReceiver;

.field private static pendingInitialization:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field private static receiverRegistered:Z

.field private static seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private static seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static seekView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static state:Landroid/media/session/PlaybackState;

.field private static status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    .line 33
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    .line 252
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    .line 253
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 254
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    .line 261
    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 262
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    .line 263
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 270
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    .line 286
    const-string v0, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 289
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 291
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 16

    .line 733
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 734
    const/4 v1, 0x0

    if-eqz p0, :cond_143

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, v2, :cond_143

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_143

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 735
    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_143

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-nez v0, :cond_23

    goto/16 :goto_143

    .line 736
    :cond_23
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 737
    nop

    .line 739
    const/4 v4, 0x0

    :try_start_27
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_42

    if-eqz v3, :cond_33

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->seedContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_31} :catch_dc
    .catchall {:try_start_27 .. :try_end_31} :catchall_d9

    if-nez v0, :cond_42

    .line 754
    :cond_33
    nop

    .line 755
    nop

    .line 757
    nop

    .line 758
    if-eqz v3, :cond_3b

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_3b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    nop

    .line 739
    return v1

    .line 740
    :cond_42
    :try_start_42
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 741
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v8

    const-string v0, "\u6b63\u5728\u4ea4\u8fd8\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 742
    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;

    invoke-direct {v9, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    iget v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    iget-wide v13, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    invoke-direct/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V
    :try_end_65
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_65} :catch_dc
    .catchall {:try_start_42 .. :try_end_65} :catchall_d9

    .line 743
    :try_start_65
    sput-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 744
    invoke-virtual {v5, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectContinuedObserved(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 745
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_92

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_90

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-ne v3, v0, :cond_92

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    .line 746
    invoke-virtual {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v0
    :try_end_8e
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_8e} :catch_d7
    .catchall {:try_start_65 .. :try_end_8e} :catchall_114

    if-eqz v0, :cond_92

    :cond_90
    move v0, v2

    goto :goto_93

    :cond_92
    move v0, v1

    .line 747
    :goto_93
    if-nez v0, :cond_bd

    .line 754
    nop

    .line 755
    :try_start_96
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_ab

    .line 757
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v5, :cond_9f

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 758
    :cond_9f
    if-eqz v3, :cond_a4

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_a4
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    nop

    .line 747
    return v1

    .line 757
    :catchall_ab
    move-exception v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_b2

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 758
    :cond_b2
    if-eqz v3, :cond_b7

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_b7
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    throw v0

    .line 748
    :cond_bd
    :try_start_bd
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 749
    if-eqz v3, :cond_c5

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->commitContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 750
    :cond_c5
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_cb

    move v0, v2

    goto :goto_cc

    :cond_cb
    move v0, v1

    :goto_cc
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 751
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publishStrictOwner()V
    :try_end_d5
    .catch Ljava/lang/RuntimeException; {:try_start_bd .. :try_end_d5} :catch_d7
    .catchall {:try_start_bd .. :try_end_d5} :catchall_114

    .line 754
    nop

    .line 751
    return v2

    .line 752
    :catch_d7
    move-exception v0

    goto :goto_de

    .line 754
    :catchall_d9
    move-exception v0

    move-object v5, v4

    goto :goto_115

    .line 752
    :catch_dc
    move-exception v0

    move-object v5, v4

    :goto_de
    const/16 v0, 0x2d

    const/16 v2, 0xf

    :try_start_e2
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V
    :try_end_e5
    .catchall {:try_start_e2 .. :try_end_e5} :catchall_114

    .line 754
    nop

    .line 755
    if-eqz v5, :cond_100

    :try_start_e8
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_ec

    goto :goto_100

    .line 757
    :catchall_ec
    move-exception v0

    if-eqz v5, :cond_f5

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_f5

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 758
    :cond_f5
    if-eqz v3, :cond_fa

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_fa
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    throw v0

    .line 757
    :cond_100
    :goto_100
    if-eqz v5, :cond_108

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v5, :cond_108

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 758
    :cond_108
    if-eqz v3, :cond_10d

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_10d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    nop

    .line 752
    return v1

    .line 754
    :catchall_114
    move-exception v0

    .line 755
    :goto_115
    if-eqz v5, :cond_12f

    :try_start_117
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_11a
    .catchall {:try_start_117 .. :try_end_11a} :catchall_11b

    goto :goto_12f

    .line 757
    :catchall_11b
    move-exception v0

    if-eqz v5, :cond_124

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_124

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 758
    :cond_124
    if-eqz v3, :cond_129

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_129
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    throw v0

    .line 757
    :cond_12f
    :goto_12f
    if-eqz v5, :cond_137

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_137

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 758
    :cond_137
    if-eqz v3, :cond_13c

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 759
    :cond_13c
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 760
    nop

    .line 762
    throw v0

    .line 735
    :cond_143
    :goto_143
    return v1
.end method

.method static synthetic access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    return-object v0
.end method

.method static synthetic access$1000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 27
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object p0
.end method

.method static synthetic access$104()J
    .registers 4

    .line 27
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextCardEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextCardEpoch:J

    return-wide v0
.end method

.method static synthetic access$1100()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    return-void
.end method

.method static synthetic access$1200()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 1

    .line 27
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method static synthetic access$1400()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    return-object v0
.end method

.method static synthetic access$1500()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    return-void
.end method

.method static synthetic access$1600()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return-void
.end method

.method static synthetic access$1700(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 1

    .line 27
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method static synthetic access$1800()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1900()Landroid/media/MediaMetadata;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object v0
.end method

.method static synthetic access$1902(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 1

    .line 27
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object p0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->deliverPendingOem()V

    return-void
.end method

.method static synthetic access$2002(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 1

    .line 27
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    return-object p0
.end method

.method static synthetic access$2102(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 27
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return-void
.end method

.method static synthetic access$300()J
    .registers 2

    .line 27
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    return-wide v0
.end method

.method static synthetic access$400()V
    .registers 0

    .line 27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .registers 1

    .line 27
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$602(J)J
    .registers 2

    .line 27
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    return-wide p0
.end method

.method static synthetic access$702(I)I
    .registers 1

    .line 27
    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    return p0
.end method

.method static synthetic access$802(J)J
    .registers 2

    .line 27
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    return-wide p0
.end method

.method static synthetic access$900()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object v0
.end method

.method private static activityOf(Landroid/view/View;)Landroid/app/Activity;
    .registers 5

    .line 83
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 84
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 85
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 86
    const/4 v2, 0x0

    :goto_e
    const/16 v3, 0x8

    if-ge v2, v3, :cond_32

    if-eqz p0, :cond_32

    .line 87
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1d

    return-object v0

    .line 88
    :cond_1d
    instance-of v3, p0, Landroid/app/Activity;

    if-eqz v3, :cond_24

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 89
    :cond_24
    instance-of v3, p0, Landroid/content/ContextWrapper;

    if-nez v3, :cond_29

    return-object v0

    .line 90
    :cond_29
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    .line 86
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 92
    :cond_32
    return-object v0
.end method

.method public static allowOemInfo(Ljava/lang/Object;)Z
    .registers 9

    .line 927
    const/16 v0, 0x19

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/16 v3, 0xb

    const/4 v4, 0x0

    if-nez p0, :cond_14

    invoke-static {v3, v1, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v0, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v4

    .line 928
    :cond_14
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v5

    if-eqz v5, :cond_1f

    const/4 p0, 0x2

    invoke-static {v3, p0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v4

    .line 930
    :cond_1f
    :try_start_1f
    const-string v5, "getSourceType"

    new-array v6, v4, [Ljava/lang/Class;

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {p0, v5, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 931
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v5

    .line 932
    if-eqz v5, :cond_37

    move v6, v4

    goto :goto_38

    :cond_37
    const/4 v6, 0x3

    :goto_38
    invoke-static {v3, v6, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    .line 933
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 934
    if-eqz v5, :cond_53

    if-eqz v6, :cond_53

    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v7, p0, :cond_53

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v6

    if-eqz v6, :cond_53

    .line 936
    const/4 v6, 0x0

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 937
    const/16 v6, 0x17

    invoke-static {v6, p0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 939
    :cond_53
    if-eqz v5, :cond_56

    goto :goto_58

    :cond_56
    const/16 v1, 0xa

    :goto_58
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_5f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1f .. :try_end_5f} :catch_60

    .line 940
    return v5

    .line 942
    :catch_60
    move-exception p0

    const/4 p0, 0x4

    invoke-static {v3, p0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v4
.end method

.method public static allowOemMetadata(I)Z
    .registers 2

    .line 918
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 919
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

    .line 918
    :goto_1f
    return p0
.end method

.method public static allowOemSource(I)Z
    .registers 3

    .line 922
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 923
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result p0

    if-eqz p0, :cond_20

    if-eqz v1, :cond_1e

    .line 924
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_20

    :cond_1e
    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    .line 923
    :goto_21
    return p0
.end method

.method private static attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 3

    .line 346
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 348
    :cond_8
    const/16 v0, 0x33

    :try_start_a
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 349
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    .line 350
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 351
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_40

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 352
    :cond_40
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_49

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    :cond_49
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V
    :try_end_4c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a .. :try_end_4c} :catch_4e

    .line 353
    nop

    .line 354
    return-void

    .line 353
    :catch_4e
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static beforeSelect(I)V
    .registers 10

    .line 379
    const-string v0, "\u8bf7\u9009\u62e9\u97f3\u6e90"

    const-string v1, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    return-void

    :cond_10
    const/16 v2, 0x33

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-eqz v3, :cond_29

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->manualSelection()V

    .line 380
    :cond_29
    const/4 v3, 0x0

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 381
    if-nez v2, :cond_3f

    if-nez p0, :cond_37

    goto :goto_3f

    :cond_37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown source handle"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 382
    :cond_3f
    :goto_3f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 383
    if-eqz p0, :cond_5f

    if-eqz v4, :cond_5f

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v5

    if-eqz v5, :cond_5f

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v5, :cond_5f

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v6, 0x2

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJ)Z

    .line 384
    :cond_5f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 385
    :try_start_65
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const/4 v6, 0x1

    if-eqz v5, :cond_75

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v5, v2, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V
    :try_end_75
    .catchall {:try_start_65 .. :try_end_75} :catchall_d8

    .line 386
    :cond_75
    if-nez v2, :cond_78

    goto :goto_79

    :cond_78
    move-object v0, v1

    :goto_79
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 387
    const/16 v0, 0x12

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v6, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 388
    if-eqz v2, :cond_96

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_96

    const/16 v0, 0x18

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 389
    :cond_96
    if-eqz v2, :cond_a7

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_a7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_a7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 390
    :cond_a7
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 391
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b5

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;I)V

    .line 392
    :cond_b5
    if-nez v2, :cond_b8

    return-void

    .line 395
    :cond_b8
    :try_start_b8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 396
    const-string v1, "removeMediaInfo"

    new-array v2, v6, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_cf
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_b8 .. :try_end_cf} :catch_d1

    .line 397
    nop

    .line 398
    return-void

    .line 397
    :catch_d1
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 386
    :catchall_d8
    move-exception p0

    if-nez v2, :cond_dc

    goto :goto_dd

    :cond_dc
    move-object v0, v1

    :goto_dd
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    throw p0
.end method

.method private static beginSeek()V
    .registers 1

    .line 878
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-void
.end method

.method public static beginSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 2

    .line 865
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 866
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_24

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-nez p0, :cond_14

    goto :goto_24

    .line 867
    :cond_14
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginSeek()V

    const/4 p0, 0x1

    return p0

    .line 866
    :cond_24
    :goto_24
    const/4 p0, 0x0

    return p0
.end method

.method static beginStrictAppRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)J
    .registers 3

    .line 789
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 790
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_1b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J

    move-result-wide v0

    goto :goto_25

    .line 791
    :cond_1b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->beginRejected(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J

    move-result-wide v0

    .line 790
    :goto_25
    return-wide v0
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 4

    .line 320
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 321
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const/16 p0, 0x2d

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return-void

    .line 322
    :cond_11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 323
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_2d

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_2d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    return-void

    .line 324
    :cond_2d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 325
    const/16 v2, 0x33

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 326
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 327
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 342
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    .line 343
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_60

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 344
    :cond_60
    return-void
.end method

.method static browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V
    .registers 5

    .line 765
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_24

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_24

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_24

    .line 766
    :cond_f
    if-eqz p1, :cond_1e

    .line 767
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observationRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 768
    if-eqz p3, :cond_23

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    goto :goto_23

    .line 769
    :cond_1e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->uiFailed(Z)V

    .line 770
    :cond_23
    :goto_23
    return-void

    .line 765
    :cond_24
    :goto_24
    return-void
.end method

.method private static cancelSeek()V
    .registers 3

    .line 881
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 882
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 883
    if-eqz v0, :cond_24

    :try_start_12
    const-string v1, "isDragSeekBar"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_1c} :catch_1d

    goto :goto_24

    .line 884
    :catch_1d
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_24
    :goto_24
    nop

    .line 885
    return-void
.end method

.method static capabilitySummary(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 2

    .line 826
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

.method public static captureCardLease()Ljava/lang/Object;
    .registers 2

    .line 163
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return-object v0
.end method

.method public static captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 160
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 161
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_17

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p0

    if-eqz p0, :cond_17

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    return-object p0
.end method

.method public static captureObserverLease(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 145
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return-object p0
.end method

.method public static capturePendingLease(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 148
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_18

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return-object p0
.end method

.method static cardEpoch()J
    .registers 2

    .line 57
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    goto :goto_b

    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->epoch:J

    :goto_b
    return-wide v0
.end method

.method static cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z
    .registers 7

    .line 95
    const/4 v0, 0x0

    if-eqz p0, :cond_46

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p0, v1, :cond_46

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v1, :cond_46

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v1

    if-eqz v1, :cond_46

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->desktopEpoch:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_46

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 96
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_26

    goto :goto_46

    .line 97
    :cond_26
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 98
    if-eqz p0, :cond_45

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->activityOf(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_45

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_45

    :cond_44
    const/4 v0, 0x1

    :cond_45
    return v0

    .line 96
    :cond_46
    :goto_46
    return v0
.end method

.method private static clear(Ljava/lang/String;)V
    .registers 2

    .line 806
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 807
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_10

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 808
    :cond_10
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 809
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 810
    return-void
.end method

.method private static closeBrowser()V
    .registers 1

    .line 804
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    :cond_c
    return-void
.end method

.method static commitStrictAppRoute(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V
    .registers 22

    .line 795
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 796
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p2, :cond_3a

    if-eqz p2, :cond_3a

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_3a

    .line 799
    :cond_10
    invoke-static/range {p4 .. p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 800
    const/4 v0, 0x5

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 802
    :cond_21
    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v11

    move-wide v0, p0

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-wide/from16 v8, p8

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->commit(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;)V

    .line 803
    return-void

    .line 797
    :cond_3a
    :goto_3a
    const/4 v0, 0x4

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method public static constructionReady(Ljava/lang/Object;)Z
    .registers 1

    .line 134
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-eqz p0, :cond_14

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static continuity(II)V
    .registers 14

    .line 248
    nop

    .line 249
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    .line 250
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_c

    const-wide/16 v0, 0x0

    goto :goto_10

    :cond_c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    :goto_10
    move-wide v3, v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v5

    .line 248
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move v0, p0

    move v1, p1

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 251
    return-void
.end method

.method public static control(III)V
    .registers 5

    .line 908
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 909
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;

    invoke-direct {v1, v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;III)V

    .line 913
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

    .line 914
    :goto_1c
    return-void
.end method

.method static currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 56
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object v0
.end method

.method private static deliverPendingOem()V
    .registers 10

    .line 485
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 487
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v1

    :try_start_6
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_114

    .line 488
    if-nez v2, :cond_c

    return-void

    .line 489
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x2710

    sub-long/2addr v3, v0

    .line 491
    iget-wide v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long v0, v0, v5

    const/4 v1, 0x1

    const/4 v5, 0x0

    if-nez v0, :cond_22

    move v0, v1

    goto :goto_23

    :cond_22
    move v0, v5

    .line 492
    :goto_23
    const-wide/16 v6, 0x0

    cmp-long v6, v3, v6

    const/4 v7, 0x3

    if-gtz v6, :cond_2c

    move v0, v1

    goto :goto_45

    :cond_2c
    if-nez v0, :cond_30

    const/4 v0, 0x2

    goto :goto_45

    :cond_30
    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->hadRoot:Z

    if-eqz v0, :cond_44

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    if-eq v0, v6, :cond_44

    move v0, v7

    goto :goto_45

    :cond_44
    move v0, v5

    .line 493
    :goto_45
    const/4 v6, 0x0

    if-eqz v0, :cond_60

    .line 494
    const-class v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v8

    :try_start_4b
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v1, v2, :cond_51

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    :cond_51
    monitor-exit v8
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_5d

    .line 495
    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 496
    const/16 v0, 0xf

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 494
    :catchall_5d
    move-exception v0

    :try_start_5e
    monitor-exit v8
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5d

    throw v0

    .line 498
    :cond_60
    move-wide v8, v3

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 499
    if-eqz v4, :cond_ef

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-nez v0, :cond_6d

    goto/16 :goto_ef

    .line 507
    :cond_6d
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 508
    :try_start_70
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v8, 0x5

    if-eq v0, v2, :cond_7a

    invoke-static {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    monitor-exit v3

    return-void

    .line 509
    :cond_7a
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 510
    monitor-exit v3
    :try_end_7d
    .catchall {:try_start_70 .. :try_end_7d} :catchall_ec

    .line 511
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 512
    const/4 v3, 0x7

    if-nez v0, :cond_8f

    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 513
    :cond_8f
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    .line 514
    if-nez v0, :cond_a0

    const/16 v0, 0x8

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 515
    :cond_a0
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_ac

    const/16 v0, 0x9

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 516
    :cond_ac
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v3

    invoke-virtual {v4, v0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_be

    const/16 v0, 0xa

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 517
    :cond_be
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOem(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;I)Z

    move-result v0

    if-nez v0, :cond_ca

    invoke-static {v2, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 518
    :cond_ca
    invoke-static {v2, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 519
    const/16 v0, 0xd

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 520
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

    .line 521
    return-void

    .line 510
    :catchall_ec
    move-exception v0

    :try_start_ed
    monitor-exit v3
    :try_end_ee
    .catchall {:try_start_ed .. :try_end_ee} :catchall_ec

    throw v0

    .line 500
    :cond_ef
    :goto_ef
    const/4 v0, 0x4

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 501
    const/16 v0, 0x14

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 502
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 503
    :try_start_fd
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v2, :cond_10f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 504
    :cond_10f
    monitor-exit v3

    .line 505
    return-void

    .line 504
    :catchall_111
    move-exception v0

    monitor-exit v3
    :try_end_113
    .catchall {:try_start_fd .. :try_end_113} :catchall_111

    throw v0

    .line 487
    :catchall_114
    move-exception v0

    :try_start_115
    monitor-exit v1
    :try_end_116
    .catchall {:try_start_115 .. :try_end_116} :catchall_114

    throw v0
.end method

.method public static desktopCreated(Landroid/app/Activity;)V
    .registers 6

    .line 60
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 61
    if-eqz p0, :cond_70

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_70

    .line 62
    :cond_12
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    :cond_1f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 63
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 64
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v3, -0x1

    sput v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 65
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v2, 0x3

    const/16 v3, 0xb

    invoke-static {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 66
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 67
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextDesktopEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextDesktopEpoch:J

    invoke-direct {v0, p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;-><init>(Landroid/app/Activity;J)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->registerPackages()V
    :try_end_6f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6f} :catch_71

    goto :goto_72

    .line 61
    :cond_70
    :goto_70
    return-void

    .line 69
    :catch_71
    move-exception p0

    :goto_72
    nop

    .line 70
    return-void
.end method

.method public static desktopDestroyed(Landroid/app/Activity;)V
    .registers 4

    .line 73
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 74
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_8

    return-void

    .line 75
    :cond_8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result p0

    if-nez p0, :cond_16

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->rejectedDestroy()V

    return-void

    .line 76
    :cond_16
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 77
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 78
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v1, 0x3

    const/16 v2, 0xb

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 79
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 p0, -0x1

    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_57} :catch_58

    goto :goto_59

    .line 80
    :catch_58
    move-exception p0

    :goto_59
    nop

    .line 81
    return-void
.end method

.method static desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 2

    .line 241
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eq v0, p0, :cond_5

    return-void

    .line 242
    :cond_5
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 243
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 244
    return-void
.end method

.method static directoryChanged(Ljava/lang/Object;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 356
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 357
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return-void

    .line 358
    :cond_a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_13

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->membership(Ljava/util/Set;)V

    .line 359
    :cond_13
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 360
    if-nez p2, :cond_2a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-nez p0, :cond_29

    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreSelection(I)V

    :cond_29
    return-void

    .line 361
    :cond_2a
    if-nez p0, :cond_32

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_3c

    :cond_32
    if-eqz p0, :cond_41

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-interface {p3, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_41

    :cond_3c
    iget p0, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreSelection(I)V

    .line 362
    :cond_41
    return-void
.end method

.method static directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 173
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_10

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public static dispatchOemInfo(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    .line 468
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static dragging()Z
    .registers 1

    .line 879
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

.method static explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 3

    .line 776
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 777
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eq v0, p0, :cond_8

    return-void

    .line 778
    :cond_8
    const/16 p0, 0x33

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 779
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 780
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 781
    const-string v0, "\u7b49\u5f85\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    if-eqz p0, :cond_2a

    :try_start_1e
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_2a

    .line 782
    :catchall_22
    move-exception p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    throw p0

    :cond_2a
    :goto_2a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 783
    return-void
.end method

.method private static finishSeek(Landroid/widget/SeekBar;)Z
    .registers 6

    .line 887
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 888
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

    .line 889
    :goto_1b
    if-eqz v2, :cond_4f

    .line 890
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 891
    if-eqz v3, :cond_36

    :try_start_25
    const-string v4, "isDragSeekBar"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v3, v4, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25 .. :try_end_2e} :catch_2f

    goto :goto_36

    .line 892
    :catch_2f
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_36
    :goto_36
    nop

    .line 893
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

    .line 895
    :cond_4f
    return v2
.end method

.method public static finishSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 5

    .line 870
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 871
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_47

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_47

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_47

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 872
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_21

    goto :goto_47

    .line 873
    :cond_21
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_43

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_43

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_36

    goto :goto_43

    .line 876
    :cond_36
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->finishSeek(Landroid/widget/SeekBar;)Z

    move-result p0

    return p0

    .line 874
    :cond_43
    :goto_43
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return v2

    .line 872
    :cond_47
    :goto_47
    return v2
.end method

.method static followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 2

    .line 415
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

    .line 681
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 682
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

    .line 683
    :cond_1d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v2, 0x1

    if-ne p0, p1, :cond_27

    return v2

    .line 684
    :cond_27
    :try_start_27
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    :try_end_2a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_27 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    return v2

    .line 685
    :catch_2b
    move-exception p0

    goto :goto_2e

    :catch_2d
    move-exception p0

    .line 686
    :goto_2e
    const/16 p0, 0x12

    invoke-static {p0, p1, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v1

    .line 682
    :cond_34
    :goto_34
    return v1
.end method

.method static followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z
    .registers 13

    .line 581
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 582
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 583
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    .line 584
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    const/4 v8, 0x0

    if-nez v0, :cond_1c

    const/4 v7, 0x1

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 585
    :cond_1c
    move-object v3, p1

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_28

    const/4 v7, 0x2

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 586
    :cond_28
    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result p1

    if-nez p1, :cond_33

    const/4 v7, 0x3

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 587
    :cond_33
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v0, 0x1

    if-eqz p1, :cond_59

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p1, :cond_59

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-eqz p1, :cond_59

    const/4 v7, 0x4

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v0

    .line 589
    :cond_59
    sget-boolean p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-nez p1, :cond_7c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v7, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne p1, v7, :cond_7c

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p1, :cond_7c

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-eqz p1, :cond_7c

    const/4 v7, 0x5

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v0

    .line 592
    :cond_7c
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_92

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-eqz p1, :cond_92

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    const/4 v7, 0x6

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 593
    :cond_92
    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    .line 595
    :try_start_96
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 596
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 597
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    .line 598
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;

    invoke-direct {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;-><init>()V

    invoke-direct {v0, v7, v3, p1, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 604
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 605
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p1

    if-nez p1, :cond_d0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_d0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 606
    :cond_d0
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p1

    xor-int/lit8 p2, p1, 0x1

    if-nez p1, :cond_dd

    const/16 p1, 0x8

    goto :goto_de

    :cond_dd
    const/4 p1, 0x7

    :goto_de
    move v7, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V
    :try_end_e2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_96 .. :try_end_e2} :catch_e5
    .catch Ljava/lang/RuntimeException; {:try_start_96 .. :try_end_e2} :catch_e3

    return p2

    .line 607
    :catch_e3
    move-exception v0

    goto :goto_e6

    :catch_e5
    move-exception v0

    .line 608
    :goto_e6
    const/16 v7, 0x9

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    .line 609
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const/16 p0, 0x12

    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0, p1, v8, v8, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v8
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 545
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 546
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 547
    const-string v1, "iconList"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 548
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x80

    if-gt v2, v3, :cond_10c

    .line 549
    nop

    .line 550
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_43

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_20

    new-array v6, v5, [Ljava/lang/Class;

    new-array v7, v5, [Ljava/lang/Object;

    const-string v8, "getMediaSource"

    invoke-static {v3, v8, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne v6, v7, :cond_20

    goto :goto_44

    :cond_43
    move-object v3, v4

    .line 551
    :goto_44
    if-eqz v3, :cond_104

    .line 552
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 553
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 554
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    .line 555
    const-wide/16 v6, -0x1

    sput-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    .line 556
    const/4 v4, -0x1

    sput v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 557
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v4, 0x1

    sput-boolean v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    .line 558
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v6, :cond_7f

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    const/4 v7, 0x2

    invoke-virtual {v6, p0, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 559
    :cond_7f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V

    .line 560
    invoke-static {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 561
    const-string v2, "\u7b49\u5f85\u65b0\u97f3\u6e90\u7684\u5b9e\u9645\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 563
    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1, v5, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 564
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 565
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_100

    .line 566
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 567
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mCurrentMode"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 568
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

    .line 569
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 571
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 572
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v5

    const-string v3, "updateEmptyView"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 573
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 575
    const/16 v0, 0x15

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, p0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 577
    :cond_100
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 578
    return-void

    .line 551
    :cond_104
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Source no longer joined"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 548
    :cond_10c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Source list bound"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static followTokenValid(Landroid/media/session/MediaController;)Z
    .registers 3

    .line 523
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 524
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

    .line 534
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_41

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-eqz p0, :cond_41

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    if-nez p0, :cond_f

    goto :goto_41

    .line 535
    :cond_f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_18

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->returnObservationBeforeRetirement()V

    .line 536
    :cond_18
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 537
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 538
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 539
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u7b49\u5f85\u660e\u786e\u64ad\u653e\u4f1a\u8bdd"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 540
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 541
    return-void

    .line 534
    :cond_41
    :goto_41
    return-void
.end method

.method static followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z
    .registers 2

    .line 412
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

.method private static grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 6

    .line 613
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v2, -0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 614
    if-eqz p0, :cond_45

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_45

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-nez v0, :cond_16

    goto :goto_45

    .line 616
    :cond_16
    :try_start_16
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    .line 617
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-wide v1, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 618
    if-ltz v0, :cond_43

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_43

    .line 619
    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 620
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J
    :try_end_41
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_41} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_41} :catch_42

    goto :goto_43

    .line 622
    :catch_42
    move-exception p0

    :cond_43
    :goto_43
    nop

    .line 623
    return-void

    .line 614
    :cond_45
    :goto_45
    return-void
.end method

.method public static handleClick(Ljava/lang/Object;Landroid/view/View;)Z
    .registers 6

    .line 847
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_cc

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_cc

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_cc

    .line 848
    :cond_17
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_25

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-nez p0, :cond_25

    return v0

    .line 849
    :cond_25
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_cb

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-eqz p0, :cond_31

    goto/16 :goto_cb

    .line 850
    :cond_31
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->isRootOrCover(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_5a

    .line 851
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 852
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_4f

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p1, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 853
    :cond_4f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    .line 854
    goto/16 :goto_ca

    .line 855
    :cond_5a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "dock_card_btn_play_pause"

    invoke-virtual {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    const/4 v2, 0x3

    if-eqz p0, :cond_7e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 856
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    if-eqz p1, :cond_79

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result p1

    if-ne p1, v2, :cond_79

    const/4 p1, 0x2

    goto :goto_7a

    :cond_79
    move p1, v1

    .line 855
    :goto_7a
    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_ca

    .line 857
    :cond_7e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v3, "dock_card_btn_next"

    invoke-virtual {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_92

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_ca

    .line 858
    :cond_92
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "dock_card_btn_previous"

    invoke-virtual {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 p1, 0x4

    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_ca

    .line 859
    :cond_a7
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "dock_card_btn_loop"

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    const-string v0, "dock_card_btn_list"

    if-nez p0, :cond_bb

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_ca

    .line 860
    :cond_bb
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_ca

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v2, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaClick(Z)Z

    .line 862
    :cond_ca
    :goto_ca
    return v1

    .line 849
    :cond_cb
    :goto_cb
    return v1

    .line 847
    :cond_cc
    :goto_cc
    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v1
.end method

.method public static helperLeaseCurrent(Ljava/lang/Object;)Z
    .registers 4

    .line 165
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 166
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_a

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    .line 167
    :goto_b
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_34

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_34

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez v1, :cond_32

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    .line 168
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_34

    :cond_32
    const/4 v0, 0x1

    goto :goto_35

    :cond_34
    nop

    .line 169
    :goto_35
    if-nez v0, :cond_42

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_42

    const/16 p0, 0x2d

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    .line 170
    :cond_42
    return v0
.end method

.method public static holderLeaseCurrent(Ljava/lang/Object;)Z
    .registers 3

    .line 101
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 102
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_2e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez p0, :cond_2c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    .line 103
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_2e

    :cond_2c
    const/4 v1, 0x1

    goto :goto_2f

    :cond_2e
    nop

    .line 102
    :goto_2f
    return v1
.end method

.method public static holderMediaReady(Ljava/lang/Object;)Z
    .registers 1

    .line 137
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public static init(Ljava/lang/Object;)V
    .registers 2

    .line 315
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 316
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    return-void

    .line 317
    :cond_e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 318
    return-void
.end method

.method private static invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 9

    .line 711
    :try_start_0
    const-string v0, "com.hozonauto.netahome.dockcard.media.McLyricEngine"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 712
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

    .line 713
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

    .line 715
    :catch_41
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Lyrics invalidation ABI changed"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 714
    :catch_4a
    move-exception p0

    .line 715
    :goto_4b
    nop

    .line 716
    return-void
.end method

.method static latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 5

    .line 470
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

.method public static listenerCurrent(Ljava/lang/Object;)Z
    .registers 3

    .line 140
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    if-nez p0, :cond_c

    goto :goto_1b

    .line 141
    :cond_c
    :try_start_c
    const-string v0, "f$0"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0
    :try_end_16
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_c .. :try_end_16} :catch_19
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_16} :catch_17

    return p0

    .line 142
    :catch_17
    move-exception p0

    goto :goto_1a

    :catch_19
    move-exception p0

    :goto_1a
    return v1

    .line 140
    :cond_1b
    :goto_1b
    return v1
.end method

.method private static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 945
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

.method static observationOwner()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    .registers 1

    .line 55
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    return-object v0
.end method

.method static observationRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 3

    .line 772
    if-eqz p0, :cond_d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 773
    :cond_d
    return-void
.end method

.method static observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 6

    .line 527
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 528
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_2a

    if-eqz v0, :cond_2a

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_2a

    .line 529
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    cmp-long p0, v1, v3

    if-ltz p0, :cond_21

    .line 530
    const/16 p0, 0x16

    goto :goto_23

    :cond_21
    const/16 p0, 0x15

    .line 531
    :goto_23
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 532
    return-void

    .line 528
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static observerLeaseCurrent(Ljava/lang/Object;)Z
    .registers 7

    .line 154
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 155
    :cond_6
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    .line 156
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->epoch:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_30

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz v0, :cond_30

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 157
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    const/4 v1, 0x1

    goto :goto_31

    :cond_30
    nop

    .line 156
    :goto_31
    return v1
.end method

.method public static oem(I)Z
    .registers 1

    .line 916
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    return p0
.end method

.method public static onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 7

    .line 419
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v0

    .line 420
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 421
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-direct {v2, p0, p1, p2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 422
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 423
    if-eqz v1, :cond_22

    const/4 p0, 0x3

    const/4 v3, 0x6

    invoke-static {v1, p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 424
    :cond_22
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-nez p0, :cond_36

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    invoke-static {p0, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    const/4 p0, 0x7

    invoke-static {p0, p2, v2, v2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit v0

    return-void

    .line 425
    :cond_36
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 426
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p1, 0x2

    invoke-static {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 427
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 428
    monitor-exit v0

    .line 429
    return-void

    .line 428
    :catchall_50
    move-exception p0

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_3 .. :try_end_52} :catchall_50

    throw p0
.end method

.method public static open(I)Z
    .registers 4

    .line 899
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 900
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

    .line 901
    :cond_1a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p0

    .line 902
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launchIntent()Landroid/content/Intent;

    move-result-object v0

    .line 903
    if-nez v0, :cond_2c

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->reason:Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 904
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

    .line 905
    :catch_42
    move-exception p0

    const-string p0, "\u65e0\u6cd5\u6253\u5f00\u5e94\u7528"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 900
    :cond_49
    :goto_49
    return v1
.end method

.method public static pendingLeaseCurrent(Ljava/lang/Object;)Z
    .registers 2

    .line 151
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observerLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method public static prepareCard(Ljava/lang/Object;)Z
    .registers 6

    .line 107
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 109
    const/4 v0, 0x0

    :try_start_4
    const-string v1, "mDockCardItemMediaBinding"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 110
    const-string v2, "getRoot"

    new-array v3, v0, [Ljava/lang/Class;

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 111
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v2, :cond_3d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->activityOf(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_3d

    .line 112
    :cond_27
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    .line 113
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-direct {v3, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Ljava/util/WeakHashMap;->clear()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V
    :try_end_3c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_3c} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_3c} :catch_3e

    .line 114
    return v2

    .line 111
    :cond_3d
    :goto_3d
    return v0

    .line 115
    :catch_3e
    move-exception p0

    goto :goto_41

    :catch_40
    move-exception p0

    :goto_41
    return v0
.end method

.method public static prepareHelper(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6

    .line 118
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 120
    const/4 v0, 0x0

    :try_start_4
    const-string v1, "getRoot"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 121
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_40

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-eqz v1, :cond_40

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq p1, v1, :cond_29

    goto :goto_40

    .line 122
    :cond_29
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 123
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seedInitialFlag(Ljava/lang/Object;)V

    .line 124
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_3f} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_3f} :catch_41

    .line 125
    return p1

    .line 121
    :cond_40
    :goto_40
    return v0

    .line 126
    :catch_41
    move-exception p0

    goto :goto_44

    :catch_43
    move-exception p0

    :goto_44
    return v0
.end method

.method private static reconnect()V
    .registers 5

    .line 718
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    .line 719
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 720
    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_62

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v1, :cond_62

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_62

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_2b

    goto :goto_62

    .line 721
    :cond_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const-string v2, "\u6b63\u5728\u8fde\u63a5\u5a92\u4f53\u670d\u52a1"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 722
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;

    invoke-direct {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;-><init>()V

    invoke-direct {v2, v3, v0, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 729
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connect()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 730
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_61

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_61

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 731
    :cond_61
    return-void

    .line 720
    :cond_62
    :goto_62
    return-void
.end method

.method static recoverSelected(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)Z
    .registers 15

    .line 653
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 654
    const/4 v1, 0x0

    if-eqz p1, :cond_9f

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    if-ne p0, p1, :cond_9f

    if-nez p2, :cond_10

    goto/16 :goto_9f

    .line 655
    :cond_10
    iget p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 656
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid()I

    move-result v7

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated()J

    move-result-wide v8

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled()J

    move-result-wide v10

    .line 657
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 658
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v5

    const-string p0, "\u6b63\u5728\u6062\u590d\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 659
    nop

    .line 660
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    .line 659
    const/16 p1, 0x25

    invoke-static {p1, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 662
    :try_start_41
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;

    const/4 p0, 0x0

    invoke-direct {v6, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    invoke-direct/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 663
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectSelectedObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 664
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0

    if-nez p0, :cond_6f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_6f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 665
    :cond_6f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0

    const/4 p2, 0x1

    if-eqz p0, :cond_7b

    const/16 p0, 0xb

    goto :goto_7c

    :cond_7b
    move p0, p2

    .line 666
    :goto_7c
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 665
    invoke-static {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 667
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_89} :catch_8b

    xor-int/2addr p0, p2

    return p0

    .line 668
    :catch_8b
    move-exception v0

    .line 669
    nop

    .line 670
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    .line 669
    const/16 p2, 0xf

    invoke-static {p1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 671
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    const-string p0, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u6062\u590d\u672a\u786e\u8ba4"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 654
    :cond_9f
    :goto_9f
    return v1
.end method

.method private static refreshDirectory()V
    .registers 1

    .line 373
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 374
    :cond_9
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    .line 375
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 376
    return-void
.end method

.method public static refreshExternalStatus()V
    .registers 1

    .line 829
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    :cond_c
    return-void
.end method

.method static refreshNetaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 832
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 833
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_3d

    .line 834
    :cond_18
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 835
    if-eqz p0, :cond_3c

    const-string v0, "io.neta.music"

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 836
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v1, :cond_33

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    goto :goto_39

    :cond_33
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaState()Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v1

    :goto_39
    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V

    .line 837
    :cond_3c
    return-void

    .line 833
    :cond_3d
    :goto_3d
    return-void
.end method

.method public static refreshSelected()V
    .registers 1

    .line 897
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

.method public static registerCardObserver(Ljava/lang/Object;Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .registers 6

    .line 193
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 194
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v0, 0x2

    if-lt p0, v0, :cond_15

    goto :goto_32

    .line 196
    :cond_15
    :try_start_15
    invoke-virtual {p1, p2, p3, p4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 197
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;

    invoke-direct {p2, p1, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;-><init>(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_24} :catch_26

    .line 201
    nop

    .line 202
    return-void

    .line 198
    :catch_26
    move-exception p0

    .line 199
    :try_start_27
    invoke-virtual {p1, p4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception p1

    .line 200
    :goto_2c
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    throw p0

    .line 194
    :cond_32
    :goto_32
    return-void
.end method

.method private static registerPackages()V
    .registers 4

    .line 948
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v0, :cond_50

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-nez v0, :cond_50

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_d

    goto :goto_50

    .line 949
    :cond_d
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;-><init>(J)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    .line 950
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 951
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 952
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 953
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_45

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_4c

    .line 954
    :cond_45
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 955
    :goto_4c
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    .line 956
    return-void

    .line 948
    :cond_50
    :goto_50
    return-void
.end method

.method public static rejectUnleasedSource(Ljava/lang/Object;I)V
    .registers 2

    .line 246
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return-void
.end method

.method private static releaseCard(Z)V
    .registers 4

    .line 231
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 232
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 233
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v2, 0x0

    if-nez v1, :cond_14

    move-object v1, v2

    goto :goto_1a

    :cond_14
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object v1

    .line 234
    :goto_1a
    if-eqz p0, :cond_25

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_25

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 235
    :cond_25
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 236
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 237
    if-eqz v0, :cond_44

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz p0, :cond_44

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 238
    :cond_44
    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    .line 239
    return-void
.end method

.method private static releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 5

    .line 204
    if-nez p0, :cond_3

    return-void

    .line 205
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;->close()V

    goto :goto_9

    .line 206
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    .line 207
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 208
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 209
    if-eqz v0, :cond_5a

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne v1, p0, :cond_5a

    .line 210
    :try_start_40
    const-string p0, "mHandler"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    .line 211
    const-string v1, "mDelayRunnable"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 212
    if-eqz p0, :cond_59

    if-eqz v0, :cond_59

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_57
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_40 .. :try_end_57} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_57} :catch_58

    goto :goto_59

    .line 213
    :catch_58
    move-exception p0

    :cond_59
    :goto_59
    nop

    .line 214
    :cond_5a
    return-void
.end method

.method private static render()V
    .registers 5

    .line 812
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 813
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_22

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 814
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 815
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 817
    :cond_22
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_57

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_57

    .line 818
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 819
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->external(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 820
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v2, :cond_4b

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    goto :goto_51

    :cond_4b
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaState()Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v2

    :goto_51
    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V

    .line 821
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 823
    :cond_57
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V

    .line 824
    return-void
.end method

.method public static renderExternal(Ljava/lang/Object;)Z
    .registers 8

    .line 839
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, -0x1

    if-nez v0, :cond_14

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_14

    .line 840
    invoke-static {v2, v1, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v1

    .line 842
    :cond_14
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/16 v4, 0xa

    const/16 v5, 0x2d

    const/4 v6, 0x1

    if-nez v0, :cond_26

    invoke-static {v2, v6, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v6

    .line 843
    :cond_26
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_36

    const/4 p0, 0x3

    invoke-static {v2, p0, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v6

    .line 844
    :cond_36
    const/4 p0, 0x2

    invoke-static {v2, p0, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return v6
.end method

.method public static restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 365
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 366
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return-void

    .line 367
    :cond_a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_32

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez p0, :cond_32

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_32

    .line 370
    :cond_25
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_2e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    :cond_2e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 371
    return-void

    .line 368
    :cond_32
    :goto_32
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static restoreObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 9

    .line 216
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_86

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_86

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    if-eqz v1, :cond_14

    goto :goto_86

    .line 217
    :cond_14
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    .line 219
    const/4 v2, 0x0

    :try_start_1d
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seedInitialFlag(Ljava/lang/Object;)V

    .line 220
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 221
    const-string v4, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper$DelayRunnable"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 222
    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 223
    const-string v5, "mDelayRunnable"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 224
    const-string v3, "initMusicCardSize"

    const-string v4, "initNetEaseSource"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    move v4, v2

    :goto_57
    const/4 v5, 0x2

    if-ge v4, v5, :cond_80

    aget-object v5, v3, v4

    .line 225
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v6, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1d .. :try_end_6e} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_6e} :catch_73
    .catchall {:try_start_1d .. :try_end_6e} :catchall_71

    .line 224
    add-int/lit8 v4, v4, 0x1

    goto :goto_57

    .line 228
    :catchall_71
    move-exception v0

    goto :goto_83

    .line 227
    :catch_73
    move-exception v0

    goto :goto_76

    :catch_75
    move-exception v0

    :goto_76
    :try_start_76
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    const/16 v0, 0x2d

    const/16 v1, 0xf

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V
    :try_end_80
    .catchall {:try_start_76 .. :try_end_80} :catchall_71

    .line 228
    :cond_80
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    .line 229
    return-void

    .line 228
    :goto_83
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    throw v0

    .line 216
    :cond_86
    :goto_86
    return-void
.end method

.method public static restoreSelection(I)V
    .registers 7

    .line 626
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 627
    :cond_c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 628
    if-nez v0, :cond_15

    if-eqz p0, :cond_15

    return-void

    .line 629
    :cond_15
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 630
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v3, 0x3

    if-ne v2, p0, :cond_32

    .line 631
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_31

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 632
    :cond_31
    return-void

    .line 634
    :cond_32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 v2, 0x0

    sput-boolean v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 635
    const-wide/16 v4, -0x1

    sput-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v2, -0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 636
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 637
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v2, :cond_53

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v2, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 638
    :cond_53
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    if-nez v0, :cond_5b

    const-string v1, "\u8bf7\u9009\u62e9\u97f3\u6e90"

    goto :goto_5d

    :cond_5b
    const-string v1, "\u7b49\u5f85\u9009\u4e2d\u5e94\u7528\u7684\u5a92\u4f53\u4f1a\u8bdd"

    :goto_5d
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 639
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_6b

    invoke-static {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;I)V

    .line 640
    :cond_6b
    if-eqz v0, :cond_7c

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-nez p0, :cond_7c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_7c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 641
    :cond_7c
    return-void
.end method

.method private static routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V
    .registers 27

    .line 442
    move-object/from16 v0, p0

    move/from16 v5, p1

    move/from16 v6, p2

    if-nez v0, :cond_9

    return-void

    .line 443
    :cond_9
    nop

    .line 444
    const/4 v1, 0x5

    const/4 v2, 0x3

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v5, v2, :cond_52

    .line 445
    const/4 v7, 0x0

    if-ne v6, v2, :cond_15

    move v2, v7

    goto :goto_16

    :cond_15
    move v2, v3

    .line 446
    :goto_16
    const/4 v8, 0x4

    if-ne v6, v8, :cond_1c

    move v2, v4

    move v8, v7

    goto :goto_1d

    :cond_1c
    move v8, v3

    .line 447
    :goto_1d
    const/4 v9, 0x7

    const/16 v10, 0xa

    if-eq v6, v1, :cond_26

    if-lt v6, v9, :cond_28

    if-gt v6, v10, :cond_28

    :cond_26
    move v2, v4

    move v8, v2

    .line 448
    :cond_28
    if-ne v6, v9, :cond_2c

    move v1, v7

    goto :goto_2d

    :cond_2c
    move v1, v3

    .line 449
    :goto_2d
    const/16 v9, 0x8

    if-lt v6, v9, :cond_34

    if-gt v6, v10, :cond_34

    move v1, v4

    .line 450
    :cond_34
    if-ne v6, v9, :cond_38

    move v9, v7

    goto :goto_39

    :cond_38
    move v9, v3

    .line 451
    :goto_39
    const/16 v11, 0x9

    if-eq v6, v11, :cond_3f

    if-ne v6, v10, :cond_40

    :cond_3f
    move v9, v4

    .line 452
    :cond_40
    if-ne v6, v11, :cond_43

    move v3, v7

    .line 453
    :cond_43
    move v14, v1

    move/from16 v19, v2

    if-ne v6, v10, :cond_4b

    move/from16 v21, v4

    goto :goto_4d

    :cond_4b
    move/from16 v21, v3

    :goto_4d
    move/from16 v20, v8

    move/from16 v16, v9

    goto :goto_5f

    .line 454
    :cond_52
    if-ne v5, v1, :cond_56

    move v14, v4

    goto :goto_57

    :cond_56
    move v14, v3

    :goto_57
    move/from16 v16, v14

    move/from16 v19, v16

    move/from16 v20, v19

    move/from16 v21, v20

    .line 455
    :goto_5f
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/4 v0, 0x1

    const-wide/16 v3, 0x0

    const/4 v13, -0x1

    const/4 v15, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    invoke-static/range {v0 .. v23}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 457
    return-void
.end method

.method static routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V
    .registers 33

    .line 459
    move-object/from16 v0, p0

    if-nez v0, :cond_7

    const-wide/16 v1, 0x0

    goto :goto_9

    :cond_7
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    :goto_9
    move-wide v4, v1

    .line 460
    if-nez v0, :cond_e

    const/4 v1, 0x0

    goto :goto_10

    :cond_e
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    :goto_10
    move-object v11, v1

    const-wide/16 v1, -0x1

    if-nez v0, :cond_17

    move-wide v12, v1

    goto :goto_1a

    :cond_17
    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    move-wide v12, v6

    :goto_1a
    if-nez v0, :cond_1d

    goto :goto_1f

    :cond_1d
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    :goto_1f
    move-wide v14, v1

    .line 461
    if-nez p2, :cond_24

    const/4 v0, 0x0

    goto :goto_25

    :cond_24
    const/4 v0, 0x1

    :goto_25
    move/from16 v23, v0

    .line 459
    const/4 v3, 0x1

    const-wide/16 v6, 0x0

    const/4 v8, 0x4

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v22, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    move/from16 v10, p1

    move/from16 v9, p2

    move/from16 v20, p3

    move/from16 v21, p4

    move/from16 v26, p5

    invoke-static/range {v3 .. v26}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 462
    return-void
.end method

.method private static routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V
    .registers 32

    .line 464
    move-object/from16 v0, p2

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_8

    :cond_6
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_8
    move v8, v0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/4 v1, 0x3

    const-wide/16 v4, 0x0

    const/4 v6, 0x7

    const-wide/16 v10, -0x1

    const/4 v14, -0x1

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    move-wide/from16 v2, p0

    move-object/from16 v9, p3

    move-wide/from16 v12, p4

    move/from16 v7, p6

    invoke-static/range {v1 .. v24}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 466
    return-void
.end method

.method static routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V
    .registers 53

    .line 435
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 436
    :goto_d
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    .line 437
    if-eqz v0, :cond_16

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v0

    goto :goto_18

    :cond_16
    const-wide/16 v0, -0x1

    :goto_18
    move-wide v14, v0

    .line 436
    move/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-wide/from16 v10, p9

    move-wide/from16 v16, p11

    move/from16 v18, p13

    move/from16 v19, p14

    move/from16 v20, p15

    move/from16 v21, p16

    move/from16 v22, p17

    move/from16 v23, p18

    move/from16 v24, p19

    move/from16 v25, p20

    move/from16 v26, p21

    move/from16 v27, p22

    move/from16 v28, p23

    invoke-static/range {v1 .. v28}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJJIIIIIIIIIII)V
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_45

    goto :goto_46

    .line 439
    :catchall_45
    move-exception v0

    :goto_46
    nop

    .line 440
    return-void
.end method

.method private static seedInitialFlag(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 129
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "netease_cloudmusic_installed"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 130
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlag(Ljava/lang/String;Z)V

    .line 131
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "hasNetEaseSource"

    invoke-static {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 132
    return-void
.end method

.method public static selectExternal(Ljava/lang/Object;II)Z
    .registers 8

    .line 692
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_76

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_10

    goto :goto_76

    .line 693
    :cond_10
    const/4 p0, 0x0

    if-nez p2, :cond_20

    .line 694
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_1c

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 695
    :cond_1c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return v1

    .line 697
    :cond_20
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 698
    if-eqz v0, :cond_75

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_75

    .line 699
    :cond_2d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq v0, p2, :cond_38

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 700
    :cond_38
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_6e

    if-eq p1, p2, :cond_6e

    .line 702
    :try_start_40
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getInstance"

    new-array v3, p0, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, p0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 703
    const-string v2, "controlMediaPause"

    new-array v3, v1, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_68
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_40 .. :try_end_68} :catch_69

    .line 704
    goto :goto_6e

    :catch_69
    move-exception p0

    const-string p0, "\u65e7\u97f3\u6e90\u6682\u505c\u672a\u786e\u8ba4"

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 706
    :cond_6e
    :goto_6e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    return v1

    .line 698
    :cond_75
    :goto_75
    return p0

    .line 692
    :cond_76
    :goto_76
    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v1
.end method

.method public static selectedExternalId()I
    .registers 1

    .line 689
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

.method static selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 7

    .line 643
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 644
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 648
    nop

    .line 645
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_51

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-nez p0, :cond_51

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long p0, v2, v4

    if-nez p0, :cond_51

    if-eqz v1, :cond_51

    .line 646
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-eqz p0, :cond_51

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 647
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid()I

    move-result p0

    sget v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    if-ne p0, v1, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 648
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    cmp-long p0, v1, v3

    if-nez p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoverableSelection()Z

    move-result p0

    if-eqz p0, :cond_51

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    .line 645
    :goto_52
    return-object v0
.end method

.method static snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z
    .registers 8

    .line 473
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 474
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

    .line 475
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

    .line 476
    :cond_33
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 477
    if-eqz p1, :cond_88

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_42

    goto :goto_88

    .line 479
    :cond_42
    :try_start_42
    const-string p1, "iconList"

    invoke-static {p5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 480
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

    .line 481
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

    .line 480
    :goto_83
    return v1

    .line 482
    :catch_84
    move-exception p0

    goto :goto_87

    :catch_86
    move-exception p0

    :goto_87
    return v1

    .line 477
    :cond_88
    :goto_88
    return v1

    .line 475
    :cond_89
    :goto_89
    return v1
.end method

.method public static sourceItemBound(Landroid/view/View;Ljava/lang/Object;)V
    .registers 4

    .line 176
    instance-of v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_27

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_27

    .line 177
    :cond_e
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v0

    const/16 v1, 0x80

    if-lt v0, v1, :cond_21

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    return-void

    .line 178
    :cond_21
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    return-void

    .line 176
    :cond_27
    :goto_27
    return-void
.end method

.method public static sourceItemCurrent(Landroid/view/View;)Z
    .registers 3

    .line 190
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_12

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static startFollower()V
    .registers 3

    .line 400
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

    .line 401
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->start()V

    .line 403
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

    .line 404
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

    .line 406
    :cond_64
    :goto_64
    return-void
.end method

.method private static stopFollower()V
    .registers 2

    .line 408
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 409
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->close()V

    :cond_a
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    .line 410
    return-void
.end method

.method public static strictAppQqOwner()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;
    .registers 1

    .line 786
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    return-object v0
.end method

.method private static unregisterPackages()V
    .registers 2

    .line 958
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-eqz v0, :cond_11

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    .line 959
    :cond_11
    return-void
.end method

.method public static viewOriginCurrent(Landroid/view/View;)Z
    .registers 5

    .line 181
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2d

    if-nez p0, :cond_d

    goto :goto_2d

    .line 182
    :cond_d
    nop

    .line 183
    move v0, v2

    :goto_f
    const/16 v3, 0x20

    if-ge v0, v3, :cond_2c

    .line 184
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne p0, v3, :cond_1e

    return v1

    .line 185
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v3, p0, Landroid/view/View;

    if-nez v3, :cond_27

    return v2

    :cond_27
    check-cast p0, Landroid/view/View;

    .line 183
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 187
    :cond_2c
    return v2

    .line 181
    :cond_2d
    :goto_2d
    return v2
.end method
