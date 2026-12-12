.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Registry;
.super Ljava/lang/Object;
.source "FaultCallEpoch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Registry"
.end annotation


# static fields
.field static final ENTRIES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Registry;->ENTRIES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
