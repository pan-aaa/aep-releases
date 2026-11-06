.class Lcom/hozon/widget/TextInputView$1;
.super Ljava/lang/Object;
.source "TextInputView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TextInputView;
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

    .line 60
    iput-object p1, p0, Lcom/hozon/widget/TextInputView$1;->this$0:Lcom/hozon/widget/TextInputView;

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
            "v"
        }
    .end annotation

    .line 63
    iget-object p1, p0, Lcom/hozon/widget/TextInputView$1;->this$0:Lcom/hozon/widget/TextInputView;

    iget-object p1, p1, Lcom/hozon/widget/TextInputView;->mEditText:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 64
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
