.class public final synthetic Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/multiwindow/MainActivity$12;

.field private final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/multiwindow/MainActivity$12;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;->f$0:Lcom/hozonauto/multiwindow/MainActivity$12;

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;->f$0:Lcom/hozonauto/multiwindow/MainActivity$12;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/MainActivity$12;->lambda$showSmallFaultCard$1$MainActivity$12(Z)V

    return-void
.end method
