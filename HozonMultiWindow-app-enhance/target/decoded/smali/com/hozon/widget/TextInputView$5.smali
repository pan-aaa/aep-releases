.class Lcom/hozon/widget/TextInputView$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "TextInputView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/TextInputView;->setError(Ljava/lang/CharSequence;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/TextInputView;

.field final synthetic val$error:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TextInputView;Ljava/lang/CharSequence;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$error"
        }
    .end annotation

    .line 348
    iput-object p1, p0, Lcom/hozon/widget/TextInputView$5;->this$0:Lcom/hozon/widget/TextInputView;

    iput-object p2, p0, Lcom/hozon/widget/TextInputView$5;->val$error:Ljava/lang/CharSequence;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animator"
        }
    .end annotation

    .line 351
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$5;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object p1, p1, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/hozon/widget/TextInputView$5;->val$error:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$5;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object v0, p1, Lcom/hozon/widget/TextInputView;->mErrorView:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/hozon/widget/TextInputView;->access$700(Lcom/hozon/widget/TextInputView;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
