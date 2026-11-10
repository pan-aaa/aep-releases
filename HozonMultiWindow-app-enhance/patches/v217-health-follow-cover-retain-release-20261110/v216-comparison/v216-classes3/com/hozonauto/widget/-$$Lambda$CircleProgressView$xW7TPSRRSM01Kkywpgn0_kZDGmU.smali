.class public final synthetic Lcom/hozonauto/widget/-$$Lambda$CircleProgressView$xW7TPSRRSM01Kkywpgn0_kZDGmU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/CircleProgressView;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/CircleProgressView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/-$$Lambda$CircleProgressView$xW7TPSRRSM01Kkywpgn0_kZDGmU;->f$0:Lcom/hozonauto/widget/CircleProgressView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/widget/-$$Lambda$CircleProgressView$xW7TPSRRSM01Kkywpgn0_kZDGmU;->f$0:Lcom/hozonauto/widget/CircleProgressView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/CircleProgressView;->lambda$setProgress$0$CircleProgressView(Landroid/animation/ValueAnimator;)V

    return-void
.end method
