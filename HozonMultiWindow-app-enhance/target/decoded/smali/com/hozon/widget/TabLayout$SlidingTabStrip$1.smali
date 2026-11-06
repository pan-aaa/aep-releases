.class Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;
.super Ljava/lang/Object;
.source "TabLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/TabLayout$SlidingTabStrip;->animateIndicatorToPosition(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

.field final synthetic val$startLeft:I

.field final synthetic val$startRight:I

.field final synthetic val$targetLeft:I

.field final synthetic val$targetRight:I


# direct methods
.method constructor <init>(Lcom/hozon/widget/TabLayout$SlidingTabStrip;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$1",
            "val$startLeft",
            "val$targetLeft",
            "val$startRight",
            "val$targetRight"
        }
    .end annotation

    .line 2098
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->this$1:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    iput p2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$startLeft:I

    iput p3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$targetLeft:I

    iput p4, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$startRight:I

    iput p5, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$targetRight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animator"
        }
    .end annotation

    .line 2101
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 2102
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$startLeft:I

    iget v1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$targetLeft:I

    invoke-static {v0, v1, p1}, Lcom/hozon/utils/AnimationUtils;->lerp(IIF)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 2106
    :cond_0
    iget-object v1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->this$1:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    iget-object v2, v1, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-static {v2}, Lcom/hozon/widget/TabLayout;->access$200(Lcom/hozon/widget/TabLayout;)I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$startRight:I

    iget v3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->val$targetRight:I

    invoke-static {v2, v3, p1}, Lcom/hozon/utils/AnimationUtils;->lerp(IIF)I

    move-result p1

    iget-object v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;->this$1:Lcom/hozon/widget/TabLayout$SlidingTabStrip;

    iget-object v2, v2, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-static {v2}, Lcom/hozon/widget/TabLayout;->access$300(Lcom/hozon/widget/TabLayout;)I

    move-result v2

    sub-int/2addr p1, v2

    invoke-virtual {v1, v0, p1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setIndicatorPosition(II)V

    return-void
.end method
