.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;
.super Ljava/lang/Object;
.source "FaultCallEpoch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final active:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Thread;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;",
            ">;"
        }
    .end annotation
.end field

.field failed:Z

.field generation:J


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;->active:Ljava/util/IdentityHashMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$1;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;-><init>()V

    return-void
.end method
