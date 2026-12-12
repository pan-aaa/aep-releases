.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;
.super Ljava/lang/Object;
.source "FaultIdentityJournal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final active:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final generation:J

.field public final known:Z


# direct methods
.method private constructor <init>(ZJLjava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZJ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->known:Z

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->generation:J

    .line 27
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;->active:Ljava/util/Set;

    .line 28
    return-void
.end method

.method synthetic constructor <init>(ZJLjava/util/Set;Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$1;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultIdentityJournal$Snapshot;-><init>(ZJLjava/util/Set;)V

    return-void
.end method
