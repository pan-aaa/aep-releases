.class public final Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;
.super Ljava/lang/Object;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final applicationEnabled:Z

.field public final availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

.field public final connected:Z

.field public final identityVerified:Z

.field public final requiresPermission:Z

.field public final serviceDeclared:Z

.field public final serviceEnabled:Z

.field public final serviceExported:Z


# direct methods
.method private constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZZZZ)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->identityVerified:Z

    .line 29
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->connected:Z

    .line 32
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    .line 33
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->applicationEnabled:Z

    .line 34
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->serviceDeclared:Z

    .line 35
    iput-boolean p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->serviceEnabled:Z

    .line 36
    iput-boolean p5, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->serviceExported:Z

    .line 37
    iput-boolean p6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;->requiresPermission:Z

    .line 38
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZZZZLcom/hozonauto/multiwindow/fresh/MusicDiscovery$1;)V
    .locals 0

    .line 20
    invoke-direct/range {p0 .. p6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZZZZ)V

    return-void
.end method
