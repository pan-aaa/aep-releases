.class public final synthetic Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

.field private final synthetic f$1:F

.field private final synthetic f$2:F

.field private final synthetic f$3:I

.field private final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;FFII)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iput p2, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$1:F

    iput p3, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$2:F

    iput p4, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$3:I

    iput p5, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$4:I

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 8

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$0:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$1:F

    iget v2, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$2:F

    iget v3, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$3:I

    iget v4, p0, Lcom/hozonauto/widget/tablayout/-$$Lambda$HzHorizontalTabLayout$0ietOqM2UP99_E_onA7NlVzcj98;->f$4:I

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;->lambda$onItemClick$3$HzHorizontalTabLayout(FFIILandroid/animation/ValueAnimator;)V

    return-void
.end method
