.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Event"
.end annotation


# instance fields
.field final at:J

.field final caller:I

.field final kind:I

.field final newState:I

.field final onMain:I

.field final pkg:Ljava/lang/String;

.field final pkgState:I

.field final playing:I

.field final readUs:J

.field final seq:J

.field final source:I

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;


# direct methods
.method constructor <init>(IIJJLjava/lang/String;IIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 16

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->kind:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->source:I

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->seq:J

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->at:J

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    iput p9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->playing:I

    iput p10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->newState:I

    iput p11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->caller:I

    iput p12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->onMain:I

    iput-wide p13, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->readUs:J

    iput-object p15, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 142
    return-void
.end method
