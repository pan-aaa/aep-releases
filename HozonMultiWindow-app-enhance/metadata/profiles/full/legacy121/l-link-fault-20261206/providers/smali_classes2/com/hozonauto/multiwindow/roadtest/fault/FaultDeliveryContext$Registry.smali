.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;
.super Ljava/lang/Object;
.source "FaultDeliveryContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Registry"
.end annotation


# static fields
.field static final ACTIVE:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Envelope;",
            ">;"
        }
    .end annotation
.end field

.field static final INSPECTION:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Scope;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->INSPECTION:Ljava/lang/ThreadLocal;

    .line 32
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultDeliveryContext$Registry;->ACTIVE:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
