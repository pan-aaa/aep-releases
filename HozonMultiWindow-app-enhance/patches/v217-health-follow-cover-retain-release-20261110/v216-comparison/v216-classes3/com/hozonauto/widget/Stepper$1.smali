.class Lcom/hozonauto/widget/Stepper$1;
.super Ljava/lang/Object;
.source "Stepper.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/Stepper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/Stepper;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/Stepper;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 391
    iput-object p1, p0, Lcom/hozonauto/widget/Stepper$1;->this$0:Lcom/hozonauto/widget/Stepper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "event"
        }
    .end annotation

    .line 394
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 395
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 396
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    const/4 v2, 0x0

    if-eqz v0, :cond_2b

    const/4 v3, 0x1

    if-eq v0, v3, :cond_22

    const/4 v3, 0x2

    if-eq v0, v3, :cond_16

    goto :goto_34

    .line 409
    :cond_16
    iget-object v0, p0, Lcom/hozonauto/widget/Stepper$1;->this$0:Lcom/hozonauto/widget/Stepper;

    invoke-static {v0, v1, p2, p1}, Lcom/hozonauto/widget/Stepper;->access$000(Lcom/hozonauto/widget/Stepper;FFLandroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_34

    .line 410
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    goto :goto_34

    :cond_22
    const/high16 p2, 0x3f800000    # 1.0f

    .line 416
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 417
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    goto :goto_34

    :cond_2b
    const p2, 0x3f733333    # 0.95f

    .line 401
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 402
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    :cond_34
    :goto_34
    return v2
.end method
