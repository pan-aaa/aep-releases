.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation


# instance fields
.field final at:J

.field final installed:J

.field final origin:I

.field final pkg:Ljava/lang/String;

.field final playing:I

.field final reason:I

.field final sessions:I

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final tokens:I

.field final uid:I

.field final updated:J

.field final wall:J


# direct methods
.method constructor <init>(IIIIILjava/lang/String;IJJJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 17

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->origin:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->reason:I

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->sessions:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->playing:I

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->tokens:I

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->pkg:Ljava/lang/String;

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->uid:I

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->updated:J

    iput-wide p10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->installed:J

    iput-wide p12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->wall:J

    iput-wide p14, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->at:J

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 136
    return-void
.end method
