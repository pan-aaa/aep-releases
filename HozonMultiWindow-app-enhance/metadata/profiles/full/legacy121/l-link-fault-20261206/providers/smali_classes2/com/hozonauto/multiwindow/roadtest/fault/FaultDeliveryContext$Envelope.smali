.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;
.super Ljava/lang/Object;
.source "FaultDeliveryContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Envelope"
.end annotation


# instance fields
.field public final admitted:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final known:Z

.field final lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

.field public final show:Z

.field public final snapshot:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

.field final source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;


# direct methods
.method constructor <init>(ZZLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;",
            ")V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->known:Z

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->show:Z

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->admitted:Ljava/util/Set;

    .line 27
    iput-object p4, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->source:Lcom/hozonauto/multiwindow/roadtest/fault/FaultSnapshotSource;

    iput-object p5, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->snapshot:Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;

    iput-object p6, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;->lease:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;

    .line 28
    return-void
.end method
