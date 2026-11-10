.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
.super Ljava/lang/Object;
.source "SelectionGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stamp"
.end annotation


# instance fields
.field public final connectionEpoch:J

.field public final key:Ljava/lang/String;

.field public final selectionEpoch:J

.field public final uiId:I


# direct methods
.method private constructor <init>(Ljava/lang/String;IJJ)V
    .registers 7

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    .line 16
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;)V
    .registers 8

    .line 10
    invoke-direct/range {p0 .. p6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;-><init>(Ljava/lang/String;IJJ)V

    return-void
.end method


# virtual methods
.method public external()Z
    .registers 2

    .line 17
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
