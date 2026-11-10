.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/MainActivity$12;

.field private final synthetic f$1:Z

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/MainActivity$12;ZZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;->f$0:Lcom/hozonauto/multiwindow/MainActivity$12;

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;->f$1:Z

    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;->f$0:Lcom/hozonauto/multiwindow/MainActivity$12;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;->f$1:Z

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/multiwindow/MainActivity$12;->lambda$showFaultCard$0$MainActivity$12(ZZ)V

    return-void
.end method
