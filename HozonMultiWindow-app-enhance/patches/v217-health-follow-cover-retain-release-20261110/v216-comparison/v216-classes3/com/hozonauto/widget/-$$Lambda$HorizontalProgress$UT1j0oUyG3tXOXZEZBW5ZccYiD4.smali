.class public final synthetic Lcom/hozonauto/widget/-$$Lambda$HorizontalProgress$UT1j0oUyG3tXOXZEZBW5ZccYiD4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/HorizontalProgress;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/HorizontalProgress;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/-$$Lambda$HorizontalProgress$UT1j0oUyG3tXOXZEZBW5ZccYiD4;->f$0:Lcom/hozonauto/widget/HorizontalProgress;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/widget/-$$Lambda$HorizontalProgress$UT1j0oUyG3tXOXZEZBW5ZccYiD4;->f$0:Lcom/hozonauto/widget/HorizontalProgress;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/HorizontalProgress;->lambda$setProgress$0$HorizontalProgress(Landroid/animation/ValueAnimator;)V

    return-void
.end method
