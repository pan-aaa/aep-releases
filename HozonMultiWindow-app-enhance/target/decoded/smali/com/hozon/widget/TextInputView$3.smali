.class Lcom/hozon/widget/TextInputView$3;
.super Ljava/lang/Object;
.source "TextInputView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Lcom/hozon/widget/TextInputView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lcom/hozon/widget/TextInputView$3;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 323
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$3;->this$0:Lcom/hozon/widget/TextInputView;

    invoke-virtual {p1}, Lcom/hozon/widget/TextInputView;->cleanErrorState()V

    .line 324
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$3;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object p1, p1, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
