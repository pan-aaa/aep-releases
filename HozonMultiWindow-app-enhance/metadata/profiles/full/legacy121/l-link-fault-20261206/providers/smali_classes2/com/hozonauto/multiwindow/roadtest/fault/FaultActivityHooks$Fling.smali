.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;
.super Ljava/lang/Object;
.source "FaultActivityHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Fling"
.end annotation


# instance fields
.field final generation:J

.field final ticket:J

.field final view:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/view/View;JJ)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;->view:Ljava/lang/ref/WeakReference;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;->generation:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Fling;->ticket:J

    return-void
.end method
