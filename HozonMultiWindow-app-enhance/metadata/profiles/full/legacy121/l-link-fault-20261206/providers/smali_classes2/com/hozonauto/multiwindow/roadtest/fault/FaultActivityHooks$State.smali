.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;
.super Ljava/lang/Object;
.source "FaultActivityHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field envelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

.field preparedEnvelope:Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;

.field final presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->presentation:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPresentationSession;

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$1;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;-><init>()V

    return-void
.end method
