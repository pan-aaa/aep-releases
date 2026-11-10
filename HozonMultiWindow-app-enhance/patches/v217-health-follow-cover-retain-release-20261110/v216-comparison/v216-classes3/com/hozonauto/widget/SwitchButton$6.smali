.class Lcom/hozonauto/widget/SwitchButton$6;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/SwitchButton;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/SwitchButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1373
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton$6;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animator"
        }
    .end annotation

    .line 1376
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1378
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$6;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$2200(Lcom/hozonauto/widget/SwitchButton;)I

    move-result v1

    div-int/lit16 v1, v1, 0x3e8

    mul-int/lit16 v1, v1, 0x168

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/SwitchButton;->access$2102(Lcom/hozonauto/widget/SwitchButton;F)F

    .line 1379
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$6;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void
.end method
