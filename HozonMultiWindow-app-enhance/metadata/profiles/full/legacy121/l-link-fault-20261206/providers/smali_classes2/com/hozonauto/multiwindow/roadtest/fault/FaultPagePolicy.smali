.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;
.super Ljava/lang/Object;
.source "FaultPagePolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    }
.end annotation


# instance fields
.field private eligibleNow:Z

.field private faultChosen:Z

.field private identityKnown:Z

.field private pending:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final presented:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->presented:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public commitPresentation()Z
    .locals 2

    .line 39
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->identityKnown:Z

    if-eqz v0, :cond_23

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->eligibleNow:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->pending:Ljava/util/Set;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->pending:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_23

    .line 40
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->presented:Ljava/util/Set;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->pending:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->pending:Ljava/util/Set;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->faultChosen:Z

    return v0

    .line 39
    :cond_23
    :goto_23
    const/4 v0, 0x0

    return v0
.end method

.method public layoutRebuilt()Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->identityKnown:Z

    if-nez v0, :cond_7

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->OEM:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object v0

    .line 46
    :cond_7
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->faultChosen:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->eligibleNow:Z

    if-eqz v0, :cond_12

    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->RESTORE_FAULT:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    goto :goto_14

    :cond_12
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->KEEP:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    :goto_14
    return-object v0
.end method

.method public manualSettled(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->faultChosen:Z

    return-void
.end method

.method public observe(ZLjava/util/Set;Ljava/util/Set;Z)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;"
        }
    .end annotation

    .line 19
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->pending:Ljava/util/Set;

    .line 20
    const/4 v1, 0x0

    if-eqz p1, :cond_59

    if-eqz p2, :cond_59

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_59

    if-eqz p3, :cond_59

    .line 21
    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_59

    invoke-interface {p2, p3}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_59

    if-eqz p4, :cond_25

    .line 22
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_59

    .line 26
    :cond_25
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 27
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->identityKnown:Z

    .line 28
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->presented:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 29
    if-eqz p4, :cond_3b

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3b

    move v1, p2

    :cond_3b
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->eligibleNow:Z

    .line 30
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->eligibleNow:Z

    if-nez p1, :cond_44

    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->OEM:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object p1

    .line 31
    :cond_44
    iget-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->presented:Ljava/util/Set;

    invoke-interface {p1, p3}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_56

    .line 32
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->pending:Ljava/util/Set;

    .line 33
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->FORCE_FAULT:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object p1

    .line 35
    :cond_56
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->KEEP:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object p1

    .line 23
    :cond_59
    :goto_59
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->identityKnown:Z

    .line 24
    sget-object p1, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;->OEM:Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    return-object p1
.end method

.method public observe(ZLjava/util/Set;Z)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;"
        }
    .end annotation

    .line 14
    invoke-virtual {p0, p1, p2, p2, p3}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy;->observe(ZLjava/util/Set;Ljava/util/Set;Z)Lcom/hozonauto/multiwindow/roadtest/fault/FaultPagePolicy$Action;

    move-result-object p1

    return-object p1
.end method
