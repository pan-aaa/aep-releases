.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;
.super Ljava/lang/Object;
.source "FaultDeliveryContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Scope"
.end annotation


# instance fields
.field final before:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

.field emission:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

.field final lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

.field final parent:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

.field final source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->before:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->parent:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;

    iput-object p4, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    .line 17
    return-void
.end method
