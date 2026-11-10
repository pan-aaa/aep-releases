.class Lcom/hozonauto/widget/SwitchButton$5;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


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

    .line 1308
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 1317
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$300(Lcom/hozonauto/widget/SwitchButton;)I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_75

    const/4 v2, 0x3

    if-eq p1, v2, :cond_6a

    const/4 v2, 0x4

    if-eq p1, v2, :cond_55

    const/4 v2, 0x5

    if-eq p1, v2, :cond_15

    goto/16 :goto_8c

    .line 1341
    :cond_15
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1700(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result p1

    if-nez p1, :cond_27

    .line 1342
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1900(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result v2

    xor-int/2addr v0, v2

    invoke-static {p1, v0}, Lcom/hozonauto/widget/SwitchButton;->access$1902(Lcom/hozonauto/widget/SwitchButton;Z)Z

    .line 1345
    :cond_27
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v0, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ViewState;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    iput p1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->thumbX:F

    .line 1346
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->refreshDrawableState()V

    .line 1347
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1, v1}, Lcom/hozonauto/widget/SwitchButton;->access$302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1348
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    .line 1353
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1700(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result v0

    if-eqz v0, :cond_4b

    goto :goto_51

    :cond_4b
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {v0}, Lcom/hozonauto/widget/SwitchButton;->access$2000(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result v1

    :goto_51
    invoke-static {p1, v1}, Lcom/hozonauto/widget/SwitchButton;->access$1800(Lcom/hozonauto/widget/SwitchButton;Z)V

    goto :goto_8c

    .line 1333
    :cond_55
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1, v1}, Lcom/hozonauto/widget/SwitchButton;->access$302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1334
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    .line 1337
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1700(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result v1

    xor-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/hozonauto/widget/SwitchButton;->access$1800(Lcom/hozonauto/widget/SwitchButton;Z)V

    goto :goto_8c

    .line 1328
    :cond_6a
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1, v1}, Lcom/hozonauto/widget/SwitchButton;->access$302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1329
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    goto :goto_8c

    .line 1321
    :cond_75
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/hozonauto/widget/SwitchButton;->access$302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1322
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    iget-object v0, p1, Lcom/hozonauto/widget/SwitchButton;->mViewState:Lcom/hozonauto/widget/SwitchButton$ViewState;

    iput v1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->checkedLineColor:I

    .line 1323
    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1200(Lcom/hozonauto/widget/SwitchButton;)F

    move-result p1

    iput p1, v0, Lcom/hozonauto/widget/SwitchButton$ViewState;->radius:F

    .line 1324
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$5;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    :goto_8c
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method
