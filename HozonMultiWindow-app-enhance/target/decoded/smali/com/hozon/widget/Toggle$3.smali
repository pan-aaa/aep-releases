.class Lcom/hozon/widget/Toggle$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Toggle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/Toggle;->refreshPosition(IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/Toggle;

.field final synthetic val$callback:Z

.field final synthetic val$selectedPosition:I


# direct methods
.method constructor <init>(Lcom/hozon/widget/Toggle;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$selectedPosition",
            "val$callback"
        }
    .end annotation

    .line 873
    iput-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iput p2, p0, Lcom/hozon/widget/Toggle$3;->val$selectedPosition:I

    iput-boolean p3, p0, Lcom/hozon/widget/Toggle$3;->val$callback:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 876
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 877
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iget-object v0, p1, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/hozon/widget/Toggle;->access$100(Lcom/hozon/widget/Toggle;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 878
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iget-object v0, p1, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/hozon/widget/Toggle;->access$100(Lcom/hozon/widget/Toggle;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    .line 880
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iget v0, p0, Lcom/hozon/widget/Toggle$3;->val$selectedPosition:I

    invoke-static {p1, v0}, Lcom/hozon/widget/Toggle;->access$102(Lcom/hozon/widget/Toggle;I)I

    .line 881
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iget-object p1, p1, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/hozon/widget/Toggle$3;->val$selectedPosition:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 882
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iget-object p1, p1, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/hozon/widget/Toggle$3;->val$selectedPosition:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setSelected(Z)V

    .line 884
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " selectedPosition onAnimationEnd == "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    invoke-static {v0}, Lcom/hozon/widget/Toggle;->access$100(Lcom/hozon/widget/Toggle;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Toggle--"

    invoke-static {v0, p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 885
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozon/widget/Toggle;->access$202(Lcom/hozon/widget/Toggle;Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;

    .line 886
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    invoke-static {p1}, Lcom/hozon/widget/Toggle;->access$300(Lcom/hozon/widget/Toggle;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/hozon/widget/Toggle$3;->val$callback:Z

    if-eqz p1, :cond_2

    .line 887
    iget-object p1, p0, Lcom/hozon/widget/Toggle$3;->this$0:Lcom/hozon/widget/Toggle;

    iget-object v0, p1, Lcom/hozon/widget/Toggle;->mLinearLayout:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/hozon/widget/Toggle$3;->val$selectedPosition:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/hozon/widget/Toggle$3;->val$selectedPosition:I

    invoke-static {p1, v0, v1}, Lcom/hozon/widget/Toggle;->access$400(Lcom/hozon/widget/Toggle;Landroid/view/View;I)V

    :cond_2
    return-void
.end method
