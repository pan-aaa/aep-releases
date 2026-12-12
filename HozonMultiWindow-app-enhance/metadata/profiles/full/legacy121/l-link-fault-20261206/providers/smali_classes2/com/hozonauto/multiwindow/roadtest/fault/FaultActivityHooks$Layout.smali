.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;
.super Ljava/lang/Object;
.source "FaultActivityHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Layout"
.end annotation


# instance fields
.field action:I

.field final generation:J

.field pending:J

.field final state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

.field touch:J


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;J)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const/4 v0, 0x3

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->action:I

    .line 26
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->state:Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$State;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks$Layout;->generation:J

    return-void
.end method
