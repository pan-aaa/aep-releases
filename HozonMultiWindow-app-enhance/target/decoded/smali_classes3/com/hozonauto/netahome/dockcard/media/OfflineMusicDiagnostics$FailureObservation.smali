.class final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FailureObservation"
.end annotation


# instance fields
.field count:J

.field first:J

.field last:J

.field reason:I

.field stage:I

.field trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    .registers 2

    .line 249
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;-><init>()V

    return-void
.end method
