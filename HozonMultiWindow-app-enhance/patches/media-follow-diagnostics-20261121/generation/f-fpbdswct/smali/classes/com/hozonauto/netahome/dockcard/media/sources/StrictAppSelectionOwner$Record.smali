.class final Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;
.super Ljava/lang/Object;
.source "StrictAppSelectionOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Record"
.end annotation


# instance fields
.field final card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field final holder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final processUid:I

.field final qq:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

.field final revision:J

.field final route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field final sessionUid:I

.field final sourceKey:Ljava/lang/String;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final token:Landroid/media/session/MediaSession$Token;

.field final userId:I


# direct methods
.method private constructor <init>(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaSession$Token;IIJ)V
    .registers 22

    .line 48
    move-object/from16 v0, p4

    move/from16 v1, p6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->holder:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 50
    move-object/from16 v11, p5

    iput-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->token:Landroid/media/session/MediaSession$Token;

    iget-object p2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->sourceKey:Ljava/lang/String;

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->processUid:I

    move/from16 p2, p7

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->sessionUid:I

    .line 51
    const p2, 0x186a0

    div-int p2, v1, p2

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->userId:I

    move-wide/from16 p2, p8

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->revision:J

    .line 52
    const-string p2, "app:com.tencent.qqmusiccar"

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->sourceKey:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_46

    .line 53
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->sourceKey:Ljava/lang/String;

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->userId:I

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    move-object v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;-><init>(Ljava/lang/Object;Ljava/lang/String;IJJLandroid/media/session/MediaSession$Token;)V

    goto :goto_47

    .line 54
    :cond_46
    const/4 v3, 0x0

    :goto_47
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->qq:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    .line 55
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaSession$Token;IIJLcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$1;)V
    .registers 11

    .line 36
    invoke-direct/range {p0 .. p9}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;-><init>(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaSession$Token;IIJ)V

    return-void
.end method
