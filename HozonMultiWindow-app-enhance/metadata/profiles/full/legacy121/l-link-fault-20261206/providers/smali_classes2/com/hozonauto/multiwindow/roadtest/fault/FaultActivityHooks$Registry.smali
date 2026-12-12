.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;
.super Ljava/lang/Object;
.source "FaultActivityHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Registry"
.end annotation


# static fields
.field static final FLINGS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;",
            ">;"
        }
    .end annotation
.end field

.field static final LAYOUTS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;",
            ">;"
        }
    .end annotation
.end field

.field static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->STATES:Ljava/util/WeakHashMap;

    .line 15
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->LAYOUTS:Ljava/util/WeakHashMap;

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Registry;->FLINGS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
