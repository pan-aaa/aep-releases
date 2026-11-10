.class Lcom/hozonauto/widget/SwitchButton$4;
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

    .line 1253
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 1256
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1257
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$300(Lcom/hozonauto/widget/SwitchButton;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11c

    const/4 v2, 0x3

    if-eq v0, v2, :cond_11c

    const/4 v2, 0x4

    if-eq v0, v2, :cond_11c

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1e

    goto/16 :goto_1d9

    .line 1275
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v2}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v0, v2

    iput v0, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 1277
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v2}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v0, v2

    iput v0, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    .line 1280
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$700(Lcom/hozonauto/widget/SwitchButton;)I

    move-result p1

    if-nez p1, :cond_7c

    .line 1281
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v0, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$800(Lcom/hozonauto/widget/SwitchButton;)F

    move-result p1

    sub-float/2addr v0, p1

    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$900(Lcom/hozonauto/widget/SwitchButton;)F

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->access$800(Lcom/hozonauto/widget/SwitchButton;)F

    move-result v1

    goto :goto_93

    .line 1283
    :cond_7c
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v0, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1000(Lcom/hozonauto/widget/SwitchButton;)F

    move-result p1

    sub-float/2addr v0, p1

    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1100(Lcom/hozonauto/widget/SwitchButton;)F

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v1}, Lcom/hozonauto/widget/SwitchButton;->access$1000(Lcom/hozonauto/widget/SwitchButton;)F

    move-result v1

    :goto_93
    sub-float/2addr p1, v1

    div-float/2addr v0, p1

    .line 1286
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$600(Lcom/hozonauto/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;

    move-result-object p1

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget v2, v2, Lcom/hozonauto/widget/SwitchButton;->mUncheckColor:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton;->mCheckedColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 1288
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1200(Lcom/hozonauto/widget/SwitchButton;)F

    move-result p1

    mul-float/2addr p1, v0

    iput p1, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    .line 1289
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$600(Lcom/hozonauto/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;

    move-result-object p1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton;->mCheckedColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    const/4 p1, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1290
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1291
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$1300(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1292
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$1400(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    rsub-int v1, p1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1294
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$1500(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1295
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1600(Lcom/hozonauto/widget/SwitchButton;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto/16 :goto_1d9

    .line 1261
    :cond_11c
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v2, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$600(Lcom/hozonauto/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    .line 1262
    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v4}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1261
    invoke-virtual {v0, p1, v3, v4}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    .line 1264
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v2, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    iget-object v4, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v4}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v0, v3

    iput v0, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    .line 1266
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$300(Lcom/hozonauto/widget/SwitchButton;)I

    move-result v0

    if-eq v0, v1, :cond_1ad

    .line 1267
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v2}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v0, v2

    iput v0, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 1268
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v2}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v0, v2

    iput v0, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbY:F

    .line 1271
    :cond_1ad
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v1, v0, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$600(Lcom/hozonauto/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v2}, Lcom/hozonauto/widget/SwitchButton;->access$400(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v3}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, p1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/widget/SwitchButton$ViewState;->stateColor:I

    .line 1303
    :goto_1d9
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$4;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void
.end method
